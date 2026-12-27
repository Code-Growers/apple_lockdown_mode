import Flutter
import WebKit
import XCTest

@testable import apple_lockdown_mode

/// `integration_test` checks the plugin from Dart. These tests cover what it cannot do there.
class RunnerTests: XCTestCase {
  private func answer(to method: String) -> Any? {
    var answer: Any?
    let call = FlutterMethodCall(methodName: method, arguments: nil)
    AppleLockdownModePlugin().handle(call) { answer = $0 }
    return answer
  }

  @available(iOS 16.0, *)
  func testIgnoresWhatTheAppChoosesForItsOwnWebPages() throws {
    let before = try XCTUnwrap(answer(to: "IsLockdownModeEnabled") as? Bool)
    let page = WKWebpagePreferences()
    page.isLockdownModeEnabled = true
    XCTAssertEqual(answer(to: "IsLockdownModeEnabled") as? Bool, before)
  }

  func testUnknownMethodIsNotImplemented() {
    XCTAssertTrue(answer(to: "unknown") as AnyObject === FlutterMethodNotImplemented)
  }
}
