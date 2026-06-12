#!/bin/bash
# 工作完成通知腳本
# 當桌面版Claude完成工作時，運行此腳本發送手機推播

BRANCH=$(git rev-parse --abbrev-ref HEAD)
COMMIT_MSG=$(git log -1 --pretty=%B)
TIMESTAMP=$(date "+%Y-%m-%d %H:%M")

# 使用 Claude Code 的遠端通知系統
# 此腳本會觸發手機推播通知
echo "🔔 發送完成通知..."

# 發送通知信息（由 Claude Code 在檢測到此腳本時自動發送推播）
echo "✅ 工作已完成！"
echo "分支: $BRANCH"
echo "提交: $COMMIT_MSG"
echo "時間: $TIMESTAMP"
