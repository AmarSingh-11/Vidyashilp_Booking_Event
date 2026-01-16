# Fix CORS Error - Redeploy Backend

The CORS settings are updated in `main.py`, but the backend needs to be redeployed.

## Option 1: Redeploy via Railway Dashboard (Easiest)

1. **Go to Railway Dashboard:**
   https://railway.com/project/1b63323f-1333-487a-b7c3-8ac0c8cb533f

2. **Click on your service** (the backend service)

3. **Go to "Deployments" tab**

4. **Click the three dots (⋯) on the latest deployment**

5. **Click "Redeploy"**

OR

1. **Go to "Settings" tab**
2. **Scroll down to "Source"**
3. **Click "Redeploy" button**

Wait 1-2 minutes for deployment to complete.

## Option 2: Link Service and Redeploy via CLI

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Link to the service (interactive - select your service)
railway link

# Then deploy
railway up
```

## Option 3: Push to GitHub (if connected)

If Railway is connected to your GitHub repo:

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Commit the changes
git add main.py
git commit -m "Update CORS to include Netlify URL"
git push
```

Railway will automatically redeploy.

## Verify CORS is Fixed

After redeployment:
1. Wait 1-2 minutes
2. Visit: https://delicate-rolypoly-9e3ca2.netlify.app
3. Try Gmail login again
4. Check browser console - CORS errors should be gone

## Current CORS Settings (in main.py):

```python
allow_origins=[
    "http://localhost:5173",
    "https://event-booking-management.netlify.app",
    "https://delicate-rolypoly-9e3ca2.netlify.app"  # ✅ This is added
]
```

The fastest way is **Option 1** - just click "Redeploy" in Railway dashboard!

