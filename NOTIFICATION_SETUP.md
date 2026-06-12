# 🔔 手機推播通知系統設定

## 概述
此項目已配置自動手機推播通知系統，當工作完成時會發送推播到您的手機。

## 配置文件
- **`.claude/settings.json`** - 推播通知設定
- **`.git/hooks/post-push`** - Git push 完成時自動觸發通知
- **`notify-work-done.sh`** - 手動觸發通知的腳本

## 使用方式

### 1️⃣ 自動通知（推薦）
當您在桌面版 Claude Code 中完成工作並執行 `git push` 時，系統會自動發送手機推播通知。

### 2️⃣ 手動觸發通知
如果需要手動發送完成通知，運行：
```bash
bash notify-work-done.sh
```

### 3️⃣ 檢查通知配置
驗證 Git hook 已設定：
```bash
cat .git/hooks/post-push
ls -l .git/hooks/post-push
```

## 推播內容
通知會包含：
- ✅ 完成狀態
- 🔀 當前分支名稱
- 📝 最後一次提交信息
- ⏰ 完成時間戳

## 常見問題

### Q: 為什麼收不到推播？
A: 確保：
1. 已在 Claude Code 啟用遠端控制（Remote Control）
2. 手機應用已授予通知權限
3. Git hook 有執行權限

### Q: 如何停用通知？
A: 編輯 `.claude/settings.json` 將 `enabled` 設為 `false`

### Q: 支援哪些事件的通知？
A: 目前支援：
- ✅ Git push 完成
- ✅ Commit 完成
- ✅ 手動觸發

## 配置說明

編輯 `.claude/settings.json` 來自訂：
```json
{
  "notifications": {
    "enabled": true,              // 啟用/停用通知
    "onPushComplete": true,       // push 完成時通知
    "onCommitComplete": true,     // commit 完成時通知
    "pushMessage": "自訂提示信息"   // 自訂推播文本
  }
}
```

---

**現在您可以在桌面版 Claude Code 工作，完成後會自動在手機上收到推播通知！** 📱✨
