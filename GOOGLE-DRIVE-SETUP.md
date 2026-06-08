# Google Drive Setup Guide

This guide will help you connect your Billing App to Google Drive for cloud storage and backup.

## Option 1: Simple Setup (Local Database with Google Drive Backup)

This keeps your database locally but backs it up to Google Drive.

### Step 1: Create Google Cloud Project

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Click **"Select a Project"** → **"New Project"**
3. Name: `Billing App` → Click **"Create"**
4. Wait for project to load

### Step 2: Enable Google Drive API

1. Click **"Enable APIs and Services"**
2. Search for **"Google Drive API"**
3. Click the Google Drive API result
4. Click **"Enable"**

### Step 3: Create Service Account

1. Go to **"Credentials"** (left sidebar)
2. Click **"Create Credentials"** → **"Service Account"**
3. Fill in:
   - Service account name: `Billing App Backend`
   - Click **"Create and Continue"**
4. Skip optional steps, click **"Done"**

### Step 4: Get Private Key

1. Under "Service Accounts", click the account you just created
2. Go to **"Keys"** tab
3. Click **"Add Key"** → **"Create new key"**
4. Choose **"JSON"** → Click **"Create"**
5. A JSON file will download - **keep it safe!**
6. Open the JSON file and copy:
   - `client_email` → Add to `.env` as `GOOGLE_DRIVE_CLIENT_EMAIL`
   - `private_key` → Add to `.env` as `GOOGLE_DRIVE_PRIVATE_KEY`

### Step 5: Create Google Drive Folder

1. Go to [Google Drive](https://drive.google.com)
2. Right-click → **"New Folder"** → Name: `Billing App Data`
3. Right-click the folder → **"Share"**
4. Paste your `client_email` → Give it **"Editor"** access
5. Get the folder ID from the URL:
   - URL: `https://drive.google.com/drive/folders/FOLDER_ID_HERE`
   - Copy the `FOLDER_ID_HERE` part
6. Add to `.env` as `GOOGLE_DRIVE_FOLDER_ID`

### Step 6: Update .env File

Edit `server/.env`:

```env
# Enable Google Drive
GOOGLE_DRIVE_ENABLED=true

# From JSON file
GOOGLE_DRIVE_CLIENT_EMAIL=your-service-account@project.iam.gserviceaccount.com

# From JSON file (replace \n with actual line breaks)
GOOGLE_DRIVE_PRIVATE_KEY=-----BEGIN PRIVATE KEY-----\nMIIEvQIBA...YOUR_KEY_HERE...-----END PRIVATE KEY-----\n

# Your folder ID from Google Drive
GOOGLE_DRIVE_FOLDER_ID=1a2b3c4d5e6f7g8h9i0j
```

### Step 7: Restart Server

```powershell
# Stop the server (Ctrl+C)

# Install google-auth-library (if using Google Drive API)
npm install google-auth-library googleapis

# Start server
npm start
```

---

## Option 2: Using Google Sheets (Recommended for Simple Setup)

This stores your billing data directly in Google Sheets instead of SQLite.

### Benefits:
- ✅ Cloud backup automatic
- ✅ Access from anywhere
- ✅ Easy to view data manually
- ❌ Slower than database
- ❌ Limited to smaller datasets

**Setup is similar but uses Google Sheets API instead of Drive API.**

---

## Option 3: Firebase (Modern Cloud Database)

### Quick Firebase Setup:

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Create Project"** → Name: `Billing App`
3. Enable Firestore Database
4. Create Service Account credentials
5. Use Firebase SDK in backend

This is the most modern approach with automatic scaling.

---

## Testing Google Drive Connection

After setup, test with this command:

```powershell
# This will test if credentials work
npm run test:drive
```

If successful, your database will backup to Google Drive automatically!

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| "Invalid credentials" | Check `GOOGLE_DRIVE_CLIENT_EMAIL` and `GOOGLE_DRIVE_PRIVATE_KEY` are correct |
| "Folder not found" | Verify `GOOGLE_DRIVE_FOLDER_ID` and that service account has access |
| "Permission denied" | Make sure to share the folder with the service account email |
| Key has `\n` instead of newlines | Replace `\n` with actual line breaks in `.env` |

---

## Security Tips

⚠️ **Important:**
- Never commit `.env` file to Git (it's in `.gitignore`)
- Never share your private key with anyone
- Rotate keys regularly
- Use different credentials for production

---

**Need help? Check the logs:**
```powershell
npm run dev   # See errors in terminal
```
