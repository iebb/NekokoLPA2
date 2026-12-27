import { Any, FlutterPlugin, FlutterPluginBinding, MethodCall, MethodCallHandler, MethodChannel,
  MethodResult } from '@ohos/flutter_ohos';
import EventChannel, { EventSink, StreamHandler } from '@ohos/flutter_ohos/src/main/ets/plugin/common/EventChannel';
import { BusinessError } from '@kit.BasicServicesKit';
import { omapi } from '@kit.ConnectivityKit';
import { observer, sim } from '@kit.TelephonyKit';
import { OmapiError, OmapiReader } from './OmapiReader';

const channelName = 'ee.nekoko.omapi_plugin';
const states = ['UNKNOWN', 'ABSENT', 'LOCKED', 'NOT_READY', 'READY', 'LOADED'];

export default class OmapiPlugin implements FlutterPlugin, MethodCallHandler, StreamHandler {
  private methods?: MethodChannel;
  private events?: EventChannel;
  private listeners: Array<(data: observer.SimStateData) => void> = [];
  private reader = new OmapiReader(() => omapi.createService());
  private pending: Promise<void> = Promise.resolve();

  getUniqueClassName(): string {
    return 'NekokoOmapiPlugin';
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.methods = new MethodChannel(binding.getBinaryMessenger(), channelName);
    this.methods.setMethodCallHandler(this);
    this.events = new EventChannel(binding.getBinaryMessenger(), channelName + '/event');
    this.events.setStreamHandler(this);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    this.methods?.setMethodCallHandler(null);
    binding.getBinaryMessenger().setMessageHandler(channelName + '/event', null);
    this.methods = undefined;
    this.events = undefined;
    this.stopListening();
    this.pending = this.pending.then(() => this.reader.reset()).catch(() => {});
  }

  onListen(_: Any, sink: EventSink): void {
    this.stopListening();
    if (!canIUse('SystemCapability.Telephony.StateRegistry')) return;
    for (let slot = 0; slot < 2; slot++) {
      try {
        let previous = sim.getSimStateSync(slot);
        const listener = (data: observer.SimStateData): void => {
          if (previous === data.state || !this.listeners.includes(listener)) return;
          previous = data.state;
          const state = states[data.state] ?? 'UNKNOWN';
          const name = 'SIM' + (slot + 1);
          // Wait for any in-flight APDU before releasing a removed SIM.
          if (state === 'ABSENT' || state === 'NOT_READY') {
            this.pending = this.pending.then(() => this.reader.disconnect(name)).catch(() => {});
          }
          const event = new Map<string, string>();
          event.set('type', 'sim_state_changed');
          event.set('reader', name);
          event.set('state', state);
          sink.success(event);
        };
        observer.on('simStateChange', { slotId: slot }, listener);
        this.listeners.push(listener);
      } catch (_) {
        // A missing slot or unavailable telephony service does not block OMAPI.
      }
    }
  }

  onCancel(_: Any): void {
    this.stopListening();
  }

  private stopListening(): void {
    for (const listener of this.listeners) {
      try {
        observer.off('simStateChange', listener);
      } catch (_) {}
    }
    this.listeners = [];
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    // Discovery and SIM events can overlap Dart's exclusive APDU operations.
    this.pending = this.pending.then(() => this.dispatch(call, result)).catch((error: Error) => {
      if (error instanceof OmapiError) {
        result.error(error.code, error.message, null);
        return;
      }
      const code = (error as BusinessError).code;
      const kind = code === 3300103 ? 'SecurityException' : 'CONNECTION_FAILED';
      result.error(kind, 'OMAPI ' + call.method + ' failed', code);
    });
  }

  private async dispatch(call: MethodCall, result: MethodResult): Promise<void> {
    const name = call.argument('reader') as string;
    const aid = call.argument('aid') as string;
    switch (call.method) {
      case 'listReaders':
        result.success(canIUse('SystemCapability.Communication.SecureElement') ?
          await this.reader.listReaders() : []);
        return;
      case 'connect':
        result.success(await this.reader.connect(name));
        return;
      case 'openChannel':
        const aids = call.argument('aids') as string[] | undefined;
        result.success(await this.reader.openChannel(name, aids ?? [aid]));
        return;
      case 'transmitOnChannel':
        result.success(await this.reader.transmit(name, aid, call.argument('apdu') as string));
        return;
      case 'closeChannel':
        this.reader.closeChannel(name, aid);
        break;
      case 'closeChannels':
        this.reader.closeChannels(name);
        break;
      case 'disconnect':
        this.reader.disconnect(name);
        break;
      case 'reset':
        this.reader.reset();
        break;
      case 'setProfileSwitchInProgress':
        this.reader.switching = call.argument('value') === true;
        break;
      case 'transmit':
        result.error('UNSUPPORTED', 'OMAPI requires a selected logical channel', null);
        return;
      default:
        result.notImplemented();
        return;
    }
    result.success(true);
  }
}
