import 'package:apple_lockdown_mode/apple_lockdown_mode.dart';
import 'package:apple_lockdown_mode/apple_lockdown_mode_method_channel.dart';
import 'package:apple_lockdown_mode/apple_lockdown_mode_platform_interface.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class EnabledPlatform extends AppleLockdownModePlatform {
  @override
  Future<bool> isLockdownModeEnabled() async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('uses the method channel by default', () {
    expect(
      AppleLockdownModePlatform.instance,
      isA<MethodChannelAppleLockdownMode>(),
    );
  });

  test('returns false on platforms other than iOS', () async {
    final initial = AppleLockdownModePlatform.instance;
    addTearDown(() => AppleLockdownModePlatform.instance = initial);
    AppleLockdownModePlatform.instance = EnabledPlatform();

    expect(await AppleLockdownMode().isLockdownModeEnabled(), isFalse);
  });

  group('MethodChannelAppleLockdownMode', () {
    // Must match the channel name in AppleLockdownModePlugin.swift.
    const channel = MethodChannel(
      'tech.codegrowers.applelockdownmode/apple_lockdown_mode_plugin',
    );
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

    tearDown(() => messenger.setMockMethodCallHandler(channel, null));

    for (final (response, expected) in [
      (true, true),
      (false, false),
      (null, false),
    ]) {
      test('returns $expected when the platform answers $response', () async {
        final calls = <String>[];
        messenger.setMockMethodCallHandler(channel, (call) async {
          calls.add(call.method);
          return response;
        });

        expect(
          await MethodChannelAppleLockdownMode().isLockdownModeEnabled(),
          expected,
        );
        expect(calls, ['IsLockdownModeEnabled']);
      });
    }
  });
}
