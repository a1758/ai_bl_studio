#!/bin/bash

# AI BL Studio Mobile 项目设置脚本
# 运行方式: bash setup-mobile.sh
#
# 生成的 Expo 应用仅位于 ai-bl-studio-mobile/，勿在仓库根目录创建 package.json 或 app.json。

echo "🚀 开始设置 AI BL Studio Mobile 项目..."

# 1. 创建移动端目录
echo "📁 创建移动端目录..."
mkdir -p ai-bl-studio-mobile/assets

# 2. 创建 package.json
echo "📝 创建 package.json..."
cat > ai-bl-studio-mobile/package.json << 'EOF'
{
  "name": "ai-bl-studio-mobile",
  "version": "1.0.0",
  "main": "node_modules/expo/AppEntry.js",
  "private": true,
  "packages": ["."],
  "scripts": {
    "start": "expo start",
    "android": "expo start --android",
    "ios": "expo start --ios",
    "build:apk": "eas build -p android --profile preview",
    "build:production": "eas build -p android --profile production",
    "prebuild": "expo prebuild"
  },
  "dependencies": {
    "expo": "~54.0.0",
    "expo-splash-screen": "~0.27.5",
    "react": "19.2.4",
    "react-dom": "19.2.4",
    "react-native": "0.79.2",
    "react-native-webview": "13.12.5"
  },
  "devDependencies": {
    "@babel/core": "^7.24.0"
  }
}
EOF

# 3. 创建 app.json
echo "📝 创建 app.json..."
cat > ai-bl-studio-mobile/app.json << 'EOF'
{
  "expo": {
    "name": "AI BL Studio",
    "slug": "ai-bl-studio-mobile",
    "version": "1.0.0",
    "orientation": "portrait",
    "icon": "./assets/icon.png",
    "userInterfaceStyle": "dark",
    "backgroundColor": "#060308",
    "primaryColor": "#060308",
    "splash": {
      "image": "./assets/splash.png",
      "resizeMode": "cover",
      "backgroundColor": "#060308"
    },
    "ios": {
      "supportsTablet": true,
      "bundleIdentifier": "com.aiblstudio.app"
    },
    "android": {
      "adaptiveIcon": {
        "foregroundImage": "./assets/icon.png",
        "backgroundColor": "#060308"
      },
      "package": "com.aiblstudio.app",
      "versionCode": 1
    },
    "plugins": [
      ["expo-splash-screen", {
        "image": "./assets/splash.png",
        "resizeMode": "cover",
        "backgroundColor": "#060308"
      }]
    ]
  }
}
EOF

# 4. 创建 eas.json
echo "📝 创建 eas.json..."
cat > ai-bl-studio-mobile/eas.json << 'EOF'
{
  "cli": {
    "version": ">= 10.0.0",
    "appVersionSource": "remote"
  },
  "build": {
    "development": {
      "developmentClient": true,
      "distribution": "internal"
    },
    "preview": {
      "distribution": "internal",
      "android": {
        "buildType": "apk"
      }
    },
    "production": {
      "android": {
        "buildType": "app-bundle"
      }
    }
  },
  "submit": {
    "production": {}
  }
}
EOF

# 5. 创建 pnpm-workspace.yaml
echo "📝 创建 pnpm-workspace.yaml..."
cat > ai-bl-studio-mobile/pnpm-workspace.yaml << 'EOF'
packages:
  - "."
EOF

# 6. 创建 config.js
echo "📝 创建 config.js..."
cat > ai-bl-studio-mobile/config.js << 'EOF'
const DEFAULT_WEB_APP_URL = "https://ai-bl-studio.vercel.app";

function parseOrigin(url) {
  try {
    return new URL(url).origin;
  } catch {
    return null;
  }
}

const configuredUrl =
  process.env.EXPO_PUBLIC_WEB_APP_URL?.trim() || DEFAULT_WEB_APP_URL;

const configuredOrigin = parseOrigin(configuredUrl);

export const WEB_APP_URL = configuredOrigin
  ? configuredUrl
  : DEFAULT_WEB_APP_URL;

export const ALLOWED_ORIGINS = [
  parseOrigin(WEB_APP_URL),
  "https://ai-bl-studio.vercel.app",
].filter(Boolean);

export const ORIGIN_WHITELIST = ALLOWED_ORIGINS.map((origin) => `${origin}/*`);

export function isAllowedUrl(url) {
  try {
    return ALLOWED_ORIGINS.includes(new URL(url).origin);
  } catch {
    return false;
  }
}
EOF

# 7. 创建 App.js
echo "📝 创建 App.js..."
cat > ai-bl-studio-mobile/App.js << 'EOF'
import React, { useCallback, useEffect, useRef, useState } from "react";
import {
  BackHandler,
  Platform,
  Pressable,
  Text,
  View,
  StyleSheet,
  StatusBar,
} from "react-native";
import { WebView } from "react-native-webview";
import { isAllowedUrl, ORIGIN_WHITELIST, WEB_APP_URL } from "./config";

export default function App() {
  const webViewRef = useRef(null);
  const [canGoBack, setCanGoBack] = useState(false);
  const [hasError, setHasError] = useState(false);
  const [webViewKey, setWebViewKey] = useState(0);

  const handleRetry = useCallback(() => {
    setHasError(false);
    setWebViewKey((key) => key + 1);
  }, []);

  useEffect(() => {
    if (Platform.OS !== "android") {
      return undefined;
    }

    const onBackPress = () => {
      if (canGoBack && webViewRef.current) {
        webViewRef.current.goBack();
        return true;
      }
      return false;
    };

    const subscription = BackHandler.addEventListener(
      "hardwareBackPress",
      onBackPress
    );
    return () => subscription.remove();
  }, [canGoBack]);

  return (
    <View style={styles.container}>
      <StatusBar barStyle="light-content" backgroundColor="#060308" />
      {hasError ? (
        <View style={styles.errorContainer}>
          <Text style={styles.errorTitle}>页面加载失败</Text>
          <Text style={styles.errorMessage}>
            请检查网络连接后重试
          </Text>
          <Pressable style={styles.retryButton} onPress={handleRetry}>
            <Text style={styles.retryButtonText}>重新加载</Text>
          </Pressable>
        </View>
      ) : (
        <WebView
          key={webViewKey}
          ref={webViewRef}
          source={{ uri: WEB_APP_URL }}
          style={styles.webview}
          javaScriptEnabled
          domStorageEnabled
          allowsInlineMediaPlayback
          startInLoadingState
          onNavigationStateChange={(navState) =>
            setCanGoBack(navState.canGoBack)
          }
          onError={() => setHasError(true)}
          originWhitelist={ORIGIN_WHITELIST}
          onShouldStartLoadWithRequest={(request) =>
            isAllowedUrl(request.url)
          }
          renderLoading={() => (
            <View style={styles.loading}>
              <View style={styles.spinner} />
            </View>
          )}
        />
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: "#060308",
  },
  webview: {
    flex: 1,
  },
  loading: {
    position: "absolute",
    top: 0,
    left: 0,
    right: 0,
    bottom: 0,
    backgroundColor: "#060308",
    justifyContent: "center",
    alignItems: "center",
  },
  spinner: {
    width: 40,
    height: 40,
    borderRadius: 20,
    borderWidth: 2,
    borderColor: "rgba(236,72,153,0.3)",
    borderTopColor: "#ec4899",
  },
  errorContainer: {
    flex: 1,
    backgroundColor: "#060308",
    justifyContent: "center",
    alignItems: "center",
    paddingHorizontal: 32,
  },
  errorTitle: {
    color: "#f9fafb",
    fontSize: 20,
    fontWeight: "600",
    marginBottom: 8,
  },
  errorMessage: {
    color: "#9ca3af",
    fontSize: 14,
    textAlign: "center",
    marginBottom: 24,
  },
  retryButton: {
    backgroundColor: "#ec4899",
    paddingHorizontal: 24,
    paddingVertical: 12,
    borderRadius: 8,
  },
  retryButtonText: {
    color: "#ffffff",
    fontSize: 16,
    fontWeight: "600",
  },
});
EOF

# 8. 创建 README.md
echo "📝 创建 README.md..."
cat > ai-bl-studio-mobile/README.md << 'EOF'
# AI BL Studio Mobile

AI驱动的BL漫画与轻小说创作平台的移动端应用

## 功能

- 📱 原生 Android 应用
- 🌐 通过 WebView 加载网页版本
- 🎨 深色主题设计

## 构建 APK

```bash
# 安装依赖
pnpm install

# 配置 EAS（首次）
eas build:configure

# 构建预览版 APK
eas build -p android --profile preview
```

## 安装

构建完成后，从 EAS 下载 APK 文件并安装到手机上。
EOF

echo ""
echo "✅ 项目设置完成！"
echo ""
echo "下一步操作："
echo "1. cd ai-bl-studio-mobile"
echo "2. pnpm install"
echo "3. eas build:configure"
echo "4. eas build -p android --profile preview"
echo ""
