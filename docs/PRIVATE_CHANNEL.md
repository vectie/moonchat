# MoonChat 私人频道与 Android

从 0.4.0 起，STEPX Neo 使用 `https://kq.vectie.cc/moonchat/v1/messages`。这是受保护的 API，普通浏览器打开会收到 401。手机直接请求公网，无需接线、同一局域网或端口转发。覆盖安装保留配对和缓存。

## 收信和追问

- 在「小镇」看已分享的讨论，在「研究室」看假设及放弃条件，在「主板观察」看有变化的模拟记录。点进原帖看证据或追问，编辑完成后点发送。未确认的发送保留草稿和同一请求标识。
- 切换频道可以开关提醒。首次同步不通知历史消息。打开应用立即检查，前台每 45 秒检查，进程仍存活且系统允许时后台约 15 分钟检查。被系统终止后需重新打开。离线可读缓存。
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

4. 安装 `deploy/moonchat-edge.service` 到 `/etc/systemd/system/`，执行 `systemctl daemon-reload` 和 `systemctl enable --now moonchat-edge`。确认 18644 只监听 127.0.0.1。将 `deploy/moonchat-http.conf` 安装到 `/etc/nginx/conf.d/`，将 `deploy/moonchat-location.conf` 安装到 `/etc/nginx/snippets/`。备份原站点，只在 `kq.vectie.cc` 的 TLS server 内包含一次 `include /etc/nginx/snippets/moonchat-location.conf;`。通过 `nginx -t` 后平滑重载。保留 MoonFish 的 Basic Auth。只在 MoonChat 的三个路径使用设备认证。日志省略凭据、查询串和正文。
5. 核验并登记公网机 SSH 主机指纹。Mac 运行 `moon run scripts/relay.mbtx mirror`。该命令先验证同步，成功后替换原私人监听任务。检查 `launchctl print gui/$(id -u)/com.vectie.moonchat.private` 的退出码、`$ROOT/relay.log` 和服务器 `/var/log/nginx/moonchat-access.log`。手动同步用 `"$ROOT/channel" "$ROOT" sync`。检查同步时不要输出消息正文或凭据。用 `printf '%s' unique-test-id | "$ROOT/channel" "$ROOT" ping` 会向本人频道写一条真实测试消息，同一编号只生成一条。
6. 换机先停中转，撤销服务器的 `device.sha`，在频道目录创建只读给 moonchat 的 `pairing.txt`，使用 `openssl rand -hex 6` 生成一次性配对码，重启中转。通过可信渠道交给机主，首次登录输入，配对后票据销毁。未使用的票据需主动撤回。旧设备留有离线缓存，旧 Mac 私网配置不能用于恢复已撤销的配对。
7. 回退时先同步未取回的追问，运行 `moon run scripts/relay.mbtx remove`，移除站点内该 include 后验证并重载 Nginx，再停用 `moonchat-edge`。保留配对、消息和签名。更新 MoonFish 站点配置时保留上述 include，并复测两边认证。

旧版内网测试可用私网 IPv4 打包，执行 `moon build --target native cmd/relay cmd/channel` 及 `moon run scripts/relay.mbtx install`。只允许内网 18643。此模式使用的 async TLS 服务端 API 仅限内部测试。公网部署由 Nginx 终止 TLS，不启用该模式。

## 2026-12-15 验收

- STEPX Neo 从 0.3.0 覆盖升级 0.4.0，签名相同，安装包 SHA-256 与本地产物一致。手机路由为 wlan0，ADB reverse 为空。单次冷启动 108 ms，读取 PSS 80,195 KiB。
- 18:43:26 同一测试编号发两次，18:43:47 公网端返回四条记录，手机显示一条新帖且系统通知可见。18:44:44 重启中转，18:45:16 和 18:46:01 已配对手机照常收信。未认证读写为 401，其他设备抢占配对为 403，MoonFish 原入口仍要求认证。
- 断线补传、重放、跨频道拒绝、追问回传和副本重建通过隔离测试。未在真机测试移动数据、长期熄屏或系统终止后的即时送达。
