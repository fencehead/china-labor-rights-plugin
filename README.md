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
