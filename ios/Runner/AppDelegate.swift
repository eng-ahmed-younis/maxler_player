import Flutter
import UIKit
import UniformTypeIdentifiers

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var mediaChannel: FlutterMethodChannel?
  private var mediaOpenedEvent: String?
  private var pendingMediaURL: URL?
  private let mediaImports = DispatchQueue(label: "com.maxler.player.media-import")

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "MaxlerExternalMedia"),
          let contractURL = Bundle.main.url(
            forResource: registrar.lookupKey(forAsset: "assets/config/external_media_channel.json"),
            withExtension: nil
          ),
          let contractData = try? Data(contentsOf: contractURL),
          let contract = (try? JSONDecoder().decode([String: String].self, from: contractData)),
          let name = contract["name"],
          let getInitialMedia = contract["getInitialMedia"],
          let onMediaOpened = contract["onMediaOpened"] else {
      return
    }
    let channel = FlutterMethodChannel(
      name: name,
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    mediaChannel = channel
    mediaOpenedEvent = onMediaOpened
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == getInitialMedia else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let self, let url = self.pendingMediaURL else {
        result(nil)
        return
      }
      self.pendingMediaURL = nil
      self.mediaImports.async {
        do {
          let payload = try Self.mediaPayload(for: url)
          DispatchQueue.main.async { result(payload) }
        } catch {
          DispatchQueue.main.async {
            result(FlutterError(code: "media_import_failed", message: nil, details: nil))
          }
        }
      }
    }
  }

  func acceptExternalMedia(_ url: URL) {
    guard url.isFileURL || (url.scheme == "maxler" && url.host == "open") else { return }
    pendingMediaURL = url
    if let event = mediaOpenedEvent {
      mediaChannel?.invokeMethod(event, arguments: nil)
    }
  }

  private nonisolated static func mediaPayload(for url: URL) throws -> [String: Any] {
    guard url.isFileURL else { return ["uri": url.absoluteString] }

    let scoped = url.startAccessingSecurityScopedResource()
    defer {
      if scoped { url.stopAccessingSecurityScopedResource() }
    }
    let values = try? url.resourceValues(forKeys: [
      .nameKey, .fileSizeKey, .contentTypeKey, .isDirectoryKey,
    ])
    if values?.isDirectory == true { throw CocoaError(.fileReadUnknown) }
    let type = values?.contentType ?? UTType(filenameExtension: url.pathExtension)
    let mime = type?.preferredMIMEType
      ?? (type?.conforms(to: .audio) == true ? "audio/*" : nil)
      ?? (type?.conforms(to: .movie) == true || type?.conforms(to: .video) == true ? "video/*" : nil)
    let playableURL = try importIfNeeded(url)
    var payload: [String: Any] = [
      "uri": playableURL.absoluteString,
      "name": values?.name ?? url.lastPathComponent,
    ]
    if let size = values?.fileSize { payload["size"] = size }
    if let mime { payload["providerType"] = mime }
    return payload
  }

  private nonisolated static func importIfNeeded(_ url: URL) throws -> URL {
    let sandbox = URL(fileURLWithPath: NSHomeDirectory()).resolvingSymlinksInPath().path
    if url.resolvingSymlinksInPath().path.hasPrefix(sandbox + "/") {
      return url
    }

    // Keep access after the provider's security scope ends and during playback.
    let files = FileManager.default
    let cache = try files.url(for: .cachesDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
    let directory = cache.appendingPathComponent("external_media", isDirectory: true)
      .appendingPathComponent(UUID().uuidString, isDirectory: true)
    try files.createDirectory(at: directory, withIntermediateDirectories: true)
    let destination = directory.appendingPathComponent(url.lastPathComponent)
    var coordinationError: NSError?
    var copyError: Error?
    NSFileCoordinator().coordinate(readingItemAt: url, options: [], error: &coordinationError) {
      coordinatedURL in
      do {
        try files.copyItem(at: coordinatedURL, to: destination)
      } catch {
        copyError = error
      }
    }
    let readError: Error? = coordinationError
    if let error = readError ?? copyError {
      try? files.removeItem(at: directory)
      throw error
    }
    return destination
  }
}
