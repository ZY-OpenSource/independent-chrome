using System;
using System.Diagnostics;
using System.IO;
using System.Windows.Forms;

internal static class Launcher {
    [STAThread]
    private static void Main() {
        try {
            string dir = AppDomain.CurrentDomain.BaseDirectory;
            string node = File.ReadAllText(Path.Combine(dir, "node-path")).Trim();
            if (!Path.IsPathRooted(node) || !File.Exists(node))
                throw new FileNotFoundException("Rebuild the launcher after installing Node.js.");
            var info = new ProcessStartInfo(node, "browser.cjs") {
                WorkingDirectory = dir,
                UseShellExecute = false,
                CreateNoWindow = true
            };
            using (var child = Process.Start(info)) {
                child.WaitForExit();
                if (child.ExitCode != 0)
                    throw new Exception("Run npm start in the source directory to check Node.js and Chrome.");
            }
        } catch (Exception error) {
            MessageBox.Show(error.Message, "Independent Chrome", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
