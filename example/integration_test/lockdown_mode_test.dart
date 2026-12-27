import 'package:apple_lockdown_mode/apple_lockdown_mode.dart';
import 'package:apple_lockdown_mode/apple_lockdown_mode_method_channel.dart';
import 'package:apple_lockdown_mode_example/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

/// Whether Lockdown Mode is on for the device that runs the tests.
///
/// The README of the example describes how to turn it on in a simulator.
const enabled = bool.fromEnvironment('LOCKDOWN_MODE');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('returns the state of the device', (_) async {
    expect(await AppleLockdownMode().isLockdownModeEnabled(), enabled);
  });

  testWidgets('answers calls made at the same time', (_) async {
    final plugin = AppleLockdownMode();
    final answers = await Future.wait([
      for (var i = 0; i < 20; i++) plugin.isLockdownModeEnabled(),
    ]);
    expect(answers, everyElement(enabled));
  });

  testWidgets('the example shows the state', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    final state = enabled ? 'enabled' : 'disabled';
    expect(find.text('Lockdown mode is: $state'), findsOneWidget);
  });

  testWidgets('an unknown method fails instead of never answering', (_) async {
    final channel = MethodChannelAppleLockdownMode().methodChannel;
    await expectLater(
      channel.invokeMethod<void>('unknown').timeout(const Duration(seconds: 5)),
      throwsA(isA<MissingPluginException>()),
    );
  });
}
