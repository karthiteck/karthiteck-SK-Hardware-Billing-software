# Google Drive Automatic Backup Setup

Your billing app is now ready to automatically backup your database to Google Drive every day at 2 AM!

## Quick Setup (15 minutes)

### Step 1: Create Google Cloud Project
1. Go to [Google Cloud Console](https://console.cloud.google.com)
2. Click **"Select a Project"** → **"New Project"**
3. Name: `Billing App`
4. Click **"Create"**

### Step 2: Enable Google Drive API
1. Click **"Enable APIs and Services"**
2. Search: `Google Drive API`
3. Click result → Click **"Enable"**

### Step 3: Create Service Account
1. Left sidebar → **"Credentials"**
2. **"Create Credentials"** → **"Service Account"**
3. Fill in:
   - Service account name: `Billing App Backend`
   - Click **"Create and Continue"**
4. Skip optional steps → Click **"Done"**

### Step 4: Download Credentials
1. Under "Service Accounts", click the one you just created
2. Go to **"Keys"** tab
3. **"Add Key"** → **"Create new key"** → **"JSON"** → **"Create"**
4. JSON file will download - **SAVE IT!**

### Step 5: Add to .env
Open `server/.env` and fill in these values from the JSON file:

```env
# Enable backups
GOOGLE_DRIVE_ENABLED=true

# From JSON file (copy exactly)
GOOGLE_DRIVE_PROJECT_ID=xxxxx
GOOGLE_DRIVE_PRIVATE_KEY_ID=xxxxx
GOOGLE_DRIVE_PRIVATE_KEY=-----BEGIN PRIVATE KEY-----\nxxxxx\n-----END PRIVATE KEY-----
GOOGLE_DRIVE_CLIENT_EMAIL=billing-app@project.iam.gserviceaccount.com
GOOGLE_DRIVE_CLIENT_ID=xxxxx
```

> ⚠️ **Important:** Keep newlines in `GOOGLE_DRIVE_PRIVATE_KEY` as `\n` (literal backslash-n)

### Step 6: Create Google Drive Folder
1. Open [Google Drive](https://drive.google.com)
2. Right-click → **"New Folder"** → Name: `Billing App Data`
3. Right-click folder → **"Share"**
4. Paste your `GOOGLE_DRIVE_CLIENT_EMAIL` from .env
5. Give **"Editor"** access
6. Get folder ID from URL:
   - URL: `https://drive.google.com/drive/folders/FOLDER_ID_HERE`
7. Add to .env:
   ```env
   GOOGLE_DRIVE_FOLDER_ID=1a2b3c4d5e6f7g8h9i0j
   ```

### Step 7: Install Dependencies & Run
```powershell
cd server
npm install
npm start
```

You should see in console:
```
✅ Google Drive initialized
📅 Next backup scheduled for [DATE/TIME]
```

---

## How It Works

✅ **On Server Start:**
- Immediate backup of your database
- Sets up daily backup at 2 AM

✅ **Every Day at 2 AM:**
- Database automatically backs up to Google Drive
- Old backups (kept 10) are cleaned up automatically

✅ **Your Data is Safe:**
- Both local and cloud copies
- Automatic cleanup prevents storage waste
- Can restore from latest backup anytime

---

## Backup Status

Check your backups anytime:
1. Go to [Google Drive](https://drive.google.com)
2. Open `Billing App Data` folder
3. You'll see files like: `billing-backup-2024-06-08T14:30:00.000Z.db`

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| ❌ "Invalid credentials" | Check all values in .env match JSON file exactly |
| ❌ "Folder not found" | Verify folder ID is correct, and service account has access |
| ❌ "Permission denied" | Make sure you shared the Google Drive folder with the service account email |
| ❌ Server won't start | Run `npm install` to install `googleapis` package |

---

## Restore from Backup

To restore your database from Google Drive backup:

```powershell
# Copy the latest backup file from Google Drive
# Save it as: server/data/billing.db
# Restart server
npm start
```

---

## Security Notes

🔒 **Keep Safe:**
- Never share your JSON credentials file
- Never commit `.env` to Git (already in `.gitignore`)
- Rotate credentials every 3 months

🔐 **Backup Encryption:**
- Files are encrypted when sent to Google Drive
- Only your service account can access them

---

## FAQ

**Q: Will backups slow down my app?**
A: No! Backups run in the background at 2 AM.

**Q: How much storage do I need?**
A: Each backup is ~1-5 MB. Keeping 10 backups = 10-50 MB.

**Q: Can I disable backups?**
A: Yes, set `GOOGLE_DRIVE_ENABLED=false` and restart.

**Q: Can I change backup time?**
A: Yes, edit the backup time in `googleDrive.js` `scheduleBackup()` function.

---

**All set! Your database is now backed up to Google Drive automatically.** 🎉
