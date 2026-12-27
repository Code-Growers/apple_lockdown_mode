# apple_lockdown_mode_example

Shows whether Lockdown Mode is enabled on the device.

## Integration tests

Run them on a simulator or a device where Lockdown Mode is off:

```sh
flutter test integration_test
```

A simulator has no switch for Lockdown Mode, but you can change the setting behind it:

```sh
xcrun simctl spawn booted defaults write -g LDMGlobalEnabled -bool true
flutter test integration_test --dart-define=LOCKDOWN_MODE=true
xcrun simctl spawn booted defaults delete -g LDMGlobalEnabled
```
