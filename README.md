# Independent Chrome · 独立 Chrome

Open a fresh Chrome session with every launch on macOS or Windows. Tabs in one session share cookies. Closing the last tab ends that session.

每次启动打开一个使用临时用户目录的 Chrome 窗口。适合同时测试不同账号的登录状态。一个会话内的标签页共享数据，点击窗口关闭按钮即可关闭该窗口。关闭会话的最后一个标签页后，Playwright 会清理临时目录。

独立窗口默认关闭 Chrome 自动翻译提示，正常使用的 Chrome 设置保持不变。Windows v1.0.0 和 v1.0.1 用户可直接运行新安装包升级。

Independent windows suppress Chrome translation prompts without changing your regular Chrome settings. On Windows, run Setup over v1.0.0 or v1.0.1 to upgrade.

## 直接下载 / Download

[Mac · Apple Silicon DMG](https://github.com/ZY-OpenSource/independent-chrome/releases/latest/download/IndependentChrome-Mac-arm64.dmg) · [Windows x64 Setup](https://github.com/ZY-OpenSource/independent-chrome/releases/latest/download/IndependentChrome-Windows-x64-Setup.exe) · [校验值 / SHA256](https://github.com/ZY-OpenSource/independent-chrome/releases/latest/download/SHA256.txt)

请先安装 Google Chrome。Mac 打开 DMG 后拖入 Applications，Windows 双击 EXE 安装。安装包内置 Node.js 和 Playwright，无需执行下方源码命令。Mac 未公证，Windows 未签名，系统可能提示无法验证开发者。

Install Google Chrome first. Drag the Mac app to Applications or run Windows Setup. Node.js and Playwright are included. macOS packages are not notarized and Windows packages are unsigned.

## Windows 旧版升级 / Upgrading on Windows

**不用先卸载旧版或 Google Chrome。** 旧分享版 2.0 和 GitHub 版 v1.0.2 分开编号。新版 Setup 会创建新入口，旧便携程序和任务栏图标可能仍然保留。

1. 保存工作，关闭所有「独立 Chrome」窗口。若任务栏固定了旧启动器，右键取消固定，保留普通 Chrome 图标。
2. 用原来的 Windows 账户运行 [IndependentChrome-Windows-x64-Setup.exe](https://github.com/ZY-OpenSource/independent-chrome/releases/latest/download/IndependentChrome-Windows-x64-Setup.exe)，按默认路径安装。
3. 从**新桌面快捷方式**打开两次，关闭一个窗口，确认另一个仍可使用。需要固定到任务栏时，固定新启动器。右键快捷方式查看「属性 → 目标」，默认应为 `%LOCALAPPDATA%\Programs\Independent Chrome\Independent Chrome.exe`。
4. 确认新版正常后，可按下表清理旧版。不确定就保留。

| 原来怎么启动 | 如何处理 |
| --- | --- |
| 直接双击便携版 `IndependentChrome-Windows-x64.exe` | 可将原来保存的这个 EXE 和仍指向它的旧快捷方式移到回收站。 |
| 以前运行过 `install.cmd` | 按 Win + R，输入 `%LOCALAPPDATA%\IndependentChrome`。只清理旧的 `IndependentChrome.exe` 和仍指向它的快捷方式，保留整个目录及其他文件。 |
| 已用本页的 v1.0.2 Setup 安装 | 已是同一版本，无需重复安装或清理。 |

**English:** The portable 2.0 and GitHub v1.0.2 releases use separate numbering. Keep Google Chrome installed. Save your work, close all Independent Chrome windows and unpin the old launcher. Run Setup under the same Windows account. Open the new desktop shortcut twice, close one window and check that the other still works. Pin the new launcher if desired. Only then recycle the old portable EXE or the legacy `%LOCALAPPDATA%\IndependentChrome\IndependentChrome.exe` and shortcuts that still point to it. Keep the folder and other files. Skip these steps if you already installed v1.0.2 with Setup.

## 从源码运行 / Run from source

安装 Node.js 20 或更高版本和 npm，下载源码并解压，在项目目录执行以下命令。

Install Node.js 20+ with npm. Extract the source and run these commands in the project folder.

```sh
npm ci
npm run setup:browser
npm start
```

第二条命令下载匹配版本的测试浏览器。跳过这一步且本机没有匹配的缓存时，程序尝试使用已安装的 Google Chrome。

The second command downloads the matching test browser. Without a cached test browser the launcher tries the installed Google Chrome. Repeat `npm start` from a second terminal for another session.

## macOS

安装 Xcode Command Line Tools 后运行 `npm run build`。将 `dist/Independent Chrome.app` 拖到 Dock，每点击一次打开一个新会话。

With Xcode Command Line Tools installed, run `npm run build` and drag `dist/Independent Chrome.app` to the Dock. The local build is ad-hoc signed.

## Windows

完成安装后可以直接双击 `start.cmd`。需要无终端窗口的启动器时，运行 `.\build.cmd`，然后双击 `dist\windows\Independent Chrome.exe`。保留整个 windows 文件夹，可为 EXE 创建快捷方式。

After setup, double-click `start.cmd`. For a launcher without a console, run `.\build.cmd` with the .NET Framework 4.x C# compiler installed. Keep the entire `dist\windows` directory together and create a shortcut to `Independent Chrome.exe`. This build is unsigned.

## 使用限制 / Limitations

- 构建时复制 Node 可执行文件。Mac 如未自动找到许可文件，可设置 NODE_LICENSE 指向相应 Node 版本的 LICENSE。Set NODE_LICENSE if the Node license is outside the installation root.
- 下载的文件会保留，异常退出可能留下临时数据。Downloads persist and crashes can leave temporary files.
- 临时目录只隔离浏览器数据，网络和系统环境仍然共享。Sessions share the operating system and network.
- 测试浏览器不会自动更新。Keep Playwright and the matching test browser up to date. Use this tool for testing only.

## 测试 / Test

运行 `npm test` 验证两个会话的 Cookie 隔离、标签共享和独立关闭。The test opens and closes two visible sessions without navigating to an external site.

## License

MIT covers the launcher source. [Playwright Core](https://github.com/microsoft/playwright) uses Apache-2.0. Release installers include Node.js with its license. Browsers are installed separately and retain their own terms. Independent project, unaffiliated with Google.
