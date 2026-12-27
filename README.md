# Apple Lockdown mode

Simple and easy to use plugin for [apple lockdown mode](https://support.apple.com/en-us/105120) detection.

Lockdown Mode exists on iOS 16+ and iPadOS 16+. On iOS 15, on other platforms and on the web, the result is `false`.

The result is the state that WebKit has for your app. According to its source code, that is also `false` when the user has excluded the app from Lockdown Mode in the settings. It can take a restart of the app until such a change shows.

The package needs Flutter 3.50 or newer. Apps on an older Flutter keep getting version 1.0.1.

## Installation

In the `dependencies:` section of your `pubspec.yaml`, add the following line:

```yaml
apple_lockdown_mode: <latest_version>
```

## Usage

You can use it very easily. For example:

```dart
import 'package:apple_lockdown_mode/apple_lockdown_mode.dart';

final isEnabled = await AppleLockdownMode().isLockdownModeEnabled();
```

## Info

apple_lockdown_mode version: 1.2.0

## License

MIT
