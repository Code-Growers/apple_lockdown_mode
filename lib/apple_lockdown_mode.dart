import 'package:apple_lockdown_mode/apple_lockdown_mode_platform_interface.dart';
import 'package:flutter/foundation.dart';

/// Detects whether Apple Lockdown Mode is enabled on the device.
class AppleLockdownMode {
  /// Returns whether Lockdown Mode is enabled.
  ///
  /// Works only on iOS and iPadOS. On other platforms and on the web, false is
  /// returned. Lockdown Mode exists since iOS 16.
  ///
  /// It should also be false in an app that the user has excluded from Lockdown
  /// Mode.
  Future<bool> isLockdownModeEnabled() {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      return AppleLockdownModePlatform.instance.isLockdownModeEnabled();
    }
    return Future.value(false);
  }
}
