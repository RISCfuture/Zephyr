import Foundation
import Testing
import XCUIAutomation
import XCUITestKit

@MainActor
@Suite(.terminatesApp)
struct ZephyrUITests {
  private static let codeTimeout: TimeInterval = ScaledTimeouts.scaled(900)
  private static let linkTimeout: TimeInterval = ScaledTimeouts.scaled(180)

  /// The file the live link test reads its authorization code from, if the run names one.
  nonisolated private static let codeFilePath =
    ProcessInfo.processInfo.environment["ZEPHYR_UITEST_CODE_FILE"]

  /// A code shaped like Dropbox's own but authorizing nothing, so submitting it
  /// reaches the same rejection a mistyped one does.
  private static let rejectedCode = "not-a-real-authorization-code"

  /// The accounts window's content size, pinned so the sheet over it is
  /// photographed at the same width however the window was last left.
  private static let windowSizes = ["Zephyr": CGSize(width: 560, height: 160)]

  @Test
  func `Sample accounts list, rename, and unlink flow`() async {
    let screen = await MainScreen.launch(sampleAccounts: true)

    await screen.accountRow(accountID: "dbid:preview-personal").assertExists()
    await screen.accountRow(accountID: "dbid:preview-work").assertExists()
    screen.attachScreenshot(named: "accounts-list")

    await screen.renameAccount(accountID: "dbid:preview-work", to: "Acme")
    let renamed = await screen.accountRow(accountID: "dbid:preview-work")
      .waitFor(NSPredicate(format: "value == %@", "Acme"))
    #expect(renamed, "The work account's row did not take its new name")

    await screen.unlinkAccount(accountID: "dbid:preview-personal")

    await screen.accountRow(accountID: "dbid:preview-personal").assertHidden()
    await screen.accountRow(accountID: "dbid:preview-work").assertExists()
  }

  /**
   Walks the sheet's code fallback and the failure it can end in.

   Staged for capture, which is what keeps the run hermetic as much as it is
   what makes the attachments legible: a staged launch holds the trip to
   Dropbox inside the app, so a test run never flings the machine's browser at
   dropbox.com. Every state is attached as it is reached, so the sequence the
   sheet draws is readable from a test run rather than only from the app.
   */
  @Test
  func `Link sheet walks its code fallback and cancels`() async throws {
    let screen = await MainScreen.launch(
      sampleAccounts: true,
      appearance: .light,
      windowSizes: Self.windowSizes
    )

    let sheet = await screen.openLinkSheet()
    try #require(await sheet.waitUntilFlowReady())
    await sheet.codeField.assertHidden("The code field must wait to be asked for")
    try #require(!sheet.confirmButton.exists, "Link must wait for a code to link with")
    var previous = try await capture("link-sheet-1-connect", around: screen.window)

    await sheet.revealCodeEntry()
    try #require(!sheet.confirmButton.isEnabled, "Link must be disabled without a code")
    previous = try await capture(
      "link-sheet-2-code-empty",
      around: screen.window,
      changedFrom: previous
    )

    sheet.openBrowser()
    sheet.enterCode(Self.rejectedCode)
    try #require(sheet.confirmButton.isEnabled, "Link must enable once a code is entered")
    previous = try await capture(
      "link-sheet-3-code-entered",
      around: screen.window,
      changedFrom: previous
    )

    await sheet.failToLink(timeout: Self.linkTimeout)
    await sheet.codeField.assertExists("The sheet must keep the code for a retry")
    try await capture("link-sheet-4-rejected", around: screen.window, changedFrom: previous)

    let accounts = await sheet.cancel()
    await accounts.linkButton.assertExists("The accounts window did not come back")
  }

  /**
   Links a real Dropbox account through the app, end to end, by the sheet's code
   fallback.

   By the fallback and not by the button above it, which is the way a user links
   an account: that button opens an `ASWebAuthenticationSession`, which runs in
   another process and puts nothing in the app's accessibility tree for a test
   to drive. Both halves of the sheet end at the same token exchange with
   Dropbox, which is the part worth proving against the real service.

   Runs only when `ZEPHYR_UITEST_CODE_FILE` names a file path: the test opens
   the authorization page in the default browser, then waits for that file to
   appear and pastes its contents as the authorization code.
   */
  @Test(
    .enabled(if: Self.codeFilePath != nil, "Set ZEPHYR_UITEST_CODE_FILE to run the live link flow.")
  )
  func `Live link through real Dropbox by pasted code`() async throws {
    let codeFilePath = try #require(Self.codeFilePath)

    let screen = await MainScreen.launch(sampleAccounts: false)
    let sheet = await screen.openLinkSheet()
    try #require(await sheet.waitUntilFlowReady())
    await sheet.revealCodeEntry()
    sheet.openBrowser()

    let code = try await waitForCode(atPath: codeFilePath)
    sheet.enterCode(code)
    let accounts = await sheet.confirmLink(timeout: Self.linkTimeout)

    await accounts.accountRow(accountID: "dbid:AABz-XgvoTj7WeGRnZdbwQHgdAPhbL-hl8I")
      .assertExists("The linked account row never appeared", timeout: Self.linkTimeout)
    accounts.attachScreenshot(named: "linked-account")
  }

  private func waitForCode(atPath path: String) async throws -> String {
    let deadline = Date(timeIntervalSinceNow: Self.codeTimeout)
    while !FileManager.default.fileExists(atPath: path) {
      if Date() >= deadline {
        try Test.cancel("No authorization code arrived within \(Int(Self.codeTimeout)) seconds.")
      }
      try await Task.sleep(for: .seconds(1))
    }
    let code = try String(contentsOfFile: path, encoding: .utf8)
      .trimmingCharacters(in: .whitespacesAndNewlines)
    try #require(!code.isEmpty, "The code file was empty")
    return code
  }
}
