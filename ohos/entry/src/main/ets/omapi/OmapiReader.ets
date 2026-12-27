import type { omapi } from '@kit.ConnectivityKit';
import type { BusinessError } from '@kit.BasicServicesKit';

export class OmapiError extends Error {
  readonly code: string;

  constructor(code: string, message: string) {
    super(message);
    this.code = code;
  }
}

function decodeHex(hex: string, minLength: number, maxLength: number): number[] {
  if (typeof hex !== 'string' || hex.length < minLength * 2 || hex.length > maxLength * 2 ||
      hex.length % 2 !== 0 || !/^[0-9a-fA-F]+$/.test(hex)) {
    throw new OmapiError('INVALID_ARGUMENT', 'Invalid OMAPI byte string');
  }
  const bytes: number[] = [];
  for (let i = 0; i < hex.length; i += 2) {
    bytes.push(parseInt(hex.substring(i, i + 2), 16));
  }
  return bytes;
}

function encodeHex(bytes: number[]): string {
  return bytes.map((value: number) => (value & 255).toString(16).padStart(2, '0')).join('').toUpperCase();
}

// The first UICC is called SIM on Huawei. Reader order is unrelated to slot order.
function readerName(raw: string): string | undefined {
  if (raw === 'SIM' || raw === 'SIM1') return 'SIM1';
  if (raw === 'SIM2') return 'SIM2';
  return undefined;
}

const denied = 3300103;
const notFound = 3300102;

function permissionDenied(): OmapiError {
  return new OmapiError('AccessControlException', 'SIM access denied by secure element policy');
}

// One OmapiAdapter connects to one reader at a time. Each AID owns its
// logical channel until Dart releases its last reference or resets the session.
export class OmapiReader {
  private createService: () => Promise<omapi.SEService>;
  private service?: omapi.SEService;
  private session?: omapi.Session;
  private name?: string;
  private channels: Map<string, omapi.Channel> = new Map();
  switching: boolean = false;

  constructor(createService: () => Promise<omapi.SEService>) {
    this.createService = createService;
  }

  private async readers(): Promise<Map<string, omapi.Reader>> {
    if (!this.service?.isConnected()) {
      this.reset();
      this.service = await this.createService();
    }
    const readers = new Map<string, omapi.Reader>();
    for (const reader of this.service.getReaders()) {
      const name = readerName(reader.getName());
      if (!name || readers.has(name)) continue;
      try {
        if (reader.isSecureElementPresent()) readers.set(name, reader);
      } catch (_) {
        // An unavailable second SIM must not hide a working first slot.
      }
    }
    return readers;
  }

  async listReaders(): Promise<string[]> {
    return Array.from((await this.readers()).keys()).sort();
  }

  async connect(name: string): Promise<Map<string, string>> {
    if (name !== this.name || !this.session || this.session.isClosed() || !this.service?.isConnected()) {
      this.disconnect();
      const reader = (await this.readers()).get(name);
      if (!reader) throw new OmapiError('CONNECTION_FAILED', 'SIM reader unavailable');
      this.session = reader.openSession();
      this.name = name;
    }
    const info = new Map<string, string>();
    // Some UICCs expose a working session without an ATR.
    try {
      const atr = this.session.getATR();
      if (atr?.length) info.set('atr', encodeHex(atr));
    } catch (_) {}
    return info;
  }

  private requireSession(name: string): omapi.Session {
    if (name !== this.name || !this.session || this.session.isClosed() || !this.service?.isConnected()) {
      throw new OmapiError('NOT_CONNECTED', 'No active session for this SIM');
    }
    return this.session;
  }

  async openChannel(name: string, aids: string[]): Promise<Map<string, string | boolean>> {
    const session = this.requireSession(name);
    let accessDenied = false;
    for (const aid of aids) {
      const bytes = decodeHex(aid, 5, 16);
      const key = aid.toUpperCase();
      if (this.channels.has(key)) {
        throw new OmapiError('CHANNEL_ALREADY_OPEN', 'Logical channel already in use');
      }

      let channel: omapi.Channel;
      try {
        channel = await session.openLogicalChannel(bytes);
      } catch (error) {
        const code = (error as BusinessError).code;
        // Each applet can have a different access rule. Stop on transport errors.
        if (code === denied) accessDenied = true;
        else if (code !== notFound) {
          throw new OmapiError('CHANNEL_FAILED', 'Unable to open logical channel (' + code + ')');
        }
        continue;
      }
      // The SDK can return null when the card has no free logical channels.
      if (!channel) throw new OmapiError('BUSY', 'No free logical channel on the SIM');
      this.channels.set(key, channel);
      const result = new Map<string, string | boolean>();
      result.set('success', true);
      result.set('aid', key);
      try {
        const select = channel.getSelectResponse();
        if (select?.length) result.set('selectResponse', encodeHex(select));
      } catch (_) {
        // SELECT data is optional. The channel has already been allocated.
      }
      return result;
    }
    if (accessDenied) throw permissionDenied();
    throw new OmapiError('CHANNEL_FAILED', 'No matching applet on the SIM');
  }

  async transmit(name: string, aid: string, apdu: string): Promise<string> {
    this.requireSession(name);
    const key = aid.toUpperCase();
    const channel = this.channels.get(key);
    if (!channel || channel.isClosed()) {
      this.channels.delete(key);
      // Dart may reopen only when we know the command was never sent.
      throw new OmapiError('CHANNEL_NOT_FOUND', 'No open channel for this applet');
    }
    const command = decodeHex(apdu, 4, 65544);
    // The Dart handle is local, not the actual channel number allocated by OMAPI.
    command[0] &= 0xFC;
    let response: number[];
    try {
      response = await channel.transmit(command);
      if (response.length < 2) throw new Error('Missing APDU status');
    } catch (error) {
      if ((error as BusinessError).code === denied) throw permissionDenied();
      if (this.switching && command[0] === 0x80 && command[1] === 0xE2 &&
          command[2] === 0x91 && command[3] === 0 && command[4] >= 3 &&
          command[5] === 0xBF && (command[6] === 0x31 || command[6] === 0x32)) {
        try {
          this.reset();
        } catch (_) {
          // The old service may already be gone. Keep the uncertain result.
        }
        throw new OmapiError('OMAPI_PROFILE_SWITCH_RESPONSE_LOST', 'SIM switch result unavailable');
      }
      throw new OmapiError('TRANSMIT_FAILED', 'SIM command failed');
    }
    const hex = encodeHex(response);
    if (this.switching && ['6F00', '6D00', '6881'].includes(hex.slice(-4))) {
      throw new OmapiError('OMAPI_SESSION_CORRUPTED', 'Invalid channel during profile switch');
    }
    return hex;
  }

  closeChannel(name: string, aid: string): void {
    if (name !== this.name) return;
    const key = aid.toUpperCase();
    const channel = this.channels.get(key);
    if (channel && !channel.isClosed()) channel.close();
    this.channels.delete(key);
  }

  closeChannels(name: string): void {
    if (name !== this.name) return;
    if (this.session && !this.session.isClosed()) this.session.closeChannels();
    this.channels.clear();
  }

  disconnect(name?: string): void {
    if (name && name !== this.name) return;
    if (this.session && !this.session.isClosed()) this.session.close();
    this.channels.clear();
    this.session = undefined;
    this.name = undefined;
  }

  reset(): void {
    try {
      // SEService.shutdown closes its sessions. A dead service may throw even
      // from isClosed(), so never try to reuse its objects after a reset.
      this.service?.shutdown();
    } finally {
      this.channels.clear();
      this.session = undefined;
      this.name = undefined;
      this.service = undefined;
    }
  }
}
