import 'package:apple_lockdown_mode/apple_lockdown_mode.dart';
import 'package:apple_lockdown_mode/apple_lockdown_mode_method_channel.dart';
import 'package:apple_lockdown_mode/apple_lockdown_mode_platform_interface.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class EnabledPlatform extends AppleLockdownModePlatform {
  @override
  Future<bool> isLockdownModeEnabled() async => true;
}

class IncompletePlatform extends AppleLockdownModePlatform {}

class ForeignPlatform implements AppleLockdownModePlatform {
  @override
  Future<bool> isLockdownModeEnabled() async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final initial = AppleLockdownModePlatform.instance;

  tearDown(() {
    AppleLockdownModePlatform.instance = initial;
    debugDefaultTargetPlatformOverride = null;
  });

  test('uses the method channel by default', () {
    expect(initial, isA<MethodChannelAppleLockdownMode>());
  });

  for (final platform in TargetPlatform.values) {
    final asks = platform == TargetPlatform.iOS && !kIsWeb;
    test('${asks ? 'asks' : 'does not ask'} ${platform.name}', () async {
      AppleLockdownModePlatform.instance = EnabledPlatform();
      debugDefaultTargetPlatformOverride = platform;
      expect(await AppleLockdownMode().isLockdownModeEnabled(), asks);
    });
  }

  group('AppleLockdownModePlatform', () {
    test('names the method that an implementation is missing', () {
      expect(
        () => IncompletePlatform().isLockdownModeEnabled(),
        throwsA(
          isA<UnimplementedError>().having(
            (error) => error.message,
            'message',
            contains('isLockdownModeEnabled()'),
          ),
        ),
      );
    });

    test('refuses an implementation that does not extend it', () {
      expect(
        () => AppleLockdownModePlatform.instance = ForeignPlatform(),
        throwsA(isA<AssertionError>()),
      );
      expect(AppleLockdownModePlatform.instance, same(initial));
    });
  });

  group('MethodChannelAppleLockdownMode', () {
    // Must match the channel name in AppleLockdownModePlugin.swift.
    const channel = MethodChannel(
      'tech.codegrowers.applelockdownmode/apple_lockdown_mode_plugin',
    );
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final plugin = MethodChannelAppleLockdownMode();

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

        expect(await plugin.isLockdownModeEnabled(), expected);
        expect(calls, ['IsLockdownModeEnabled']);
      });
    }

    test('asks again on every call', () async {
      var enabled = false;
      messenger.setMockMethodCallHandler(channel, (_) async => enabled);
      expect(await plugin.isLockdownModeEnabled(), isFalse);
      enabled = true;
      expect(await plugin.isLockdownModeEnabled(), isTrue);
    });

    test('passes on an error instead of claiming that it is off', () async {
      messenger.setMockMethodCallHandler(
        channel,
        (_) async => throw PlatformException(code: 'failed'),
      );
      await expectLater(
        plugin.isLockdownModeEnabled(),
        throwsA(isA<PlatformException>()),
      );
    });

    test('fails when the native plugin is missing', () async {
      await expectLater(
        plugin.isLockdownModeEnabled(),
        throwsA(isA<MissingPluginException>()),
      );
    }, skip: kIsWeb ? 'the web never asks the native plugin' : false);
  });
}
