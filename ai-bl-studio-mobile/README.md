# AI BL Studio Mobile

Expo 移动端壳应用。WebView 默认加载 [ai-bl-studio.vercel.app](https://ai-bl-studio.vercel.app)，业务逻辑在远程 Web 端，本目录只维护原生壳与打包。

## 安装

```bash
pnpm install
```

## 开发

```bash
pnpm start          # 启动 Expo Dev Server
pnpm android        # 在 Android 模拟器/设备上打开
```

扫码或按提示在 Expo Go / 开发构建中预览。壳应用会加载线上 Web 地址。

## 配置 Web 地址

默认 URL 为 `https://ai-bl-studio.vercel.app`。本地联调可通过 `.env` 覆盖：

```bash
EXPO_PUBLIC_WEB_APP_URL=https://your-preview.vercel.app
```

参考 `.env.example`。

## EAS 构建

需已安装 [EAS CLI](https://docs.expo.dev/build/setup/) 并登录 Expo 账号。

```bash
# 预览 APK（内部分发）
eas build -p android --profile preview

# 生产 AAB（应用商店）
eas build -p android --profile production
```

也可使用 `package.json` 脚本：

```bash
pnpm build:apk          # 等同 preview profile
pnpm build:production   # 等同 production profile
```

## 壳应用能力

- WebView 加载远程 Web 应用
- 加载失败时显示重试界面
- Android 硬件返回键支持 WebView 历史后退
- 深色主题 UI
