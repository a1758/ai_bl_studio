# Agent 协作说明

本文件供**协调 Agent**与**执行 Agent**共用。人类用户只需看 `docs/plans/` 中的计划与 Git 变更。

## 角色

| 角色 | 职责 |
|------|------|
| **协调者** | 读计划、派任务、验收、更新下表状态；不并行派多个**改同一文件**的实现任务 |
| **实现者** | 只做计划里一个 Task；完成后回报 `DONE` / `BLOCKED` / `NEEDS_CONTEXT` |
| **审查者** | 可选：对照计划验收标准做 spec review |

## 当前迭代

**计划文件:** [`docs/plans/2026-05-25-repo-improvement.md`](docs/plans/2026-05-25-repo-improvement.md)

| Task | 状态 | 执行者 | 备注 |
|------|------|--------|------|
| T1 仓库卫生 | done | subagent | .gitignore; 删除根 eas.json |
| T2 文档 | done | subagent | README + mobile README |
| T3 移动端加固 | done | (已有实现) | webUrl、错误重试、Android 返回 |
| T4 根目录脚本 | done | subagent | package.json + README |

## 工作区约定

- **应用根目录:** `ai-bl-studio-mobile/`（Expo 项目）
- **不要**在根目录再放第二套 `app.json` / Expo `package.json`
- **不要**提交 `node_modules/`, `venv/`, `.expo/`
- **不要**未经用户要求执行 `git commit` / `git push`

## 实现者提示词模板

```
你在 /home/zjq/viding_code/ai_bl_studio 执行计划中的 Task <ID>。
只读并遵守: docs/plans/2026-05-25-repo-improvement.md 中该 Task 的 Files 与验收标准。
完成后列出变更文件，并说明如何本地验证。不要 commit。
```
