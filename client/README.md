# 大管家客户端包

客户端包是客户能看到、能打开的产品入口，不承载后台服务和密钥。

V0.1 交付 Web/PWA 客户端和本机启动器。客户安装服务端后，可通过
`open-client.sh` 打开本机页面；没有启动服务时，也可以用文件模式预览。

## 包内包含

- `web/`: Web/PWA 页面，可由服务端包里的 `web-demo` 服务托管。
- `launchers/`: macOS、Linux、Windows 的打开方式说明。
- `install-client.sh`: 把客户端安装进部署目录，并生成 `open-client.sh`。
- `client-manifest.json`: 客户端能力、目标平台和服务端依赖说明。

## 安装

安装到服务部署目录，供服务端托管：

```bash
./install-client.sh ./deployment
./deployment/open-client.sh
```

本地文件预览：

```bash
./deployment/open-client.sh --file
```

安装到当前电脑，生成本机启动器：

```bash
./install-local-client.sh
~/.daguanjia-client/bin/daguanjia-client
```

macOS 会额外生成 `~/Applications/大管家客户端.command`，Linux 会生成桌面
入口文件，Windows Git Bash 会生成 `.bat` 启动器。

## 平台形态

- Web/PWA：V0.1 可用。
- macOS 客户端：V0.1 可用，运行 `scripts/build-macos-client.sh` 生成 DMG。
- Android APK：V0.1 debug APK 已生成；运行 `scripts/build-android-client.sh` 可重新构建。正式商用分发需要 release 签名。
- Windows/Linux 桌面客户端：V0.2 计划。
- iOS：客户有 Apple 开发者账号后走 TestFlight 或企业签。

The client package does not contain service secrets or server runtime state.
