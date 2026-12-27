import Flutter
import XCTest

@testable import apple_lockdown_mode

/// `integration_test` checks the plugin from Dart. These tests cover what it cannot do there.
class RunnerTests: XCTestCase {
  private let setting = "LDMGlobalEnabled"

  override func tearDown() {
    UserDefaults.standard.removeObject(forKey: setting)
  }

  private func answer(to method: String) -> Any? {
    var answer: Any?
    let call = FlutterMethodCall(methodName: method, arguments: nil)
    AppleLockdownModePlugin().handle(call) { answer = $0 }
    return answer
  }

  func testReadsTheSettingOnEveryCall() {
    for enabled in [true, false, true] {
      UserDefaults.standard.set(enabled, forKey: setting)
      XCTAssertEqual(answer(to: "IsLockdownModeEnabled") as? Bool, enabled)
    }
  }

  func testUnknownMethodIsNotImplemented() {
    XCTAssertTrue(answer(to: "unknown") as AnyObject === FlutterMethodNotImplemented)
  }
}
