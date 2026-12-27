import 'package:apple_lockdown_mode/apple_lockdown_mode.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _isEnabled = AppleLockdownMode().isLockdownModeEnabled();

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      title: 'Apple lockdown mode plugin example app',
      color: const Color(0xFFFFFFFF),
      textStyle: const TextStyle(color: Color(0xFF000000), fontSize: 16),
      builder: (context, _) => ColoredBox(
        color: const Color(0xFFFFFFFF),
        child: Center(
          child: FutureBuilder(
            future: _isEnabled,
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Text(
                  'Lockdown mode is: ${snapshot.data == true ? 'enabled' : 'disabled'}',
                );
              }
              if (snapshot.hasError) {
                return const Text('Error while fetching lockdown mode status');
              }
              return const Text('Checking lockdown mode...');
            },
          ),
        ),
      ),
    );
  }
}
