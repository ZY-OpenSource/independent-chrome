import AppKit

final class Launcher: NSObject, NSApplicationDelegate {
    private var sessions = 0

    func applicationDidFinishLaunching(_ notification: Notification) {
        launch()
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        launch()
        return false
    }

    private func finished(failed: Bool) {
        sessions -= 1
        if failed {
            let alert = NSAlert()
            alert.messageText = "Could not start Independent Chrome"
            alert.informativeText = "Run npm start in the source directory for details. Check Node.js and Chrome, then rebuild with npm run build."
            alert.runModal()
        }
        if sessions == 0 { NSApp.terminate(nil) }
    }

    private func launch() {
        sessions += 1
        do {
            let resources = Bundle.main.resourceURL!
            let node = try String(contentsOf: resources.appendingPathComponent("node-path"), encoding: .utf8)
            let child = Process()
            child.executableURL = URL(fileURLWithPath: node)
            child.arguments = [resources.appendingPathComponent("browser.cjs").path]
            child.terminationHandler = { process in
                DispatchQueue.main.async { self.finished(failed: process.terminationStatus != 0) }
            }
            try child.run()
        } catch {
            finished(failed: true)
        }
    }
}

let delegate = Launcher()
let app = NSApplication.shared
app.delegate = delegate
app.run()
