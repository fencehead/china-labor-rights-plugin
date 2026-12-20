# labor-rights — 劳动维权助手

面向劳动者的 Claude Code plugin：证据留存、离职谈判、行政投诉（社保/公积金/劳动监察）、劳动仲裁、类案检索五个技能，共享一套法律要点与文书模板。

> **内容基准日期：2026-12-20**。法律内容会过时，使用前请以最新法规与当地规定为准。
>
> 本 plugin 的输出为信息整理与文书参考，**不构成法律意见**；重大决策请咨询执业律师。

## 安装

```
/plugin marketplace add <owner>/labor-rights
/plugin install labor-rights@labor-rights
```

（GitHub 仓库建立后把 `<owner>` 替换为实际账号名。）

## 安装到其他工具

本 plugin 的 skill 采用开放的 Agent Skills 标准（`SKILL.md` 目录格式），以下工具可直接使用：

| 工具 | 用户级安装路径 | 项目级路径 | 说明 |
|---|---|---|---|
| Claude Code | `/plugin marketplace add` 安装 | `.claude/skills/` | 完整 plugin 支持 |
| ZCode | `~/.zcode/skills/<名称>/` | `<项目>/.zcode/skills/` | 也识别 `.agents/skills/`；GUI 设置→Skills 可导入 |
| OpenCode | `~/.config/opencode/skills/<名称>/` | `.opencode/skills/` | 自动兼容 `~/.claude/skills/` 与 `.agents/skills/` |
| Codex | `~/.codex/skills/<名称>/`（**跳过软链接，需拷贝**） | `.agents/skills/` | 也读 `/etc/codex/skills` |
| DeepSeek Harness (DSH) | `~/.dsh/skills/<名称>/` | `.dsh/skills/` 或 `.agents/skills/` | 支持消息中 `/skill名` 显式调用 |
| WorkBuddy（腾讯） | `~/.workbuddy/skills/<名称>/`，重启生效 | — | 或客户端「+ 添加技能 → 上传技能」导入；支持消息中调用 |

**通用捷径**：`~/.agents/skills/` 被 ZCode、OpenCode、Codex、DSH 共同识别——装一处，四工具全通。

或运行一键脚本（拷贝方式，兼容所有工具）：

```bash
bash install.sh ~/.agents/skills   # 目标目录按所用工具传入（见上表）
```

## 五个技能

| 技能 | 适用场景 |
|---|---|
| evidence-retention | 在职留证、证据整理、时间线与证据清单 |
| resignation-negotiation | 离职/补偿协商谈判、协议审查 |
| administrative-complaint | 社保/公积金投诉、劳动监察投诉 |
| labor-arbitration | 仲裁时效计算、仲裁申请书、开庭准备 |
| case-research | 类案检索（裁判文书、判例） |

## 使用方式

安装后直接用中文描述你的处境即可（如「公司让我主动辞职」），技能会自动触发；也可显式调用（如「用 labor-arbitration 帮我算仲裁时效」）。

## 隐私

技能内置占位符规则：文书与清单中的姓名、身份证号等敏感字段一律用 `[姓名]` 等占位符表示，真实信息仅在你明确要求时写入文件。
