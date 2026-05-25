# AI BL Studio 仓库改进实施计划

> **For agentic workers:** 使用 subagent-driven-development 按任务顺序执行；每任务完成后由协调者验收再进入下一任务。

**Goal:** 让仓库结构、文档与移动端壳与真实架构一致，并提升移动端可维护性与开发体验。

**Architecture:** 本仓库 = 产品文档 + 移动端 Expo WebView 壳；业务在 `https://ai-bl-studio.vercel.app`。改进不引入后端，只整理仓库与加固壳应用。

**Tech Stack:** Expo 54, React Native 0.81, react-native-webview, EAS Build, pnpm

---

## 任务总览

| ID | 任务 | 负责 Agent 类型 | 状态 |
|----|------|-----------------|------|
| T1 | 仓库卫生：`.gitignore`、删除根目录重复配置 | generalPurpose | pending |
| T2 | 文档：根 README + `ai-bl-studio-mobile/README.md` | generalPurpose | pending |
| T3 | 移动端：可配置 URL + WebView 错误/加载态 | generalPurpose | pending |
| T4 | 根目录开发脚本：从仓库根一键 `pnpm start` | generalPurpose | pending |

---

### Task T1: 仓库卫生

**Files:**
- Create: `.gitignore`
- Delete: 根目录 `package.json`, `app.json`（与 `ai-bl-studio-mobile/` 重复且更旧）
- Keep: 根目录 `eas.json` 仅当 mobile 已有完整副本时删除根目录 `eas.json`；以 `ai-bl-studio-mobile/eas.json` 为准
- Modify: `setup-mobile.sh` — 注释说明「配置生成在子目录」，勿再在根目录写 package.json/app.json

**验收标准:**
- [ ] `.gitignore` 包含 `node_modules/`, `venv/`, `.expo/`, `dist/`, `*.apk`, `.env*`
- [ ] 根目录无重复的 Expo 配置；唯一应用根为 `ai-bl-studio-mobile/`
- [ ] `expo start` 在 `ai-bl-studio-mobile/` 可运行（不破坏现有 App.js）

---

### Task T2: 文档对齐

**Files:**
- Modify: `README.md` — 增加「仓库实际内容」章节：移动端壳 + 远程 Web；README 愿景与实现分离
- Create: `ai-bl-studio-mobile/README.md` — 安装、开发、EAS 构建命令

**验收标准:**
- [ ] 新开发者能根据 README 知道业务在 Vercel、本仓只维护 App
- [ ] mobile README 含 `pnpm install`, `pnpm start`, `eas build` 示例

---

### Task T3: 移动端加固

**Files:**
- Modify: `ai-bl-studio-mobile/App.js`
- Modify: `ai-bl-studio-mobile/app.json` — 使用 `expo.extra.webUrl` 配置默认 URL

**实现要点:**
- 从 `expo-constants` 读取 `Constants.expoConfig?.extra?.webUrl`，默认 `https://ai-bl-studio.vercel.app`
- WebView: `onError`, `onHttpError` 显示重试 UI（中文提示即可）
- 保留现有深色主题与 loading spinner

**验收标准:**
- [ ] 改 `app.json` 的 extra.webUrl 可切换加载地址（无需改代码）
- [ ] 断网/加载失败有可见错误态与重试

---

### Task T4: 根目录开发体验

**Files:**
- Create: 根目录 `package.json`（仅 workspace 脚本，非重复 Expo 应用）
- 或 Create: `Makefile` / `scripts/dev.sh` 转发到 `ai-bl-studio-mobile`

**实现要点:**
```json
{
  "private": true,
  "scripts": {
    "mobile": "cd ai-bl-studio-mobile && pnpm start",
    "mobile:android": "cd ai-bl-studio-mobile && pnpm android"
  }
}
```

**验收标准:**
- [ ] 在仓库根可 `pnpm mobile` 启动（若用 package.json）

---

## 不在本计划范围

- Python 后端 / LangChain（另仓库或后续计划）
- Web 前端源码迁入
- EAS 账号配置与实际上线构建
