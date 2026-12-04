# 按鈕通知與補送

按鈕事件寫入 `sensor_events` 時，資料庫觸發器將通知狀態設為 `pending`。n8n 流程每分鐘最多領取一筆，使用 LINE Messaging API 發送通知。

流程範本：`n8n/workflows/notification-retry.json`
資料庫觸發器：`database/button_notification_pending.sql`

## 重建設定

1. 在 NocoBase 的 `sensor_events` 建立：
   - `notification_status`：文字
   - `notification_started_at`：含時區日期時間
   - `notification_claim_id`：文字
   - `line_retry_key`：文字
   - `notification_first_attempt_at`：含時區日期時間
   - `notification_attempts`：整數
2. 欄位預設值留空；執行觸發器 SQL 後，只有新按鈕事件會自動進入 `pending`。
3. 匯入 n8n 流程，設定 PostgreSQL 與 LINE 憑證，並將 `YOUR_LINE_USER_ID` 換成實際接收者。
4. 避免同時啟用舊的直接通知流程與新補送流程，以免重複通知。

## 狀態與限制

- `pending`：等待發送；`processing`：處理中；`sent`：LINE API 已接受；`needs_review`：需要人工檢查。
- LINE API 接受請求不保證使用者一定收到訊息。
- 5xx 最多嘗試 3 次；其他錯誤、逾時或超過重試期限的事件需要人工檢查。
- LINE 重試識別碼僅在有效期間內降低重複接受的風險；重試時必須保持相同的接收者與訊息內容。
- BLE 可能漏收；此版本為原型，不保證每筆事件或通知送達。