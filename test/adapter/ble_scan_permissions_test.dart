import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/ble/ble_manager.dart';
import 'package:permission_handler/permission_handler.dart';

void main() {
  test('Android 11 and older ask for location to scan', () {
    for (final sdk in [24, 29, 30]) {
      expect(
        BleManager.scanPermissions(androidSdk: sdk),
        contains(Permission.location),
      );
    }
  });

  test('Android 12 and later, and iOS, scan without location', () {
    for (final sdk in [31, 36, null]) {
      expect(BleManager.scanPermissions(androidSdk: sdk), [
        Permission.bluetoothScan,
        Permission.bluetoothConnect,
      ]);
    }
  });

  // The code and the manifest have to agree: Android 12 and later drop scan
  // results when location is neither granted nor ruled out here.
  test('the manifest limits location to Android 11', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    String declaration(String name) => RegExp(
      '<uses-permission[^>]*android\\.permission\\.$name"[^>]*>',
    ).firstMatch(manifest)!.group(0)!;

    for (final name in ['ACCESS_FINE_LOCATION', 'ACCESS_COARSE_LOCATION']) {
      expect(declaration(name), contains('android:maxSdkVersion="30"'));
    }
    expect(
      declaration('BLUETOOTH_SCAN'),
      contains('android:usesPermissionFlags="neverForLocation"'),
    );
  });
}
