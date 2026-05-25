import Constants from "expo-constants";

const DEFAULT_WEB_APP_URL = "https://ai-bl-studio.vercel.app";

function parseOrigin(url) {
  try {
    return new URL(url).origin;
  } catch {
    return null;
  }
}

const configuredUrl =
  Constants.expoConfig?.extra?.webUrl?.trim() ||
  process.env.EXPO_PUBLIC_WEB_APP_URL?.trim() ||
  DEFAULT_WEB_APP_URL;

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
