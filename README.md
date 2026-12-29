# Independent Chrome · 独立 Chrome

Open a fresh Chrome session with every launch on macOS or Windows. Tabs in one session share cookies. Closing the last tab ends that session.

每次启动打开一个使用临时用户目录的 Chrome 窗口。适合同时测试不同账号的登录状态。一个会话内的标签页共享数据，点击窗口关闭按钮即可关闭该窗口。关闭会话的最后一个标签页后，Playwright 会清理临时目录。

## 安装 / Setup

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

After setup, double-click `start.cmd`. For a launcher without a console, run `.\build.cmd` with the .NET Framework 4.x C# compiler installed. Keep the entire `dist\windows` directory together and create a shortcut to `Independent Chrome.exe`. This build is unsigned. Windows runtime testing is pending.

## 使用限制 / Limitations

- 构建产物记录本机 Node 路径。移动或升级 Node 后请重新构建。Rebuild locally if the Node executable moves.
- 下载的文件会保留，异常退出可能留下临时数据。Downloads persist and crashes can leave temporary files.
- 临时目录只隔离浏览器数据，网络和系统环境仍然共享。Sessions share the operating system and network.
- 测试浏览器不会自动更新。Keep Playwright and the matching test browser up to date. Use this tool for testing only.

## 测试 / Test

运行 `npm test` 验证两个会话的 Cookie 隔离、标签共享和独立关闭。The test opens and closes two visible sessions without navigating to an external site.

## License

MIT covers the launcher source. [Playwright Core](https://github.com/microsoft/playwright) uses Apache-2.0. Browsers and Node.js are installed separately and retain their own terms. Independent project, unaffiliated with Google.
