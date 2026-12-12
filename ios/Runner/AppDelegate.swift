import Flutter
import UIKit
import UniformTypeIdentifiers

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate, UIDocumentPickerDelegate {
  private static let roleChannelName = "com.pk.link_sentinel/browser_role"
  private static let interceptorChannelName = "com.pk.link_sentinel/interceptor"
  private static let interceptorEventsChannelName = "com.pk.link_sentinel/interceptor_events"

  private var initialUrl: String?
  private var eventSink: FlutterEventSink?
  private var pendingExportResult: FlutterResult?
  private var pendingExportTempUrl: URL?
  private var pendingImportResult: FlutterResult?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if let url = launchOptions?[.url] as? URL {
      handleIncomingUrl(url)
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  override func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey: Any] = [:]
  ) -> Bool {
    if handleIncomingUrl(url) {
      return true
    }
    return super.application(app, open: url, options: options)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let messenger = engineBridge.applicationRegistrar.messenger()

    let roleChannel = FlutterMethodChannel(
      name: Self.roleChannelName,
      binaryMessenger: messenger
    )
    roleChannel.setMethodCallHandler { call, result in
      switch call.method {
      case "isDefaultBrowser":
        result(false)
      case "requestDefaultBrowserRole":
        result(false)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    let interceptorChannel = FlutterMethodChannel(
      name: Self.interceptorChannelName,
      binaryMessenger: messenger
    )
    interceptorChannel.setMethodCallHandler { [weak self] call, result in
      guard let self else {
        result(FlutterError(code: "UNAVAILABLE", message: "AppDelegate deallocated", details: nil))
        return
      }
      let args = call.arguments as? [String: Any]
      switch call.method {
      case "getInitialUrl":
        let url = self.initialUrl
        self.initialUrl = nil
        result(url)
      case "getAvailableTargets":
        let url = args?["url"] as? String ?? "https://example.com"
        result(self.getAvailableTargets(for: url))
      case "openInTarget":
        let url = args?["url"] as? String ?? ""
        let pkg = args?["packageName"] as? String ?? ""
        self.openInTarget(urlString: url, packageName: pkg, result: result)
      case "openExternalUrl":
        let url = args?["url"] as? String ?? ""
        self.openExternalUrl(urlString: url, result: result)
      case "shareUrl":
        let url = args?["url"] as? String ?? ""
        self.shareUrl(urlString: url, result: result)
      case "dismissSheet":
        result(nil)
      case "exportBackupFile":
        let suggestedName = args?["suggestedName"] as? String ?? "linksentinel-backup.json"
        let jsonContent = args?["jsonContent"] as? String ?? "{}"
        self.presentExportPicker(suggestedName: suggestedName, jsonContent: jsonContent, result: result)
      case "importBackupFile":
        self.presentImportPicker(result: result)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    let eventsChannel = FlutterEventChannel(
      name: Self.interceptorEventsChannelName,
      binaryMessenger: messenger
    )
    eventsChannel.setStreamHandler(self)
  }

  @discardableResult
  func handleIncomingUrl(_ url: URL) -> Bool {
    guard url.scheme?.lowercased() == "linksentinel" else {
      return false
    }
    var extracted: String?
    if let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
       let queryUrl = components.queryItems?.first(where: { $0.name == "url" })?.value,
       !queryUrl.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
      extracted = queryUrl.trimmingCharacters(in: .whitespacesAndNewlines)
    } else {
      let raw = url.absoluteString
      if raw.hasPrefix("linksentinel://") {
        let remainder = String(raw.dropFirst("linksentinel://".count))
        if remainder.hasPrefix("http://") || remainder.hasPrefix("https://") {
          extracted = remainder
        }
      }
    }
    guard let finalUrl = extracted else {
      return false
    }
    if let sink = eventSink {
      sink(finalUrl)
    } else {
      initialUrl = finalUrl
    }
    return true
  }

  private func getAvailableTargets(for urlString: String) -> [[String: Any]] {
    var targets: [[String: Any]] = [
      [
        "label": "Safari",
        "packageName": "com.apple.mobilesafari",
        "activityName": NSNull(),
        "isBrowser": true,
        "iconBytes": NSNull()
      ]
    ]

    let candidates: [(label: String, packageName: String, scheme: String)] = [
      ("Chrome", "com.google.chrome.ios", "googlechromes://"),
      ("Firefox", "org.mozilla.ios.Firefox", "firefox://"),
      ("Brave", "com.brave.ios.browser", "brave://"),
      ("Edge", "com.microsoft.msedge", "microsoft-edge-https://"),
      ("DuckDuckGo", "com.duckduckgo.mobile.ios", "ddgQuickLink://"),
      ("Opera", "com.opera.OperaTouch", "opera-https://")
    ]

    for candidate in candidates {
      if let schemeUrl = URL(string: candidate.scheme),
         UIApplication.shared.canOpenURL(schemeUrl) {
        targets.append([
          "label": candidate.label,
          "packageName": candidate.packageName,
          "activityName": NSNull(),
          "isBrowser": true,
          "iconBytes": NSNull()
        ])
      }
    }
    return targets
  }

  private func openInTarget(urlString: String, packageName: String, result: @escaping FlutterResult) {
    guard let parsed = URL(string: urlString),
          let targetUrl = mappedBrowserUrl(original: parsed, rawUrl: urlString, packageName: packageName) else {
      result(false)
      return
    }
    UIApplication.shared.open(targetUrl, options: [:]) { success in
      result(success)
    }
  }

  private func mappedBrowserUrl(original: URL, rawUrl: String, packageName: String) -> URL? {
    let encoded = rawUrl.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? rawUrl
    switch packageName {
    case "com.apple.mobilesafari":
      return original
    case "com.google.chrome.ios":
      if rawUrl.hasPrefix("https://") {
        return URL(string: "googlechromes://" + rawUrl.dropFirst("https://".count))
      } else if rawUrl.hasPrefix("http://") {
        return URL(string: "googlechrome://" + rawUrl.dropFirst("http://".count))
      }
      return original
    case "org.mozilla.ios.Firefox":
      return URL(string: "firefox://open-url?url=\(encoded)")
    case "com.brave.ios.browser":
      return URL(string: "brave://open-url?url=\(encoded)")
    case "com.microsoft.msedge":
      if rawUrl.hasPrefix("https://") {
        return URL(string: "microsoft-edge-https://" + rawUrl.dropFirst("https://".count))
      } else if rawUrl.hasPrefix("http://") {
        return URL(string: "microsoft-edge-http://" + rawUrl.dropFirst("http://".count))
      }
      return original
    case "com.duckduckgo.mobile.ios":
      return URL(string: "ddgQuickLink://\(rawUrl)")
    case "com.opera.OperaTouch":
      if rawUrl.hasPrefix("https://") {
        return URL(string: "opera-https://" + rawUrl.dropFirst("https://".count))
      }
      return original
    default:
      return original
    }
  }

  private func openExternalUrl(urlString: String, result: @escaping FlutterResult) {
    guard let url = URL(string: urlString) else {
      result(false)
      return
    }
    UIApplication.shared.open(url, options: [:]) { success in
      result(success)
    }
  }

  private func shareUrl(urlString: String, result: @escaping FlutterResult) {
    guard let presenter = topViewController() else {
      result(nil)
      return
    }
    let items: [Any] = [URL(string: urlString) ?? urlString]
    let sheet = UIActivityViewController(activityItems: items, applicationActivities: nil)
    if let popover = sheet.popoverPresentationController {
      popover.sourceView = presenter.view
      popover.sourceRect = CGRect(
        x: presenter.view.bounds.midX,
        y: presenter.view.bounds.midY,
        width: 0,
        height: 0
      )
      popover.permittedArrowDirections = []
    }
    presenter.present(sheet, animated: true) {
      result(nil)
    }
  }

  private func presentExportPicker(
    suggestedName: String,
    jsonContent: String,
    result: @escaping FlutterResult
  ) {
    guard pendingExportResult == nil && pendingImportResult == nil,
          let presenter = topViewController() else {
      result(false)
      return
    }
    let safeName = suggestedName.hasSuffix(".json") ? suggestedName : "\(suggestedName).json"
    let tempUrl = FileManager.default.temporaryDirectory.appendingPathComponent(safeName)
    do {
      try jsonContent.write(to: tempUrl, atomically: true, encoding: .utf8)
    } catch {
      result(false)
      return
    }
    pendingExportResult = result
    pendingExportTempUrl = tempUrl
    let picker = UIDocumentPickerViewController(forExporting: [tempUrl], asCopy: true)
    picker.delegate = self
    presenter.present(picker, animated: true)
  }

  private func presentImportPicker(result: @escaping FlutterResult) {
    guard pendingExportResult == nil && pendingImportResult == nil,
          let presenter = topViewController() else {
      result(nil)
      return
    }
    pendingImportResult = result
    let picker = UIDocumentPickerViewController(
      forOpeningContentTypes: [UTType.json, UTType.plainText],
      asCopy: true
    )
    picker.allowsMultipleSelection = false
    picker.delegate = self
    presenter.present(picker, animated: true)
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    if let exportResult = pendingExportResult {
      pendingExportResult = nil
      cleanupTempExport()
      exportResult(true)
      return
    }
    if let importResult = pendingImportResult {
      pendingImportResult = nil
      guard let picked = urls.first else {
        importResult(nil)
        return
      }
      let needsStop = picked.startAccessingSecurityScopedResource()
      defer {
        if needsStop { picked.stopAccessingSecurityScopedResource() }
      }
      let content = try? String(contentsOf: picked, encoding: .utf8)
      importResult(content)
    }
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    if let exportResult = pendingExportResult {
      pendingExportResult = nil
      cleanupTempExport()
      exportResult(false)
    }
    if let importResult = pendingImportResult {
      pendingImportResult = nil
      importResult(nil)
    }
  }

  private func cleanupTempExport() {
    if let tempUrl = pendingExportTempUrl {
      try? FileManager.default.removeItem(at: tempUrl)
      pendingExportTempUrl = nil
    }
  }

  private func topViewController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .filter { $0.activationState == .foregroundActive }
    let window = scenes.flatMap { $0.windows }.first(where: { $0.isKeyWindow })
      ?? UIApplication.shared.connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .flatMap { $0.windows }
        .first
    var top = window?.rootViewController
    while let presented = top?.presentedViewController {
      top = presented
    }
    return top
  }
}

extension AppDelegate: FlutterStreamHandler {
  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    eventSink = events
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    eventSink = nil
    return nil
  }
}
