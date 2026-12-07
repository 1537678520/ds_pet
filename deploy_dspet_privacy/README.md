# DS_pet Privacy Policy / DS_pet 隐私政策

Hosted privacy policy for **DS_pet** (`com.dsfish.pet`) — a fully offline Android desktop-pet app.

| Page | URL |
|---|---|
| 中文 | `index.html` |
| English | `en.html` |

## Deploy on GitHub Pages (2 minutes)

1. Sign in to GitHub, click **New repository**.
2. Repository name: `dspet-privacy`. Visibility: **Public**. Tick *Add a README file*. Create.
3. Click **Add file → Upload files**, drag in `index.html`, `en.html` and `README.md`. Commit.
4. Go to **Settings → Pages**. Under *Build and deployment*, set **Source: Deploy from a branch**, **Branch: main**, **Folder: / (root)**. Save.
5. Wait 1–2 minutes, then open:
   - `https://<your-username>.github.io/dspet-privacy/`
   - `https://<your-username>.github.io/dspet-privacy/en.html`
6. Paste the first URL into the store's *Privacy Policy URL* field.

## Alternative: Gitee Pages (faster in mainland China)

Same steps on gitee.com, then **服务 → Gitee Pages → 启动服务**. URL looks like
`https://<your-username>.gitee.io/dspet-privacy/`. Gitee requires manual re-deploy after edits.

## Privacy facts to quote in a store review

- Package: `com.dsfish.pet`, version 2.1
- Declared permissions: `SYSTEM_ALERT_WINDOW`, `FOREGROUND_SERVICE`,
  `FOREGROUND_SERVICE_SPECIAL_USE`, `POST_NOTIFICATIONS` — **all used locally only**
- **No `INTERNET` permission** → cannot transmit data anywhere
- No ad / analytics / push / crash-reporting SDK
- `android:allowBackup="false"`
- Only local storage: SharedPreferences file `dspet`

Contact: 3580994038@qq.com
