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
import Constants from "expo-constants";
import { WebView } from "react-native-webview";
import { isAllowedUrl, ORIGIN_WHITELIST } from "./config";

const DEFAULT_WEB_APP_URL = "https://ai-bl-studio.vercel.app";
const WEB_APP_URL =
  Constants.expoConfig?.extra?.webUrl?.trim() || DEFAULT_WEB_APP_URL;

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
          onHttpError={() => setHasError(true)}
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
