# labor-rights — 劳动维权助手

面向劳动者的 AI 助手技能包：证据留存、离职谈判、行政投诉（社保/公积金/劳动监察）、劳动仲裁、类案检索五个技能，共享一套法律要点、证据清单、文书模板与地区差异核对指南。

适合正在经历或预防劳动纠纷的劳动者：在职留证期、离职谈判期、投诉期、仲裁期任意阶段切入，技能会判断你所处位置并引导下一步。

> ⚠️ **重要提示**
> - **内容基准日期：2026-12-20**。法律内容会过时，使用前请以最新法规与当地规定为准。
> - 本技能包的输出为**信息整理与文书参考，不构成法律意见**；重大决策请咨询执业律师。
> - 法律内容的地区差异较大（工资结清、假期、社保基数、生育津贴等均为属地规则），技能会先询问你所在城市并按 [地区差异核对指南](references/regional-differences.md) 核对，核对不到的内容会明确标注「需核实」。

## 五个技能

| 技能 | 适用场景 |
|---|---|
| evidence-retention | 在职留证、证据固定与备份、时间线与证据清单整理；含三期女职工（孕/产/哺乳期）留证要点 |
| resignation-negotiation | 离职/补偿协商谈判、协议逐条审查、协商函件起草；含三期被劝退应对 |
| administrative-complaint | 社保补缴决策与投诉、公积金投诉、劳动监察投诉 |
| labor-arbitration | 仲裁时效计算、仲裁请求分组、金额计算（N/N+1/2N）、仲裁申请书与开庭准备；含三期违法解除主张 |
| case-research | 类案检索：渠道清单、关键词策略、有利/不利判例区分、Playwright+CDP 辅助检索 |

每个技能内置三道前置检查：

1. **紧急情形分诊**——仲裁时效临近、证据可能灭失、被要求签署不利文件时，先置顶提示再进入流程
2. **阶段分诊**——判断你当前所处阶段，指引到合适的技能
3. **属地信息采集**——先确认你的城市，地方口径核对后才输出具体数值

## 安装（Claude Code）

```
/plugin marketplace add fencehead/china-labor-rights-plugin
/plugin install labor-rights@china-labor-rights-plugin
```

## 安装到其他工具

技能采用开放的 [Agent Skills 标准](https://agentskills.io)（`SKILL.md` 目录格式），以下工具可直接使用：

| 工具 | 用户级安装路径 | 项目级路径 | 说明 |
|---|---|---|---|
| ZCode | `~/.zcode/skills/<名称>/` | `<项目>/.zcode/skills/` | 也识别 `.agents/skills/`；GUI 设置→Skills 可导入 |
| OpenCode | `~/.config/opencode/skills/<名称>/` | `.opencode/skills/` | 自动兼容 `~/.claude/skills/` 与 `.agents/skills/` |
| Codex | `~/.codex/skills/<名称>/`（**跳过软链接，需拷贝**） | `.agents/skills/` | 也读 `/etc/codex/skills` |
| DeepSeek Harness (DSH) | `~/.dsh/skills/<名称>/` | `.dsh/skills/` 或 `.agents/skills/` | 支持消息中 `/skill名` 显式调用 |
| WorkBuddy（腾讯） | `~/.workbuddy/skills/<名称>/`，重启生效 | — | 或客户端「+ 添加技能 → 上传技能」导入 |

**通用捷径**：`~/.agents/skills/` 被 ZCode、OpenCode、Codex、DSH 共同识别——装一处，四工具全通。

一键脚本（拷贝方式，兼容所有工具）：

```bash
git clone https://github.com/fencehead/china-labor-rights-plugin.git
bash china-labor-rights-plugin/install.sh ~/.agents/skills   # 目标目录按所用工具传入（见上表）
```

## 使用方式

安装后直接用中文描述你的处境即可，技能会自动触发：

- 「公司让我主动辞职，我该签吗？」
- 「他们三个月没交社保，怎么投诉？」
- 「帮我算算仲裁时效还有多久，N 是多少」
- 「有没有人告赢过试用期辞退？」

也可显式调用：`用 labor-arbitration 帮我起草仲裁申请书`。

## 效果预览

**离职谈判**——先问清解除事由，再定 N/N+1/2N 口径：

![离职谈判](resources/离职谈判.png)

**准备仲裁材料**——按劳动合同履行地先定属地口径：

![准备材料](resources/准备材料.png)

**撰写仲裁申请书**——属地、争议情况、诉求分组、时效逐项收集：

![撰写文书](resources/撰写文书.png)

## 隐私

技能内置占位符规则：文书与清单中的姓名、身份证号、电话等敏感字段一律用 `[姓名]` 等占位符表示；真实信息仅在你明确要求写入文件时落盘，且首次会提醒存放风险。你的案件资料只保存在你自己的项目目录中，本技能包不收集、不上传任何个人信息。

## 目录结构

```
├── .claude-plugin/plugin.json   # Claude Code plugin 清单
├── install.sh                   # 其他工具一键安装脚本
├── skills/                      # 五个技能（evidence-retention 等）
└── references/                  # 共享知识库（技能按需读取）
    ├── legal-basics.md          # 法律要点速查（时效/补偿金/试用期/年假/三期/程序）
    ├── evidence-checklist.md    # 分场景证据收集清单
    ├── document-templates.md    # 七类文书模板（时间线/证据清单/仲裁申请书/函件等）
    ├── case-search-guide.md     # 类案检索渠道与方法
    └── regional-differences.md  # 地区差异核对指南（11 类属地差异 + 核对渠道）
```

## 维护

法律内容以基准日期为快照，随法规修订手动更新并升级版本号（语义化版本）。发现内容过时或有误，欢迎提 issue。

## License

[GPL-3.0](LICENSE)
