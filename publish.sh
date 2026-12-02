#!/usr/bin/env bash
# 发布 find-skills-workbuddy 到 GitHub + skills.sh
# 用法：GITHUB_USER=你的用户名 bash publish.sh
set -euo pipefail

: "${GITHUB_USER:?请先设置 GITHUB_USER 环境变量，例如：GITHUB_USER=yourname bash publish.sh}"
REPO_NAME="${REPO_NAME:-skills}"
FULL_REPO="${GITHUB_USER}/${REPO_NAME}"

echo "==> 目标仓库: https://github.com/${FULL_REPO}"
echo "==> 检查 gh CLI..."
if ! command -v gh >/dev/null 2>&1; then
  echo "缺少 gh CLI。Windows 可用: winget install GitHub.cli"
  echo "或 Chocolatey: choco install gh"
  exit 1
fi

gh auth status >/dev/null 2>&1 || { echo "请先运行 gh auth login 登录 GitHub"; exit 1; }

echo "==> 初始化 git 仓库..."
cd "$(dirname "$0")"
git init -b main 2>/dev/null || git init && git checkout -b main 2>/dev/null || true
git add -A
git -c user.name="${GITHUB_USER}" -c user.email="${GITHUB_USER}@users.noreply.github.com" \
  commit -m "feat: find-skills-workbuddy v0.1.0 — WorkBuddy 原生技能发现与安装" || echo "（无新变更）"

echo "==> 创建公开仓库并推送..."
if gh repo view "${FULL_REPO}" >/dev/null 2>&1; then
  echo "仓库已存在，直接推送"
  git remote add origin "https://github.com/${FULL_REPO}.git" 2>/dev/null || \
    git remote set-url origin "https://github.com/${FULL_REPO}.git"
else
  gh repo create "${FULL_REPO}" --public --source=. --remote=origin --push \
    --description "WorkBuddy 原生的技能发现与安装技能 — find-skills-workbuddy"
fi

echo "==> 打标签 v0.1.0..."
git tag -a v0.1.0 -m "v0.1.0 — 首发 WorkBuddy 原生版本" 2>/dev/null || true
git push origin v0.1.0 2>/dev/null || true

echo "==> 验证安装路径..."
npx -y skills@latest add "${FULL_REPO}" --list

echo ""
echo "==> 完成！安装命令："
echo "npx skills add ${FULL_REPO} --skill find-skills-workbuddy"
echo ""
echo "下一步：让至少一个人运行上面的安装命令（含你自己），"
echo "skills.sh 靠安装遥测自动收录并上榜。"
