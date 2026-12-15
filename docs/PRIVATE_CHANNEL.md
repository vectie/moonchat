# MoonChat 私人频道与 Android

从 0.4.0 起，STEPX Neo 使用 `https://kq.vectie.cc/moonchat/v1/messages`。这是受保护的 API，普通浏览器打开会收到 401。手机直接请求公网，无需接线、同一局域网或端口转发。覆盖安装保留配对和缓存。

## 收信和追问

- 在「小镇」看已分享的讨论，在「研究室」看假设及放弃条件，在「主板观察」看有变化的模拟记录。点进原帖看证据或追问，编辑完成后点发送。未确认的发送保留草稿和同一请求标识。
- 切换频道可以开关提醒。首次同步不通知历史消息。0.5.0 打开或回到前台时立即同步，公网连接可用时订阅更新。离线可读缓存。锁屏、切到后台或进程结束后可能要回到应用才能收到通知。
- 服务器独立保存已投递记录，Mac 睡眠时也能收取这些消息、提交追问。新研究、取回追问和调用 MoonClaw 需要原工作站运行。同步失败时等待下一轮。
- 这是单个所有者和单台配对设备的部署。HTTPS 和 SSH 保护传输，服务器持有可读的频道副本，包含追问。没有端到端加密。工作区文件、未发布的研究日志、签名私钥、设备原始凭据和审批凭证均不参与同步。收到或回复消息没有审批效力。

## 架构

```text
Mac  MoonTown / MoonFish → MoonChat messages ← MoonClaw
                       ↕ channel sync · 目录变化或每 60 秒
公网机  SSH 限定命令 → 私有消息目录 ← MoonBit relay --edge
                                          ↕ 127.0.0.1:18644
手机  Loppia NativeActivity ← HTTPS 443 → Nginx /moonchat/v1/
```

Mac 从 `channel` 读取已发布消息，向受限 SSH 命令发送 ID 清单和新增内容。服务器按不可变 ID 写入，传回本机还没有的 owner 回复。Mac 逐条核对原帖、来源、标题、频道、线程和消息结构，写入后由 MoonTown 原有目录监听处理。确认丢失时可以重发，服务器缺少已确认文件时会重传。目录是只追加存储，手工删除文件不能用于撤回。Mac 仍持有的内容可恢复，服务器尚未同步回 Mac 的追问需要独立备份。

### 公网订阅

手机读取 `/messages` 后，用配对凭据和 `X-MoonChat-Count` 请求 `GET /moonchat/v1/watch`。中转先监听目录再比对条数，覆盖读取和订阅之间抵达的消息。条数变化时返回 200 和空对象，手机另行鉴权读取消息。空闲 50 秒返回 204 并续订，期间无需反复传输历史记录。每次续订仍会产生一次 HTTPS 请求和一次目录计数。这个协议依赖单设备收取完整、只追加的历史记录。

订阅和发送使用独立请求。中转、Nginx、客户端等待上限依次为 56、60、65 秒。连接中断后，应用能运行时按 2 至 60 秒退避重试。老版本私网模式仍用定时检查。升级先部署中转和 Nginx，再升级手机，原版客户端可继续读取消息。

## 构建

Mac 上并列放置 `moonchat`、`moonlib`、`loppia`。Android 的 `moon.work` 使用本地 Loppia。准备 MoonBit、Android SDK 35、Build Tools 35.0.0、NDK 27.2.12479018、SDK CMake 3.22.1、JDK 17 签名工具与 ARM64 Skia。设置 `ANDROID_HOME`、`MOONBIT_SDK`、`SKIA_ROOT`、`SKIA_LIBRARY_DIR`。

```sh
ROOT="$HOME/.moonsuite/products/moonchat/town"
moon test --target native
moon -C android test --target native
MOONBIT_NEW_NATIVE=0 moon build --target native --release cmd/relay cmd/channel
moon run scripts/mobile.mbtx "$ROOT" kq.vectie.cc
unzip -Z1 _build/native-mobile/MoonChat.apk
```

应用面向 Android 9 及以上 ARM64，使用 MoonBit、Loppia、Skia 和系统 NativeActivity，无应用 Java、Kotlin、DEX、WebView 或 JavaScript 引擎。公网包的 `assets/https-host` 固定允许的主机，使用系统信任链和 HTTPS 主机名检查，证书续签无需重新打包。更新必须保留包名和签名。严禁上传签名文件或整个运行目录。

## 部署和恢复

1. 在 Linux x86_64 构建同版原生 relay。若服务器 SDK 较旧，本次采用 Mac 生成的 `_build/native/release/build/cmd/relay/relay.c`、同版 MoonBit 的 `include` 和 `lib/runtime`、同版 moonbitlang/async 的原生依赖源文件，在隔离临时目录用 Linux gcc 链接。不要替换服务器上的共享工具链。目录含上述文件和 async 的 `src` 下列目录时可使用以下构建命令。

   ```sh
   gcc -O2 -Iinclude -fwrapv -fno-strict-aliasing -ffp-contract=off \
     -DMOONBIT_NATIVE_EXIT_ON_PANIC relay.c lib/runtime/*.c fs/*.c \
     internal/{c_buffer,env_util,fd_util,os_string,event_loop}/*.c \
     os_error/*.c socket/*.c tls/*.c types/*.c -lpthread -lm -ldl -lssl -lcrypto -o relay
   ```

2. 创建系统用户 moonchat。家目录 `/var/lib/moonchat` 和 `.ssh/authorized_keys` 归 root，仅 `/var/lib/moonchat/channel` 归 moonchat 且权限 0700。将 relay 安装为 root 所有的 `/usr/local/libexec/moonchat-relay`。迁移已有设备时，仅将原目录的 `device.sha` 通过受控连接放入服务器频道目录，属主 moonchat、权限 0600。不要传设备密钥。新设备按下文配对。
3. Mac 单独生成无交互的 Ed25519 发布密钥 `$ROOT/publisher`，只给服务器登记公钥。服务账号仅允许该同步命令，公钥行前缀如下。

   ```text
   restrict,command="/usr/local/libexec/moonchat-relay /var/lib/moonchat/channel --sync"
   ```

4. 安装 `deploy/moonchat-edge.service` 到 `/etc/systemd/system/`，执行 `systemctl daemon-reload` 和 `systemctl enable --now moonchat-edge`。确认 18644 只监听 127.0.0.1。将 `deploy/moonchat-http.conf` 安装到 `/etc/nginx/conf.d/`，将 `deploy/moonchat-location.conf` 安装到 `/etc/nginx/snippets/`。备份原站点，只在 `kq.vectie.cc` 的 TLS server 内包含一次 `include /etc/nginx/snippets/moonchat-location.conf;`。通过 `nginx -t` 后平滑重载。保留 MoonFish 的 Basic Auth。仅对 MoonChat 的 `pair`、`reply`、`messages`、`watch` 四条路径使用独立的配对或设备认证。日志省略凭据、查询串和正文。
5. 核验并登记公网机 SSH 主机指纹。Mac 运行 `moon run scripts/relay.mbtx mirror`。该命令先验证同步，成功后替换原私人监听任务。检查 `launchctl print gui/$(id -u)/com.vectie.moonchat.private` 的退出码、`$ROOT/relay.log` 和服务器 `/var/log/nginx/moonchat-access.log`。手动同步用 `"$ROOT/channel" "$ROOT" sync`。检查同步时不要输出消息正文或凭据。用 `printf '%s' unique-test-id | "$ROOT/channel" "$ROOT" ping` 会向本人频道写一条真实测试消息，同一编号只生成一条。
6. 换机先停中转，撤销服务器的 `device.sha`，在频道目录创建只读给 moonchat 的 `pairing.txt`，使用 `openssl rand -hex 6` 生成一次性配对码，重启中转。通过可信渠道交给机主，首次登录输入，配对后票据销毁。未使用的票据需主动撤回。旧设备留有离线缓存，旧 Mac 私网配置不能用于恢复已撤销的配对。
7. 回退时先同步未取回的追问，运行 `moon run scripts/relay.mbtx remove`，移除站点内该 include 后验证并重载 Nginx，再停用 `moonchat-edge`。保留配对、消息和签名。更新 MoonFish 站点配置时保留上述 include，并复测两边认证。

旧版内网测试可用私网 IPv4 打包，执行 `moon build --target native cmd/relay cmd/channel` 及 `moon run scripts/relay.mbtx install`。只允许内网 18643。此模式使用的 async TLS 服务端 API 仅限内部测试。公网部署由 Nginx 终止 TLS，不启用该模式。

### 另一台手机的隔离验收

常规 `--edge` 仍只服务原机。第二台手机做对照测试时保留原来的 `device.sha`。先在频道根目录下创建独立的 `trial/` 目录，属主为中转服务账号，权限 0700。仅在该目录生成一次性 `pairing.txt`，权限 0600。原设备已配对时才可显式启用 `relay <频道根目录> --edge --trial`。原有 TLS 入口和手机安装包均不需要变化。

- 手机不能指定存储目录。试验配对只消耗自己的票据，读取、订阅和回复按设备凭据选择独立目录。不要复制正式设备的凭据或消息。
- 在本机空的临时频道用 `channel <临时目录> ping` 创建合成消息。经授权运维连接把仅含该频道的同步包交给服务器的 `relay <频道根目录>/trial --sync`。正式发布任务继续只投递到原来的频道。
- 对照手机、服务器时间，记录各轮的应用状态、进程、请求和系统通知。锁屏时先确认通知，再唤醒。用 `am stop-app` 测进程退出时另查包的 stopped 标志。
- 结束验收后停用 `--trial` 并重启中转，确认原机配对摘要未变。无需撤销原机配对。测试票据未使用时应撤回。单独保留的测试目录可以供同一台手机下一轮复测。

## 2026-12-15 验收

- STEPX Neo 从 0.3.0 覆盖升级 0.4.0，签名相同，安装包 SHA-256 与本地产物一致。手机路由为 wlan0，ADB reverse 为空。单次冷启动 108 ms，读取 PSS 80,195 KiB。
- 18:43:26 同一测试编号发两次，18:43:47 公网端返回四条记录，手机显示一条新帖且系统通知可见。18:44:44 重启中转，18:45:16 和 18:46:01 已配对手机照常收信。未认证读写为 401，其他设备抢占配对为 403，MoonFish 原入口仍要求认证。
- 断线补传、重放、跨频道拒绝、追问回传和副本重建通过隔离测试。未在真机测试移动数据、长期熄屏或系统终止后的即时送达。

### 0.5.0 补测 · STEPX Neo / Android 16

已覆盖安装并核对 APK 的 SHA-256。ADB reverse 为空，消息走公网。以下为北京时间单次观测，不代表延迟保证。

| 状态 | 服务器与手机观察 |
| --- | --- |
| 前台 | 19:05:01.625 发布，19:05:03.042 公网落盘，同秒订阅返回 200 并取回消息，手机出现通知。空闲等待 50 秒后返回 204 并续订。 |
| 返回桌面 | 19:05:10 回桌面，19:05:15 订阅断开。19:05:22 公网收到消息，19:06:13 回到应用后补收。 |
| 锁屏 | 19:09:28 进入 Dozing，19:09:33 订阅断开，进程还在。19:09:50 消息已到公网，锁屏时没有新通知。解锁回到应用后 19:11:27 拉取成功。 |
| 进程结束 | 用 `am stop-app --user 0 com.vectie.moonchat` 模拟进程退出，确认 UID 为 NONEXISTENT，包的 stopped=false。19:13:42 公网收到消息，19:14:06 重开前无新通知。冷启动耗时 86 ms，当秒取回消息，19:14:08 已观察到新通知。 |

Nginx 的 499 表示对端提前断开，单看这条记录无法确定具体原因。上述测试没有模拟内存压力，也没有使用系统设置中的「强行停止」。Android 对[主动强行停止](https://developer.android.com/about/versions/15/behavior-changes-all#enhanced-stop-states)另有限制。

### 0.5.0 对照 · Redmi K60 / Android 15

2026-12-15，澎湃 OS 3.0.8.0，使用独立的 trial 收件箱。APK 和 STEPX 同版同哈希，覆盖安装保留了数据。用户调整 USB 调试设置后，覆盖安装后的首次点按成功。两项变化没有隔离，无法把恢复归因于重装。配对后核实通知权限已开启。手机处于 USB 供电状态，收信通过 Wi-Fi 和公网 HTTPS，ADB reverse 为空。未改后台策略。每种状态各发一条合成消息。

| 状态 | 服务器落盘 | 真机结果 |
| --- | --- | --- |
| 前台 | 19:43:57.131 | 同秒取回，19:43:58.759 已观察到新通知。 |
| 桌面 | 19:44:20.971 | 19:44:11 回桌面，19:44:15 订阅断开。19:44:37 进程仍在，通知没有增加。回到应用后取回。 |
| 进程回收 | 19:44:58.411 | 只对 MoonChat 执行 `am kill`，进程消失且 stopped=false。19:45:26 重开前无新通知，冷启动 274 ms，当秒取回。 |
| 锁屏 | 19:45:50.923 | 19:45:40 锁屏，同秒订阅断开。19:45:45 系统日志显示清理该 UID 的 TCP 连接。19:46:19 仍锁屏，无新增通知。19:46:38 解锁回到应用后取回。 |

最终列表有四条不同编号，四条消息通知，另有系统分组。重复读取没有多发通知。系统清理日志晚于中转断开日志，不能单独证明首次断开的原因。该对照没有覆盖长时间深度休眠、移动数据、用户强行停止或厂商推送。

该机启用了小米系统推送框架，未检测到 UnifiedPush 分发器。Google Play 服务处于停用状态。[小米 Android 官方集成路径](https://dev.mi.com/xiaomihyperos/documentation/detail?pId=1544)需要注册应用、集成 SDK 并获得 regId。未在当前无 DEX 版本中接入。

### STEPX 系统通知接入待确认

实机上有运行中的 `com.stepos.pushservice`，未检测到 Google Play 服务。[厂商推送页](https://stepos.com/service?type=push)介绍了系统长连接和 STEPXpushSDK。2026-12-15 从当前网络无法打开其管理和接入文档链接，未取得可验证的 SDK、服务端接口或应用授权。0.5.0 尚未使用厂商推送。

可向[开发者支持](https://stepos.com/docs?id=244)（app@stepx.com，400-019-6666）咨询。以下为未发送草稿。

> 您好，我们在 STEPX Neo 上开发 Android 原生应用 MoonChat（com.vectie.moonchat），使用 NativeActivity，安装包不含 DEX。希望在锁屏或应用进程被回收时由系统展示一条通用通知，用户点击后由应用自行鉴权获取内容。请问个人开发者能否接入？能否提供最新的认证入口、STEPXpushSDK、设备注册与服务端发送文档，以及无需应用内 Java/Kotlin 或 DEX 的接入方式？请说明锁屏、清理最近任务和系统回收时的投递条件。

接入验收需在手机未解锁、未打开应用时看到新的系统通知，再验证点击后按原设备鉴权补收、静音频道无提醒、同一消息不重复提醒。厂商只需收到通用提示，无需转交任何研究正文或配对密钥。
