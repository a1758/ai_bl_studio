# ai_bl_studio

AI 驱动的男同（BL/耽美）小说与漫画创作平台。

## 产品愿景

专注于 BL 题材的 AI 创作工具：根据文字描述生成完整男男小说、漫画与插图，支持多种题材与风格。完整产品体验见线上 Web：[ai-bl-studio.vercel.app](https://ai-bl-studio.vercel.app)。

## 仓库实际内容

本仓库**仅维护移动端安装包工程**，不包含 Web 前端或 AI 后端源码：

| 在本仓库 | 不在本仓库 |
|----------|------------|
| Expo + React Native WebView 壳 | Web UI 与业务逻辑 |
| Android / iOS 打包与原生能力 | Python / LangChain 后端 |
| 加载远程 Web 的 URL 配置 | 图像生成模型部署 |

壳应用通过 WebView 打开 [ai-bl-studio.vercel.app](https://ai-bl-studio.vercel.app)，所有创作功能在 Vercel 部署的 Web 端运行。

## 仓库结构

```
ai_bl_studio/
├── README.md                 # 本文件
├── setup-mobile.sh           # 一键初始化移动端项目
└── ai-bl-studio-mobile/      # ★ 实际开发与构建目录
    ├── App.js                # WebView 壳
    ├── app.json              # Expo 配置
    ├── eas.json              # EAS 构建 profile
    └── ...
```

## 快速开始

```bash
cd ai-bl-studio-mobile
pnpm install
pnpm start
```

也可在仓库根目录执行 `pnpm mobile`。

安装、开发、EAS 构建详见 [`ai-bl-studio-mobile/README.md`](ai-bl-studio-mobile/README.md)。

## 免责声明

本项目仅供技术学习与个人创作使用，请遵守相关法律法规与平台内容规范。
