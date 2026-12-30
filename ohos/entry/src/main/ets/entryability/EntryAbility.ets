import { FlutterAbility, FlutterEngine } from '@ohos/flutter_ohos';
import { GeneratedPluginRegistrant } from '../plugins/GeneratedPluginRegistrant';
import DownloadCodesPlugin from './DownloadCodesPlugin';
import OmapiPlugin from '../omapi/OmapiPlugin';

export default class EntryAbility extends FlutterAbility {
  configureFlutterEngine(flutterEngine: FlutterEngine): void {
    super.configureFlutterEngine(flutterEngine);
    GeneratedPluginRegistrant.registerWith(flutterEngine);
    flutterEngine.getPlugins()?.add(new OmapiPlugin());
    flutterEngine.getPlugins()?.add(new DownloadCodesPlugin());
  }
}
