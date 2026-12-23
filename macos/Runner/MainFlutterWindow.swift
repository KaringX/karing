import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
    override func awakeFromNib() {
        // Keep the Flutter window hidden until Dart reads the startup
        // hideAfterLaunch setting. This prevents the window from flashing
        // visible during macOS application launch.
        self.orderOut(nil)

        let flutterViewController = FlutterViewController()
        let windowFrame = self.frame
        self.contentViewController = flutterViewController
        self.setFrame(windowFrame, display: false)
        self.setContentSize(NSSize(width: 400, height: 700))
        //let window: NSWindow! = self.contentView?.window
        //window.styleMask.remove(.resizable)
        RegisterGeneratedPlugins(registry: flutterViewController)

        super.awakeFromNib()
    }
}
