# Command Line Deployment Guide (Ubuntu)

This guide will help you deploy using command line tools.

---

## Step 1: Install Required CLIs

### Install Netlify CLI
```bash
npm install -g netlify-cli
```

### Install Railway CLI (Optional - for backend)
```bash
# Download Railway CLI
curl -fsSL https://railway.app/install.sh | sh
```

Or use Render CLI:
```bash
npm install -g render-cli
```

---

## Step 2: Deploy Backend

### Option A: Using Railway CLI

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Login to Railway
railway login

# Create new project (if first time)
railway init

# Set environment variables
railway variables set MONGODB_URL="mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb"
railway variables set SECRET_KEY="nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo"

# Deploy
railway up

# Get your backend URL
railway domain
```

### Option B: Using Render CLI

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Login to Render
render login

# Create web service
render deploy --service-type web \
  --name event-booking-backend \
  --build-command "pip install -r requirements.txt" \
  --start-command "uvicorn main:app --host 0.0.0.0 --port $PORT" \
  --env MONGODB_URL="mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb" \
  --env SECRET_KEY="nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo"
```

### Option C: Using Gunicorn + Heroku CLI

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Install Heroku CLI (if not installed)
# curl https://cli-assets.heroku.com/install.sh | sh

# Login to Heroku
# heroku login

# Create app
# heroku create your-app-name

# Set environment variables
# heroku config:set MONGODB_URL="mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb"
# heroku config:set SECRET_KEY="nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo"

# Deploy
# git push heroku main
```

---

## Step 3: Update Backend CORS

After getting your backend URL, update the CORS in `Server/main.py`:

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Edit main.py to add your Netlify URL to CORS
# Use nano, vim, or any editor:
nano main.py
```

Update line 26 to include your Netlify URL, then redeploy backend.

---

## Step 4: Deploy Frontend to Netlify

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Client

# Login to Netlify (will open browser)
netlify login

# Initialize Netlify (first time only)
netlify init

# Build the project
npm run build

# Set environment variables
netlify env:set VITE_API_BASE_URL "https://your-backend-url.up.railway.app"
netlify env:set VITE_GOOGLE_CLIENT_ID "947113013769-dsal8c7k52irs6eokfnvl6o1a6v2rvea.apps.googleusercontent.com"

# Deploy to production
netlify deploy --prod

# Your site will be live at the URL shown
```

---

## All-in-One Deployment Script

Save this as `deploy.sh` in the project root:

```bash
#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Starting deployment...${NC}"

# Step 1: Build frontend
echo -e "${YELLOW}Building frontend...${NC}"
cd Client
npm run build
cd ..

# Step 2: Deploy frontend
echo -e "${YELLOW}Deploying frontend to Netlify...${NC}"
cd Client
netlify deploy --prod
cd ..

# Step 3: Deploy backend (Railway)
echo -e "${YELLOW}Deploying backend to Railway...${NC}"
cd Server
railway up
cd ..

echo -e "${GREEN}Deployment complete!${NC}"
```

Make it executable:
```bash
chmod +x deploy.sh
./deploy.sh
```

---

## Quick Commands Reference

### Frontend (Netlify)
```bash
cd Client
netlify login                    # First time only
netlify init                     # First time only
netlify env:set KEY "value"      # Set environment variable
npm run build                    # Build locally
netlify deploy                   # Deploy to preview
netlify deploy --prod            # Deploy to production
netlify open                     # Open site in browser
```

### Backend (Railway)
```bash
cd Server
railway login                    # First time only
railway init                     # First time only
railway variables set KEY "value" # Set environment variable
railway up                       # Deploy
railway logs                     # View logs
railway domain                   # Get deployment URL
```

---

## Troubleshooting

### Netlify CLI not found
```bash
npm install -g netlify-cli
# Or if permission denied:
sudo npm install -g netlify-cli
```

### Railway CLI not found
```bash
curl -fsSL https://railway.app/install.sh | sh
# Add to PATH:
export PATH="$HOME/.railway/bin:$PATH"
```

### Build errors
```bash
# Frontend
cd Client
rm -rf node_modules dist
npm install
npm run build

# Backend
cd Server
pip install -r requirements.txt
```

---

## Verification

After deployment:
1. Test backend: `curl https://your-backend-url.com/`
2. Test frontend: Visit your Netlify URL
3. Test Gmail login from deployed site


