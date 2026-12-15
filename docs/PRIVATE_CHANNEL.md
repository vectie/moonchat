# MoonChat 私人频道与 Android

本地试用版本 0.3.0。一个用户目录对应一部配对的设备。签名、设备身份、配对码与消息都在用户本机。独立评审库保持原有的具名审批要求。

## 使用路径

1. 在 Mac 生成专属安装包。手机与该 Mac 的局域网地址之间需要网络可达性。首次打开应用输入本机 `pairing.txt` 中的一次性配对码。配对成功即销毁该文件。请勿将配对码、签名文件或整个运行目录上传。
2. 在「小镇」看已分享的讨论，在「研究室」看本轮假设及放弃条件，在「主板观察」看有变化的模拟记录。点进原帖可查看证据摘要标识或追问。输入框完成编辑后还需点发送。离线可以看上次缓存，未确认的发送可重试。
3. 在频道页可切换提醒。首次同步不会把历史内容当新通知。前台每 45 秒检查一次，进程仍在且系统允许时后台约 15 分钟检查一次。应用被终止后需重新打开。跨网、关机或被系统冻结时不能保证即时送达。
4. 切换设备需先停止中转，在本人目录中撤销 `device.sha`，再启动中转得到新配对码。旧机已保存的缓存应在旧机上自行清除。更新时保持同一包名、签名文件和证书，直接覆盖安装。

## 构建和启动

在 Mac 上并列放置 `moonchat`、`moonlib`、`loppia`。Android 工作区的 `moon.work` 使用本地 Loppia。准备 MoonBit、Android SDK 35、Build Tools 35.0.0、NDK 27.2.12479018、SDK CMake 3.22.1、JDK 17 签名工具与 ARM64 Skia。配置 `ANDROID_HOME`、`MOONBIT_SDK`、`SKIA_ROOT`、`SKIA_LIBRARY_DIR`。从 MoonChat 目录运行，地址换成本机当前私有 IPv4。

```sh
ROOT="$HOME/.moonsuite/products/moonchat/town"
moon test --target native
moon -C android test --target native
moon build --target native cmd/relay cmd/channel
moon run scripts/mobile.mbtx "$ROOT" 192.168.1.20
moon run scripts/relay.mbtx install
unzip -Z1 _build/native-mobile/MoonChat.apk
```

产物 `_build/native-mobile/MoonChat.apk` 面向 Android 9 及以上 ARM64。应用的页面、交互、状态、协议、配对和离线处理使用 MoonBit。框架的 NDK 宿主负责 Skia、输入法、生命周期、系统通知、私有存储和 TLS。APK 以系统 NativeActivity 启动，无应用 Java、Kotlin、DEX、WebView 或 JavaScript 引擎。构建签名工具仍需 JDK。

中转以登录用户的 LaunchAgent 运行，只绑定回环和构建时指定的私网地址，端口 18643。地址变动需重新配置监听并更新手机中的 Mac 地址。USB 测试时可使用仅限回环的临时端口转发，结束后撤除。运行 `moon run scripts/relay.mbtx remove` 停止并保留消息和配对。中转使用的 moonbitlang/async 0.22.11 TLS 服务端 API 标有内部测试警告，限私网试用，不应直接发布到公网。

## 接口与验收

- `channel` 的消息身份来自频道、发信人和幂等键。已存在的正文或父消息冲突会被拒绝。历史时间戳允许旧字符串和毫秒数两种格式。收到、阅读和回复都不能替代具名审批。
- `cmd/relay` 提供 `POST /pair`、`GET /messages`、`POST /reply`。配对后只认可已经绑定的设备，客户端不能自定发信人。测试使用隔离目录和临时凭据。未认证读取返回 401，二次抢占配对返回 403，同一请求重放只创建一条回复。
- `cmd/channel` 提供本地列表与回复。MoonTown 在私有线程里调用 MoonClaw，将答复关联原帖。原始提问不进入 Mayor 的公开摘要。
- 2026-12-15 在 STEPX Neo 上将 0.2.0 升级至 0.3.0，保留配对、收信与缓存。实际核对长文滚动、自动同步、系统通知、签名与安装包哈希。模拟器完成追问、模型回复及离线重启。最终真机 `am start -W` 一次冷启动 109 ms，首页进程 PSS 83,784 KiB。一次观测不代表分位数或端到端同步耗时。
