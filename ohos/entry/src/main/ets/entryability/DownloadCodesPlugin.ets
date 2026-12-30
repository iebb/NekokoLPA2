import { FlutterPlugin, FlutterPluginBinding, MethodCall, MethodCallHandler, MethodChannel,
  MethodResult } from '@ohos/flutter_ohos';
import { util } from '@kit.ArkTS';
import { asset } from '@kit.AssetStoreKit';
import { BusinessError } from '@kit.BasicServicesKit';

// flutter_secure_storage has no HarmonyOS implementation. Keep each download
// in this app's Asset Store, with the same opaque identifier used by Dart.
export default class DownloadCodesPlugin implements FlutterPlugin, MethodCallHandler {
  private channel?: MethodChannel;

  getUniqueClassName(): string {
    return 'NekokoDownloadCodesPlugin';
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.channel = new MethodChannel(binding.getBinaryMessenger(), 'ee.nekoko.download_codes');
    this.channel.setMethodCallHandler(this);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    this.channel?.setMethodCallHandler(null);
    this.channel = undefined;
  }

  async onMethodCall(call: MethodCall, result: MethodResult): Promise<void> {
    try {
      const id = call.argument('id') as string;
      const attributes: asset.AssetMap = new Map();
      attributes.set(asset.Tag.ALIAS, new util.TextEncoder().encodeInto('nlpa.download.' + id));
      switch (call.method) {
        case 'write':
          attributes.set(asset.Tag.SECRET, call.argument('value') as Uint8Array);
          attributes.set(asset.Tag.ACCESSIBILITY, asset.Accessibility.DEVICE_UNLOCKED);
          await asset.add(attributes);
          break;
        case 'read':
          attributes.set(asset.Tag.RETURN_TYPE, asset.ReturnType.ALL);
          const rows = await asset.query(attributes);
          result.success(rows[0].get(asset.Tag.SECRET) as Uint8Array);
          return;
        case 'delete':
          await asset.remove(attributes);
          break;
        default:
          result.notImplemented();
          return;
      }
      result.success(null);
    } catch (error) {
      // Reset should also clear a stale reference to an already removed asset.
      if ((error as BusinessError).code === 24000002 && call.method !== 'write') {
        result.success(null);
        return;
      }
      result.error('STORAGE_UNAVAILABLE', 'Could not access download codes', null);
    }
  }
}
