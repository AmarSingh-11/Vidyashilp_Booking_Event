# Deployment Guide

This guide will help you deploy both the frontend (Netlify) and backend (Railway/Render).

## Architecture

- **Frontend**: React/Vite app → Deploy on **Netlify**
- **Backend**: FastAPI app → Deploy on **Railway** or **Render**
- **Database**: MongoDB Atlas (already configured)

---

## Step 1: Deploy Backend (Railway - Recommended)

### Option A: Railway (Easiest)

1. **Create Account**: Go to [railway.app](https://railway.app) and sign up (GitHub login works)

2. **Create New Project**:
   - Click "New Project"
   - Select "Deploy from GitHub repo" (or upload the `Server` folder)

3. **Configure Project**:
   - Root Directory: Set to `Server` (if deploying from repo root)
   - Build Command: Leave empty
   - Start Command: `uvicorn main:app --host 0.0.0.0 --port $PORT`

4. **Set Environment Variables**:
   - Go to your project → Variables tab
   - Add these variables:
     ```
     MONGODB_URL=mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb
     SECRET_KEY=nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo
     PORT=8000
     ```

5. **Deploy**:
   - Railway will automatically detect Python and install dependencies
   - Wait for deployment to complete
   - Copy your backend URL (e.g., `https://your-app.up.railway.app`)

### Option B: Render

1. **Create Account**: Go to [render.com](https://render.com) and sign up

2. **Create New Web Service**:
   - Connect your GitHub repository
   - Choose "Web Service"
   - Root Directory: `Server`

3. **Configure**:
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `uvicorn main:app --host 0.0.0.0 --port $PORT`

4. **Set Environment Variables**:
   - Add the same variables as Railway (above)

5. **Deploy**:
   - Save and deploy
   - Copy your backend URL (e.g., `https://your-app.onrender.com`)

---

## Step 2: Update Backend CORS

After you get your backend URL, update the CORS origins in `Server/main.py`:

```python
allow_origins=[
    "http://localhost:5173",
    "https://event-booking-management.netlify.app",
    "https://your-netlify-app.netlify.app"  # Add your actual Netlify URL
]
```

Then redeploy the backend.

---

## Step 3: Deploy Frontend on Netlify

### Method 1: Netlify Dashboard (Easiest)

1. **Create Account**: Go to [netlify.com](https://netlify.com) and sign up

2. **Deploy Site**:
   - Click "Add new site" → "Import an existing project"
   - Connect to GitHub (select your repository)
   - OR drag and drop the `Client` folder

3. **Configure Build Settings**:
   - Base directory: `Client`
   - Build command: `npm run build`
   - Publish directory: `Client/dist`

4. **Set Environment Variables**:
   - Go to Site settings → Environment variables
   - Add these variables:
     ```
     VITE_API_BASE_URL=https://your-backend-url.up.railway.app
     VITE_GOOGLE_CLIENT_ID=947113013769-dsal8c7k52irs6eokfnvl6o1a6v2rvea.apps.googleusercontent.com
     ```
   - Replace `https://your-backend-url.up.railway.app` with your actual backend URL

5. **Deploy**:
   - Click "Deploy site"
   - Netlify will build and deploy your app
   - Your site will be live at `https://your-app-name.netlify.app`

### Method 2: Netlify CLI

```bash
cd Event-Booking-Management/Client
npm install -g netlify-cli
netlify login
netlify init
# Follow the prompts
netlify deploy --prod
```

---

## Step 4: Update Google OAuth Settings

1. Go to [Google Cloud Console](https://console.cloud.google.com)
2. Navigate to APIs & Services → Credentials
3. Edit your OAuth 2.0 Client ID
4. Add authorized JavaScript origins:
   - `https://your-app-name.netlify.app`
   - `http://localhost:5173` (for local dev)
5. Add authorized redirect URIs:
   - `https://your-app-name.netlify.app`
   - `http://localhost:5173`

---

## Step 5: Final Checklist

- [ ] Backend deployed and accessible (test with: `https://your-backend-url.com/`)
- [ ] Frontend deployed on Netlify
- [ ] Environment variables set in Netlify
- [ ] CORS updated in backend to include Netlify URL
- [ ] Google OAuth updated with Netlify URL
- [ ] Test Gmail login from deployed frontend

---

## Troubleshooting

### Frontend can't connect to backend
- Check that `VITE_API_BASE_URL` is set correctly in Netlify
- Verify backend URL is accessible (visit it in browser)
- Check browser console for CORS errors
- Make sure backend CORS includes your Netlify URL

### Backend deployment fails
- Check that all dependencies are in `requirements.txt`
- Verify environment variables are set
- Check Railway/Render logs for errors
- Ensure MongoDB URL is correct and accessible

### Gmail login doesn't work
- Verify Google OAuth settings include your Netlify URL
- Check browser console for errors
- Ensure backend is running and accessible

---

## Quick Commands

**Backend (Railway):**
- Use Railway dashboard or CLI

**Frontend (Netlify):**
```bash
cd Client
npm run build
netlify deploy --prod
```

---

## URLs to Note

After deployment, you'll have:
- Frontend: `https://your-app-name.netlify.app`
- Backend: `https://your-backend.up.railway.app` (or `.onrender.com`)
- Database: MongoDB Atlas (already configured)


