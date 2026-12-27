import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { stripTypeScriptTypes } from 'node:module';
import test from 'node:test';

// Exercise the actual ArkTS reader, with only the device's SEService replaced.
// All SDK imports in this module are type-only.
const file = new URL('../entry/src/main/ets/omapi/OmapiReader.ets', import.meta.url);
const source = stripTypeScriptTypes(readFileSync(file, 'utf8'));
const { OmapiReader } = await import('data:text/javascript,' + encodeURIComponent(source));
const isdr = 'A0000005591010FFFFFFFF8900000100';
const other = 'F123456789ABCDEF';
const fail = code => { throw Object.assign(new Error(), { code }); };

function fixture() {
  const opens = [];
  const commands = [];
  const sessions = [];
  const service = {
    online: true,
    isConnected() { return this.online; },
    getReaders() { return this.readers; },
    shutdown() {
      this.online = false;
      sessions.forEach(session => session.close());
    },
  };
  const slot = name => ({
    getName: () => name,
    isSecureElementPresent: () => true,
    openSession() {
      const session = {
        name, closed: false, channels: [],
        getATR: () => [0x3B, 0x00],
        isClosed() { return this.closed; },
        closeChannels() { this.channels.forEach(channel => channel.close()); },
        close() { this.closeChannels(); this.closed = true; },
        async openLogicalChannel(bytes) {
          const aid = Buffer.from(bytes).toString('hex').toUpperCase();
          opens.push(aid);
          if (aid !== isdr) fail(3300102);
          const channel = {
            closed: false,
            getSelectResponse: () => [0x6F, 0, 0x90, 0],
            isClosed() { return this.closed; },
            close() { this.closed = true; },
            async transmit(command) {
              commands.push(command);
              return [0xFE, 0x90, 0];
            },
          };
          this.channels.push(channel);
          return channel;
        },
      };
      sessions.push(session);
      return session;
    },
  });
  service.readers = ['SIM2', 'SIM', 'eSE'].map(slot);
  const reader = new OmapiReader(async () => service);
  return { reader, service, sessions, opens, commands };
}

test('maps SIM by name, ignores eSE, and isolates an unavailable slot', async () => {
  const { reader, service, sessions } = fixture();
  assert.deepEqual(await reader.listReaders(), ['SIM1', 'SIM2']);
  service.readers[0].isSecureElementPresent = () => false;
  assert.deepEqual(await reader.listReaders(), ['SIM1']);
  service.readers[0].isSecureElementPresent = () => fail(3300101);
  assert.deepEqual(await reader.listReaders(), ['SIM1']);
  assert.equal(sessions.length, 0);
  await assert.rejects(reader.connect('eSE'), { code: 'CONNECTION_FAILED' });
});

test('reuses the selected session, not the session of a different SIM', async () => {
  const { reader, sessions } = fixture();
  assert.equal((await reader.connect('SIM1')).get('atr'), '3B00');
  await reader.connect('SIM1');
  assert.equal(sessions.length, 1);
  await reader.openChannel('SIM1', [isdr]);
  await reader.connect('SIM2');
  assert.equal(sessions[0].name, 'SIM');
  assert.equal(sessions[0].channels[0].closed, true);
  assert.equal(sessions[1].name, 'SIM2');
  await assert.rejects(reader.transmit('SIM1', isdr, '80CA0000'), { code: 'NOT_CONNECTED' });
  reader.disconnect('SIM1');
  assert.equal(sessions[1].closed, false);
  reader.reset();
  assert.equal(sessions[1].closed, true);
});

test('scans in order, returns SELECT data and keeps APDU status bytes', async () => {
  const { reader, opens, commands } = fixture();
  await reader.connect('SIM1');
  const selected = await reader.openChannel('SIM1', [other, isdr.toLowerCase()]);
  assert.deepEqual(opens, [other, isdr]);
  assert.equal(selected.get('aid'), isdr);
  assert.equal(selected.get('selectResponse'), '6F009000');
  await assert.rejects(reader.openChannel('SIM1', [isdr]), { code: 'CHANNEL_ALREADY_OPEN' });
  assert.equal(await reader.transmit('SIM1', isdr, '81CA000000'), 'FE9000');
  assert.deepEqual(commands, [[0x80, 0xCA, 0, 0, 0]]);
  reader.closeChannel('SIM1', isdr);
  await assert.rejects(reader.transmit('SIM1', isdr, '81CA0000'), { code: 'CHANNEL_NOT_FOUND' });
  assert.equal(commands.length, 1);
});

test('rejects malformed inputs and never probes past an I/O failure', async () => {
  const { reader, sessions, commands, opens } = fixture();
  await reader.connect('SIM1');
  for (const bad of ['', 'A1', 'A0000000001', 'A00000000X', isdr + '00']) {
    await assert.rejects(reader.openChannel('SIM1', [bad]), { code: 'INVALID_ARGUMENT' });
  }
  assert.deepEqual(opens, []);
  await reader.openChannel('SIM1', [isdr]);
  await assert.rejects(reader.transmit('SIM1', isdr, 'A1000Z00'), { code: 'INVALID_ARGUMENT' });
  assert.deepEqual(commands, []);
  reader.closeChannels('SIM1');
  assert.equal(sessions[0].channels[0].closed, true);
  let attempts = 0;
  sessions[0].openLogicalChannel = async () => { attempts++; fail(3300104); };
  await assert.rejects(reader.openChannel('SIM1', [other, isdr]), { code: 'CHANNEL_FAILED' });
  assert.equal(attempts, 1);
});

test('an exhausted card never yields a phantom channel or tries another AID', async () => {
  const { reader, sessions } = fixture();
  await reader.connect('SIM1');
  const session = sessions[0];
  const open = session.openLogicalChannel;
  let attempts = 0;
  session.openLogicalChannel = async () => { attempts++; return null; };
  await assert.rejects(reader.openChannel('SIM1', [isdr, other]), { code: 'BUSY' });
  assert.equal(attempts, 1);
  session.openLogicalChannel = open;
  assert.equal((await reader.openChannel('SIM1', [isdr])).get('aid'), isdr);
});

test('preserves a denied AID result even if the next applet is absent', async () => {
  const { reader, sessions } = fixture();
  await reader.connect('SIM1');
  sessions[0].openLogicalChannel = async bytes => fail(bytes[1] === 0 ? 3300103 : 3300102);
  await assert.rejects(reader.openChannel('SIM1', [isdr, other]), { code: 'AccessControlException' });
});

test('retains ownership when a channel close fails', async () => {
  const { reader, sessions } = fixture();
  await reader.connect('SIM1');
  await reader.openChannel('SIM1', [isdr]);
  sessions[0].channels[0].close = () => fail(3300104);
  assert.throws(() => reader.closeChannel('SIM1', isdr));
  await assert.rejects(reader.openChannel('SIM1', [isdr]), { code: 'CHANNEL_ALREADY_OPEN' });
});

test('never reports a submitted switch as a missing channel or replays it', async () => {
  const { reader, sessions } = fixture();
  await reader.connect('SIM1');
  await reader.openChannel('SIM1', [isdr]);
  reader.switching = true;
  let calls = 0;
  sessions[0].channels[0].transmit = async () => { calls++; fail(3300104); };
  await assert.rejects(reader.transmit('SIM1', isdr, '81E2910003BF3100'),
    { code: 'OMAPI_PROFILE_SWITCH_RESPONSE_LOST' });
  assert.equal(calls, 1);
  assert.equal(sessions[0].closed, true);
});
