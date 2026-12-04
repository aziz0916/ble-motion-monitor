# 感測器資料設定

監控網頁會讀取 NocoBase 的 `sensors` 資料表，
依照感測器編號顯示名稱與安裝位置。

## 資料表

在 NocoBase 建立一般資料表：

- 顯示名稱：感測器資料
- Collection name：`sensors`

保留預設 ID 與時間欄位，並加入：

| 顯示名稱 | 欄位名稱 | 類型 |
| --- | --- | --- |
| 感測器編號 | `sensor_id` | Integer |
| 感測器名稱 | `name` | Single line text |
| 安裝位置 | `location` | Single line text |

每個感測器的 `sensor_id` 應與實體裝置上傳的編號相同，
且不同感測器不可使用相同編號。

## 監控網頁權限

在監控網頁使用的 NocoBase 唯讀角色中，設定 `sensors`：

- Permission policy：Individual
- View：允許，資料範圍為 All records
- 允許查看 `sensor_id`、`name`、`location`

監控服務使用的 API 金鑰必須具有此角色權限。

## 目前範圍

- 網頁顯示最近事件及感測器目前的名稱、位置。
- 按鈕事件可透過 LINE 通知；通知補送另見
  `docs/notification-retry.md`。
- LIS3DH 活動偵測尚未實作及驗證，待取得模組後進行。
- 目前讀取前 200 筆感測器資料；未登記的感測器會顯示編號。
