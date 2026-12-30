修复浏览器退出时临时目录清理过早的问题。

Allow Chrome to finish writing before removing its temporary profile.

修复 v1.0.1 在部分 Chrome 版本上仍会弹出翻译提示的问题。每次启动时仅在临时配置中关闭自动翻译提示。

Fix translation prompts that could still appear in v1.0.1. Each new temporary profile starts with translation offers turned off.

## 下载与安装 / Download and install

请先安装 Google Chrome。安装包内置 Node.js 和 Playwright，无需 npm 或开发工具。

- **Mac（Apple 芯片）** 下载 `IndependentChrome-Mac-arm64.dmg`，打开后把 Independent Chrome 拖到 Applications，再从应用程序拖到 Dock。
- **Windows 10/11 x64** 下载 `IndependentChrome-Windows-x64-Setup.exe`，双击安装，使用桌面或开始菜单快捷方式。
- 每次启动创建独立会话，关闭最后一个标签页后清理临时数据。已缓存匹配版本的 Chrome for Testing 时会优先使用它。

Mac 为本地签名，未经 Apple 公证。Windows 安装包未签名。系统可能提示无法验证开发者。请核对 SHA256.txt 并遵守设备安全策略。

Install Google Chrome first. Node.js and Playwright are included. On Apple Silicon, drag the app from the DMG into Applications. On Windows x64, run Setup and use the desktop shortcut. Each launch creates a fresh session. macOS builds are ad-hoc signed and unnotarized. Windows builds are unsigned. Check SHA256.txt before installing.

## Windows 旧版升级 / Upgrading on Windows

**不用先卸载旧版或 Google Chrome。** 旧分享版 2.0 和 GitHub 版 v1.0.3 分开编号。新版 Setup 会创建新入口，旧便携程序和任务栏图标可能仍然保留。

1. 保存工作，关闭所有「独立 Chrome」窗口。若任务栏固定了旧启动器，右键取消固定，保留普通 Chrome 图标。
2. 用原来的 Windows 账户运行 [IndependentChrome-Windows-x64-Setup.exe](https://github.com/ZY-OpenSource/independent-chrome/releases/download/v1.0.3/IndependentChrome-Windows-x64-Setup.exe)，按默认路径安装。
3. 从**新桌面快捷方式**打开两次，关闭一个窗口，确认另一个仍可使用。需要固定到任务栏时，固定新启动器。右键快捷方式查看「属性 → 目标」，默认应为 `%LOCALAPPDATA%\Programs\Independent Chrome\Independent Chrome.exe`。
4. 确认新版正常后，可按下表清理旧版。不确定就保留。

| 原来怎么启动 | 如何处理 |
| --- | --- |
| 直接双击便携版 `IndependentChrome-Windows-x64.exe` | 可将原来保存的这个 EXE 和仍指向它的旧快捷方式移到回收站。 |
| 以前运行过 `install.cmd` | 按 Win + R，输入 `%LOCALAPPDATA%\IndependentChrome`。只清理旧的 `IndependentChrome.exe` 和仍指向它的快捷方式，保留整个目录及其他文件。 |
| 已用本页的 v1.0.3 Setup 安装 | 已是同一版本，无需重复安装或清理。 |

**English:** The portable 2.0 and GitHub v1.0.3 releases use separate numbering. Keep Google Chrome installed. Save your work, close all Independent Chrome windows and unpin the old launcher. Run Setup under the same Windows account. Open the new desktop shortcut twice, close one window and check that the other still works. Pin the new launcher if desired. Only then recycle the old portable EXE or the legacy `%LOCALAPPDATA%\IndependentChrome\IndependentChrome.exe` and shortcuts that still point to it. Keep the folder and other files. Skip these steps if you already installed v1.0.3 with Setup.
