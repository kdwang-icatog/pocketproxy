# 口袋代理 PocketProxy

[中文](#中文) · [English](#english)

---

## 中文

让电脑上的浏览器和其他支持代理的应用通过 iPhone 上网。电脑可以连接 iPhone 的个人热点，也可以和它连同一个 Wi-Fi。VPN 能否用于这些连接，取决于 iPhone 上的 VPN 应用和分流规则。

### 原生 iPhone App · 测试版

1. 在 iOS 16 或更高版本的 iPhone 上安装 [AltStore Classic](https://faq.altstore.io/altstore-classic)。从 [GitHub 发布页](https://github.com/kdwang-icatog/pocketproxy/releases/tag/ios-latest) 下载 `PocketProxy-unsigned.ipa`，保存到“文件”。
2. 打开 AltStore Classic，在“My Apps”里点“+”，选择 IPA，用自己的 Apple ID 签名安装。免费账号需要每 7 天续签一次。[续签说明](https://faq.altstore.io/altstore-classic/your-altstore)
3. 如果已经在用 iSH 版，先停止它，避免两个版本同时占用 8080 端口。打开口袋代理，允许本地网络访问。在电脑的代理设置中填入 App 显示的地址和端口，在浏览器打开 `http://地址:端口/` 检查连接。

静音播放默认开启，无需麦克风权限。定位默认关闭。选择开启定位后，App 会请求定位权限，通过持续接收位置更新延长后台运行时间，位置不会保存或上传。iOS 仍可能中断后台运行。点“停止”会一并关闭静音播放、定位和屏幕常亮。

### iSH 版 · 1.0.14

- 免费,装在免费的 [iSH Shell](https://apps.apple.com/app/id1436902243) 里,只用 Python 标准库。
- 同一个端口支持 HTTP、HTTPS(CONNECT)和 SOCKS5,默认端口 8080,可改。
- 热点和同一 Wi-Fi 两种连法都行,界面自动给出电脑要填的地址。
- iPhone 上有网页界面(Safari 打开 `http://127.0.0.1:8090`):启动、停止、休息省电、连接数与流量、最近记录。
- 自动升级:每个新版本都有作者的 Ed25519 签名,校验通过才安装。
- 只接受局域网和本机的连接;不记录、不上传你访问的内容。问题报告由你手动发送,并去掉访问过的网站。

#### 安装 iSH 版

从 1.0.13 或更早版本迁移时，请手动运行下方命令一次。安装器验证程序签名后再替换旧程序，保留端口设置。
1. App Store 安装免费的 **iSH Shell**。
2. 打开 iSH,输入下面一行后回车(首次要装 Python,常要 5–15 分钟,请别切走):
   ```
   apk add curl && curl -qfsS --proto "=https" --retry 2 --max-time 90 https://raw.githubusercontent.com/ssdawjss/d-i13whabio2/main/install.sh -o /tmp/pocketproxy-install.sh && sh /tmp/pocketproxy-install.sh
   ```
3. 显示"代理:运行中"和电脑要填的地址,就装好了。

详细用法、一键启动(快捷指令)、常见问题见 [使用说明](使用说明.md);每个版本的改动见 [更新记录](CHANGELOG.md)。

### 已知限制
- iSH 是模拟器,速度适合网页和聊天,不适合大文件。
- iSH 版通过持续读取定位延长后台运行时间，位置不会保存或上传。切到其他 App 后仍可能被暂停，切回即恢复。
- 公开版只通过 GitHub 的组织发布仓库下载程序和检查版本。诊断报告需用户自行发送。
- 请遵守你所在地区的法律法规使用。

### 反馈与支持
- 在 iSH 版中点“遇到问题” → “生成问题报告” → “复制报告”，将报告发到 pocket-feedback.ride078@passinbox.com。
- 两个版本都可以免费使用。如果口袋代理帮到了你，欢迎在[爱发电](https://afdian.com/a/kongkong890)支持真机测试和文档维护。

---

## English

Route a browser or another proxy-aware app on your computer through your iPhone. Connect to Personal Hotspot or join the same Wi-Fi network. Whether traffic uses the phone’s VPN depends on the VPN app and its routing rules.

### Native iPhone app · Beta

1. Install [AltStore Classic](https://faq.altstore.io/altstore-classic) on an iPhone running iOS 16 or later. Download `PocketProxy-unsigned.ipa` from the [GitHub release](https://github.com/kdwang-icatog/pocketproxy/releases/tag/ios-latest) and save it to Files.
2. In AltStore Classic, open My Apps, tap **+**, and choose the IPA. Sign with your own Apple ID. Free accounts need to [refresh the app](https://faq.altstore.io/altstore-classic/your-altstore) every 7 days.
3. Stop the iSH proxy first if it uses the same port. Open PocketProxy and allow local network access. Enter the displayed address and port in the computer’s proxy settings. Visit `http://address:port/` using those values to check connectivity.

Silent playback is on by default and requires no microphone access. Location is off by default. If enabled, the app requests permission to receive location updates to help it keep running in the background. It never stores or uploads coordinates. iOS can still suspend the app. Stopping the proxy also stops playback and location updates and restores automatic screen locking.

### iSH edition · 1.0.14

- Free. Runs inside the free [iSH Shell](https://apps.apple.com/app/id1436902243) app, Python standard library only.
- HTTP, HTTPS (CONNECT) and SOCKS5 on one port (default 8080, configurable).
- Works over Personal Hotspot or a shared Wi-Fi network; the UI shows the address to enter on the computer.
- Web UI on the iPhone (`http://127.0.0.1:8090` in Safari): start, stop, rest mode to save battery, connection and traffic stats, recent log.
- Auto-update: every release is Ed25519-signed and only installed after the signature checks out.
- Accepts connections from the local network and the iPhone itself only. Nothing you browse is recorded or uploaded; problem reports are sent manually by you, with visited sites removed.

#### Install the iSH edition

If you have version 1.0.13 or earlier, run the command below once to migrate. The installer verifies the program signature before replacing it and keeps your port settings.
1. Install the free **iSH Shell** app from the App Store.
2. In iSH, run (the first run installs Python and can take 5–15 minutes; keep iSH in the foreground):
   ```
   apk add curl && curl -qfsS --proto "=https" --retry 2 --max-time 90 https://raw.githubusercontent.com/ssdawjss/d-i13whabio2/main/install.sh -o /tmp/pocketproxy-install.sh && sh /tmp/pocketproxy-install.sh
   ```
3. When it shows the proxy as running together with the address for your computer, you're done.

The detailed guide (in Chinese) is in [使用说明.md](使用说明.md); release notes are in [CHANGELOG.md](CHANGELOG.md).

### Known limitations
- iSH is an emulator: fine for browsing and chat, slow for large downloads.
- The iSH edition uses continuous location updates to extend background runtime. It never stores or uploads coordinates. iOS may still suspend iSH until you reopen it.
- The public edition fetches updates, instructions and release notes from the distribution repository on GitHub. Diagnostic reports are sent manually.
- Use it in accordance with the laws where you live.

### Feedback and support
- In the iSH edition, tap “遇到问题” → “生成问题报告” → “复制报告” to copy a diagnostic report. Email it to pocket-feedback.ride078@passinbox.com.
- Both editions are free to use. If PocketProxy helps you, you can [support the project on Afdian](https://afdian.com/a/kongkong890) to help fund device testing and documentation.
