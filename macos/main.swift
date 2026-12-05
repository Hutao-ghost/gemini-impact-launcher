import AppKit
import WebKit

final class BorderlessKeyWindow: NSWindow {
    override var canBecomeKey: Bool { true }
    override var canBecomeMain: Bool { true }
}

final class LauncherDelegate: NSObject, NSApplicationDelegate, WKScriptMessageHandler {
    private var window: BorderlessKeyWindow!
    private var webView: WKWebView!
    private var launchedTarget = false
    private let targetAppURL = URL(fileURLWithPath: "/Applications/Antigravity.app")

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)

        let screenFrame = NSScreen.main?.frame ?? NSRect(x: 0, y: 0, width: 1440, height: 900)
        window = BorderlessKeyWindow(
            contentRect: screenFrame,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.backgroundColor = .white
        window.isOpaque = true
        window.hasShadow = false
        // 保持 screenSaver 最高层级，确保元素加载动画始终稳稳显示在最前面不被遮挡
        window.level = .screenSaver
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]

        let config = WKWebViewConfiguration()
        config.mediaTypesRequiringUserActionForPlayback = []
        config.preferences.setValue(true, forKey: "allowFileAccessFromFileURLs")
        config.userContentController.add(self, name: "launcher")

        webView = WKWebView(frame: window.contentView!.bounds, configuration: config)
        webView.autoresizingMask = [.width, .height]
        webView.setValue(false, forKey: "drawsBackground")

        window.contentView?.addSubview(webView)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)

        if let resURL = Bundle.main.resourceURL {
            let indexURL = resURL.appendingPathComponent("web/index.html")
            webView.loadFileURL(indexURL, allowingReadAccessTo: resURL)
        }
    }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let action = message.body as? String else { return }
        switch action {
        case "launch":
            openTargetApp(activate: false)
        case "finish":
            openTargetApp(activate: true)
            // 稍微留出 0.15s 让 Antigravity 窗口就绪后再淡出启动器
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                self.fadeOutAndQuit(duration: 0.36)
            }
        case "launchAndFinish":
            openTargetApp(activate: true)
            fadeOutAndQuit(duration: 0.20)
        case "quit":
            NSApp.terminate(nil)
        default:
            break
        }
    }

    private func isTargetAlreadyRunning() -> Bool {
        let running = NSWorkspace.shared.runningApplications
        return running.contains { app in
            if let url = app.bundleURL, url.standardizedFileURL == targetAppURL.standardizedFileURL {
                return true
            }
            return app.localizedName == "Antigravity"
        }
    }

    private func openTargetApp(activate: Bool) {
        guard FileManager.default.fileExists(atPath: targetAppURL.path) else { return }
        // 如果是静默预热且 Antigravity 已经在运行，直接跳过，避免把现有窗口顶出来抢焦点
        if !activate && (launchedTarget || isTargetAlreadyRunning()) {
            return
        }
        launchedTarget = true

        let openConfig = NSWorkspace.OpenConfiguration()
        openConfig.activates = activate
        openConfig.hides = !activate
        NSWorkspace.shared.openApplication(at: targetAppURL, configuration: openConfig) { _, _ in }
    }

    private func fadeOutAndQuit(duration: TimeInterval = 0.38) {
        NSAnimationContext.runAnimationGroup({ ctx in
            ctx.duration = duration
            window.animator().alphaValue = 0.0
        }, completionHandler: {
            DispatchQueue.main.async {
                NSApp.terminate(nil)
            }
        })
    }
}

let app = NSApplication.shared
let delegate = LauncherDelegate()
app.delegate = delegate
app.run()
