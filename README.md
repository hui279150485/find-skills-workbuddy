# find-skills-workbuddy

一个面向 [WorkBuddy](https://www.workbuddy.cn/) 的「技能发现与安装」技能。当用户问「怎么做某事」「有没有做某事的技能」，或想扩展某项能力时，它引导 Agent 按「WorkBuddy 技能库 → 灵感社区 → 开放 Agent Skills 生态」的顺序发现、验证并安装合适的技能。

基于 [Vercel 官方 find-skills](https://github.com/vercel-labs/skills/tree/main/skills/find-skills) 改造，针对 WorkBuddy 环境做了原生适配。

## 安装

```bash
npx skills add hui279150485/find-skills-workbuddy --skill find-skills-workbuddy
```

安装到 WorkBuddy 需注意：Skills CLI 默认把技能安装到 Claude Code 的 `~/.claude/skills/`，不会进入 WorkBuddy 目录。要让 WorkBuddy 用上，请将 `skills/find-skills-workbuddy/SKILL.md` 放到 `~/.workbuddy/skills/find-skills-workbuddy/SKILL.md`，重启会话后生效。

## 它能做什么

- 识别用户的「找技能/扩展能力」意图并触发
- 优先用 WorkBuddy 内置 `search_and_install_skills` 搜索安装技能库技能
- 其次检索灵感社区作品里的可安装技能资产
- 找不到时回退到 skills.sh 开放生态（`npx skills find`）
- 按安装量、来源可信度、GitHub stars 三项标准校验技能质量后再推荐
- 呈现候选时带上 `display_name`，用户确认后代为安装

## 仓库结构

```
.
├── README.md
├── LICENSE
├── CHANGELOG.md
└── skills/
    └── find-skills-workbuddy/
        ├── SKILL.md
        └── references/
            └── vercel-find-skills.md   # Vercel 原版完整流程（备查）
```

## 与官方 find-skills 的区别

| 维度 | 官方 find-skills | 本技能 |
| --- | --- | --- |
| 目标环境 | Claude Code / 通用 Agent | WorkBuddy 原生 |
| 首选渠道 | `npx skills` CLI | WorkBuddy 内置技能库工具 |
| 质量校验 | 安装量/来源/stars | 保留，并补充 WorkBuddy 渠道判断 |
| 中文支持 | 英文为主 | 中文界面与说明 |

## License

MIT
