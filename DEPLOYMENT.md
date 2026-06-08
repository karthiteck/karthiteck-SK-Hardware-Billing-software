# Netlify Deployment Guide

## Quick Start - Deploy Frontend to Netlify

### Step 1: Prepare Your Project
1. Make sure all changes are committed to Git
2. Push your code to GitHub (required for Netlify)
   ```bash
   git add .
   git commit -m "Prepare for Netlify deployment"
   git push origin main
   ```

### Step 2: Install Dependencies Locally (Optional - for testing)
```bash
cd client
npm install
npm run build
```

### Step 3: Connect to Netlify

#### Option A: Using Netlify Dashboard (Recommended)
1. Go to [Netlify](https://app.netlify.com)
2. Click **"New site from Git"** or **"Add new site"**
3. Select **GitHub** as your Git provider
4. Authorize Netlify to access your GitHub account
5. Select your repository
6. Netlify will auto-detect your settings from `netlify.toml`
7. Click **"Deploy"**

#### Option B: Using Netlify CLI
```bash
# Install Netlify CLI globally
npm install -g netlify-cli

# Login to Netlify
netlify login

# Deploy from your project root
netlify deploy --prod
```

### Step 4: Configure Environment Variables
1. In Netlify Dashboard → **Site Settings** → **Build & Deploy** → **Environment**
2. Add production environment variable:
   - **Key:** `VITE_API_URL`
   - **Value:** Your backend server URL (e.g., `https://your-backend.herokuapp.com` or `https://your-api.railway.app`)

### Step 5: Redeploy After Environment Changes
After adding environment variables:
1. Go to **Deploys** tab
2. Click **Trigger deploy** → **Deploy site** (or just push a new commit to main)

---

## Deploying the Backend

Your backend needs to be hosted separately. Popular options:

### Option 1: Heroku (Easiest)
```bash
# Create account at heroku.com
# Install Heroku CLI

heroku login
heroku create your-app-name
git push heroku main
```

### Option 2: Railway.app
1. Go to [Railway.app](https://railway.app)
2. Click "New Project"
3. Select "Deploy from GitHub"
4. Select your repository
5. Add environment variables if needed
6. Deploy

### Option 3: Render.com
1. Go to [Render.com](https://render.com)
2. Create new Web Service from GitHub
3. Configure build command: `npm install`
4. Configure start command: `node server/server.js`
5. Deploy

### Option 4: DigitalOcean, AWS, Google Cloud, etc.
Refer to their Node.js deployment documentation.

---

## Database Setup

Your backend uses SQLite (from `db.js`). When deploying:

- **Netlify Functions:** SQLite database must be stored in `/tmp` (temporary) or use a cloud database (MongoDB, PostgreSQL)
- **Traditional Server Hosting:** Copy your SQLite database file to the production server

---

## Testing

### Test Production Build Locally
```bash
cd client
npm run build
npm run preview
```

Visit `http://localhost:4173` and verify everything works.

### Common Issues

| Issue | Solution |
|-------|----------|
| 404 errors on page refresh | Netlify redirects are configured in `netlify.toml` |
| API calls fail | Check environment variable `VITE_API_URL` is set correctly |
| CORS errors | Ensure backend has CORS enabled (it does in your `server.js`) |
| Build fails | Check Node.js version matches (usually v18+) |

---

## Production Checklist

- [ ] Code committed and pushed to GitHub
- [ ] Backend deployed and URL available
- [ ] Environment variables set in Netlify dashboard
- [ ] `netlify.toml` configured correctly
- [ ] Test frontend locally with production build
- [ ] Test API calls work with backend
- [ ] Update `VITE_API_URL` in `.env` for local development

---

## Useful Commands

```bash
# Build frontend
cd client && npm run build

# Test production build locally
npm run preview

# Deploy with Netlify CLI
netlify deploy --prod

# View Netlify logs
netlify logs
```

---

## Need Help?

- **Netlify Docs:** https://docs.netlify.com
- **Vite Deployment:** https://vitejs.dev/guide/static-deploy.html
- **Express Deployment:** https://expressjs.com/en/advanced/best-practice-performance.html
