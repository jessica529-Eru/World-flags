# 世界國旗閃卡 World Flags Flashcards

中英雙語的世界國旗閃卡與測驗網頁,附愛爾蘭腔英文發音,以及 Anki 式間隔複習(Spaced Repetition)。

## 功能

- **瀏覽 Browse**:翻卡看國家中英文名稱與首都,可依地區篩選、隨機排序、標記已學習
- **測驗複習 Quiz Review**(Anki 式):題目來自間隔複習的到期佇列,四選一作答,可切換「問英文」/「問中文」——答對/答錯直接驅動 SM-2 排程,答錯的卡片會在同一次複習中很快重新出現(反覆訓練),答對則依熟悉程度拉長下次複習間隔
- **語音朗讀**:可開關的英文發音,優先使用瀏覽器裡的愛爾蘭腔(en-IE)語音

## 資料存在哪裡

複習進度(答對/答錯次數、下次複習時間等)預設只存在瀏覽器的 `localStorage`,馬上就能用,但只留在同一台裝置/同一個瀏覽器。

想要「跨裝置同步」,需要接一個外部資料庫。這個網頁內建了 [Supabase](https://supabase.com)(免費 Postgres,有現成 REST API)的串接,設定步驟如下:

### 1. 建立 Supabase 專案

1. 到 [supabase.com](https://supabase.com) 用 GitHub 帳號免費註冊
2. 建立一個新專案(New project),記下你設定的資料庫密碼(之後用不到,但要保存好)
3. 專案建立完成後,左側選單點 **SQL Editor** → **New query**
4. 把這個 repo 裡的 `supabase-schema.sql` 整份貼上、執行一次,會建立 `flashcard_progress` 這張表

### 2. 取得連線資訊

左側選單 **Project Settings → API**,你會看到:

- **Project URL**(例如 `https://xxxxx.supabase.co`)
- **anon public** key(一長串字串,這是設計上可以放在前端程式碼裡的公開金鑰,不是密碼)

### 3. 在網頁裡連線

打開閃卡網頁,點「☁️ 同步設定 Sync settings」,填入:

- Supabase Project URL
- Supabase anon public key
- **同步碼 Sync code**:自己取一組代碼(例如 `eru-2026`),之後每台裝置都輸入同一組代碼,就會讀寫同一份進度

按「儲存並連線」即可。之後每次在「測驗複習」模式作答,進度都會同步寫入 Supabase;换到另一台裝置,輸入同一組 Supabase 資訊 + 同步碼,就能接續同一份複習進度。

> **注意**:這個網頁沒有真正的登入系統,同步碼只是一組你自己記住的代號 —— 只要知道你的 Supabase 專案網址、anon key 跟同步碼,理論上就能讀寫那份資料。對個人學習進度這種非敏感資料來說是可接受的取捨,但同步碼不要拿你其他地方在用的密碼來設。

沒有填 Supabase 資訊時,網頁完全正常運作,只是進度只存在本機瀏覽器。

## 部署到 GitHub Pages

這個 repo 只有一個純靜態的 `index.html` 在根目錄,不需要建置或 GitHub Actions,直接用 GitHub 內建的 Pages 功能即可:

1. 到這個 repo 的 **Settings → Pages**
2. **Build and deployment → Source** 選 **Deploy from a branch**
3. **Branch** 選 `main`,資料夾選 **/ (root)**,按 **Save**
4. 等 1-2 分鐘,重新整理該頁面就會看到網址(格式類似 `https://<你的 GitHub 帳號>.github.io/world-flags/`)

之後只要 push 新的 commit 到 `main`,GitHub Pages 會自動重新部署,不需要額外設定。

## 本機開發

純靜態單一 HTML 檔案(`index.html`),不需要建置工具,直接用瀏覽器打開,或用任何靜態伺服器(例如 `npx serve .`)都能跑。
