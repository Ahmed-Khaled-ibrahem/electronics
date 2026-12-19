import Flutter
import LinkPresentation
import UIKit

/// Shares plain text with the app icon as the share sheet's preview.
/// share_plus can't set a preview image for text.
enum ShareHandler {
  static func register(with messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "electronics/share", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "shareText" else {
        return result(FlutterMethodNotImplemented)
      }
      guard let args = call.arguments as? [String: Any],
        let text = args["text"] as? String,
        let title = args["title"] as? String,
        let presenter = topViewController()
      else {
        return result(FlutterError(code: "share_failed", message: nil, details: nil))
      }
      let sheet = UIActivityViewController(
        activityItems: [SharedText(text: text, title: title)],
        applicationActivities: nil
      )
      if UIDevice.current.userInterfaceIdiom == .pad,
        let popover = sheet.popoverPresentationController
      {
        popover.sourceView = presenter.view
        popover.sourceRect = origin(args, in: presenter.view)
      }
      presenter.present(sheet, animated: true)
      result(nil)
    }
  }

  /// The tapped button's rect, or the view's center when it wasn't sent.
  private static func origin(_ args: [String: Any], in view: UIView) -> CGRect {
    guard let x = args["x"] as? Double, let y = args["y"] as? Double,
      let width = args["width"] as? Double, let height = args["height"] as? Double
    else {
      return CGRect(x: view.bounds.midX, y: view.bounds.midY, width: 1, height: 1)
    }
    return view.convert(CGRect(x: x, y: y, width: width, height: height), from: nil)
  }

  private static func topViewController() -> UIViewController? {
    let windows = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .flatMap { $0.windows }
    var top = (windows.first { $0.isKeyWindow } ?? windows.first)?.rootViewController
    while let next = top?.presentedViewController { top = next }
    return top
  }
}

private final class SharedText: NSObject, UIActivityItemSource {
  init(text: String, title: String) {
    self.text = text
    self.title = title
  }

  private let text: String
  private let title: String

  func activityViewControllerPlaceholderItem(_: UIActivityViewController) -> Any { text }

  func activityViewController(
    _: UIActivityViewController,
    itemForActivityType _: UIActivity.ActivityType?
  ) -> Any? { text }

  func activityViewController(
    _: UIActivityViewController,
    subjectForActivityType _: UIActivity.ActivityType?
  ) -> String { title }

  func activityViewControllerLinkMetadata(_: UIActivityViewController) -> LPLinkMetadata? {
    let metadata = LPLinkMetadata()
    metadata.title = title
    if let icon = Self.appIcon {
      metadata.iconProvider = NSItemProvider(object: icon)
    }
    return metadata
  }

  private static var appIcon: UIImage? {
    let icons = Bundle.main.object(forInfoDictionaryKey: "CFBundleIcons") as? [String: Any]
    let primary = icons?["CFBundlePrimaryIcon"] as? [String: Any]
    let files = primary?["CFBundleIconFiles"] as? [String]
    return files?.last.flatMap { UIImage(named: $0) }
  }
}
