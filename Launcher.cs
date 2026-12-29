using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;

internal static class Launcher {
    [STAThread]
    private static void Main() {
        try {
            string dir = AppDomain.CurrentDomain.BaseDirectory;
            string node = Path.Combine(dir, "node.exe");
            if (!Path.IsPathRooted(node) || !File.Exists(node))
                throw new FileNotFoundException("Please reinstall Independent Chrome.");
            var info = new ProcessStartInfo(node, "browser.cjs") {
                WorkingDirectory = dir,
                UseShellExecute = false,
                CreateNoWindow = true
            };
            using (var child = Process.Start(info)) {
                child.WaitForExit();
                if (child.ExitCode != 0)
                    throw new Exception("请确认已安装 Google Chrome。Please install Google Chrome or check your browser installation.");
            }
        } catch (Exception error) {
            MessageBox.Show(error.Message, "Independent Chrome", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
