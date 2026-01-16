# Railway Setup Guide

You've created a Railway project, but you need to create a service. Follow these steps:

## Option 1: Using Railway Dashboard (Easiest)

1. Go to: https://railway.com/project/1b63323f-1333-487a-b7c3-8ac0c8cb533f
2. Click "New" → "GitHub Repo" OR "Empty Service"
3. If using GitHub Repo:
   - Select your repository
   - Set Root Directory to: `Server`
   - Railway will auto-detect Python
4. If using Empty Service:
   - Click "Empty Service"
   - Click on the service
   - Go to "Settings" → "Source"
   - Connect GitHub repo OR upload `Server` folder

5. Set Environment Variables:
   - Go to "Variables" tab
   - Add:
     ```
     MONGODB_URL=mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb
     SECRET_KEY=nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo
     ```

6. Set Start Command:
   - Go to "Settings" → "Deploy"
   - Start Command: `uvicorn main:app --host 0.0.0.0 --port $PORT`

7. Deploy:
   - Railway will automatically deploy
   - Get your URL from the service

## Option 2: Using Railway CLI (Interactive)

Run these commands interactively (in your terminal, not through the script):

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Link to your project
railway link

# Create a new service
railway service create

# Or link to existing service
railway service link

# Set variables
railway variables set MONGODB_URL="mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb"
railway variables set SECRET_KEY="nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo"

# Deploy
railway up
```

## Option 3: Quick Fix - Create Service via CLI

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Select project
railway link --project 1b63323f-1333-487a-b7c3-8ac0c8cb533f

# Create service (this might require interactive input)
railway service create --name backend

# Set variables
railway variables set MONGODB_URL="mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb"
railway variables set SECRET_KEY="nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo"

# Deploy
railway up
```

## Recommended: Use Railway Dashboard

The easiest way is to use the Railway dashboard:
1. Visit your project URL
2. Create a new service through the web interface
3. Configure it there

This avoids CLI interactive issues.


