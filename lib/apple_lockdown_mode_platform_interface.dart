import 'package:apple_lockdown_mode/apple_lockdown_mode_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// The interface that implementations of apple_lockdown_mode must extend.
abstract class AppleLockdownModePlatform extends PlatformInterface {
  AppleLockdownModePlatform() : super(token: _token);

  static final Object _token = Object();

  static AppleLockdownModePlatform _instance = MethodChannelAppleLockdownMode();

  /// The instance of [AppleLockdownModePlatform] to use.
  ///
  /// Defaults to [MethodChannelAppleLockdownMode].
  static AppleLockdownModePlatform get instance => _instance;

  static set instance(AppleLockdownModePlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Returns whether Lockdown Mode is enabled.
  Future<bool> isLockdownModeEnabled() {
    throw UnimplementedError(
      'isLockdownModeEnabled() has not been implemented.',
    );
  }
}
