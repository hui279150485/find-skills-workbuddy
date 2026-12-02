# Changelog

## 0.1.0 — 2026-12-02

- 基于 Vercel 官方 `find-skills` 改造，首发 WorkBuddy 原生版本
- 核心流程改为优先使用 WorkBuddy 内置 `search_and_install_skills` / `skill_management` / `skill-creator`
- 灵感社区作为第二发现渠道
- 保留官方的质量校验规则（安装量、来源可信度、GitHub stars）
- 开放生态（`npx skills` / skills.sh）降为补充渠道
- frontmatter 加 `agent_created: true`，符合 WorkBuddy 技能规范
- 原版流程归档到 `references/vercel-find-skills.md`
