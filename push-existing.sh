#!/usr/bin/env bash
# 把本地技能文件推送到已存在的 GitHub 仓库 hui279150485/find-skills-workbuddy
# 用法：在 Git Bash 中运行  bash push-existing.sh
# 推送时会弹 GitHub 凭据：用户名填 hui279150485，密码填 Personal Access Token（不是账号密码）
set -e

REPO_URL="https://github.com/hui279150485/find-skills-workbuddy.git"
SRC="$(cd "$(dirname "$0")" && pwd)"
TMP="/tmp/wb-find-skills-push-$$"

echo "==> 克隆仓库到临时目录 $TMP"
git clone "$REPO_URL" "$TMP"

echo "==> 复制文件"
cp "$SRC/README.md" "$TMP/README.md"
cp "$SRC/CHANGELOG.md" "$TMP/CHANGELOG.md"
[ -f "$SRC/LICENSE" ] && cp "$SRC/LICENSE" "$TMP/LICENSE"
mkdir -p "$TMP/skills/find-skills-workbuddy/references"
cp "$SRC/skills/find-skills-workbuddy/SKILL.md" "$TMP/skills/find-skills-workbuddy/SKILL.md"
cp "$SRC/skills/find-skills-workbuddy/references/vercel-find-skills.md" "$TMP/skills/find-skills-workbuddy/references/vercel-find-skills.md"

cd "$TMP"
git config user.name "hui279150485"
git config user.email "hui279150485@users.noreply.github.com"
git add -A

if git diff --cached --quiet; then
  echo "==> 没有需要提交的变更"
else
  git commit -m "feat: publish find-skills-workbuddy v0.1.0"
  echo "==> 推送到 main（首次推送需输入 GitHub 凭据）"
  git push origin main
fi

echo "==> 完成，清理临时目录"
rm -rf "$TMP"
echo "仓库地址：https://github.com/hui279150485/find-skills-workbuddy"
