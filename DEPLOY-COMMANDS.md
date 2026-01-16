# Deployment Commands - Step by Step

## Step 1: Get Your Backend URL

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server
railway domain
```

Or check Railway dashboard → Your Service → Settings → Networking → Public Domain

Copy this URL - you'll need it for the frontend!

---

## Step 2: Test Backend (Optional)

```bash
# Replace YOUR_BACKEND_URL with the URL from step 1
curl https://YOUR_BACKEND_URL.up.railway.app/
```

Should return: `{"message": "Backend running"}`

---

## Step 3: Deploy Frontend to Netlify

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Client

# Build the frontend
npm run build

# Login to Netlify (if not already logged in)
netlify login

# Initialize Netlify (first time only)
netlify init
# When prompted:
# - Select "Create & configure a new site"
# - Choose your team
# - Site name: event-booking-management (or your choice)

# Set environment variables (replace YOUR_BACKEND_URL with actual URL)
netlify env:set VITE_API_BASE_URL "https://YOUR_BACKEND_URL.up.railway.app"
netlify env:set VITE_GOOGLE_CLIENT_ID "947113013769-dsal8c7k52irs6eokfnvl6o1a6v2rvea.apps.googleusercontent.com"

# Deploy to production
netlify deploy --prod
```

---

## Step 4: Update CORS in Backend

After you get your Netlify URL, update the backend CORS:

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server

# Edit main.py to add your Netlify URL
nano main.py
```

Update line 26 to include your Netlify URL:
```python
allow_origins=[
    "http://localhost:5173",
    "https://event-booking-management.netlify.app",
    "https://YOUR-NETLIFY-URL.netlify.app"  # Add this line
]
```

Save and redeploy:
```bash
railway up
```

---

## All-in-One Script

Save this as `deploy-now.sh`:

```bash
#!/bin/bash

echo "🚀 Starting deployment..."

# Step 1: Get backend URL
echo "📡 Getting backend URL..."
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Server
BACKEND_URL=$(railway domain 2>/dev/null || echo "")
if [ -z "$BACKEND_URL" ]; then
    read -p "Enter your Railway backend URL: " BACKEND_URL
fi
echo "Backend URL: $BACKEND_URL"

# Step 2: Build and deploy frontend
echo "🏗️  Building frontend..."
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management/Client
npm run build

echo "📤 Deploying to Netlify..."
netlify env:set VITE_API_BASE_URL "$BACKEND_URL"
netlify env:set VITE_GOOGLE_CLIENT_ID "947113013769-dsal8c7k52irs6eokfnvl6o1a6v2rvea.apps.googleusercontent.com"
netlify deploy --prod

echo "✅ Deployment complete!"
echo "Your frontend URL will be shown above."
```

Make it executable and run:
```bash
chmod +x deploy-now.sh
./deploy-now.sh
```

