# One-Click Deployment Guide

Deploy your entire Event Booking Management application with a single script!

## 🚀 Quick Deploy

Just run this one command from your project root:

```bash
cd /home/amar-singh/Desktop/Namaah/Event-Booking-Management
./deploy-full.sh
```

That's it! The script will:
1. ✅ Install required CLIs (Railway & Netlify) if needed
2. ✅ Deploy backend to Railway
3. ✅ Deploy frontend to Netlify
4. ✅ Configure all environment variables
5. ✅ Update CORS settings
6. ✅ Give you the live URL to share!

## 📋 Prerequisites

- Ubuntu/Linux system
- Node.js and npm installed
- Python 3 installed
- GitHub account (for authentication)

## 🎯 What Gets Deployed

- **Frontend**: React/Vite app → **Netlify** (publicly accessible)
- **Backend**: FastAPI app → **Railway** (runs in background)
- **Database**: MongoDB Atlas (already configured)

## 📝 First Time Setup

On first run, you'll need to:

1. **Login to Railway** (opens browser automatically)
   - Sign in with GitHub
   
2. **Login to Netlify** (opens browser automatically)
   - Sign in with GitHub

3. **Follow the prompts**:
   - Create new Railway project
   - Create new Netlify site
   - Choose site name (or use default)

The script handles everything else automatically!

## 🔗 After Deployment

Once deployed, you'll get:
- **Frontend URL**: `https://your-app-name.netlify.app` (share this!)
- **Backend URL**: `https://your-app.up.railway.app` (internal use)

## ⚙️ Configuration

All configuration is in the script:
- MongoDB connection string
- Secret keys
- Google OAuth client ID

To change them, edit `deploy-full.sh` or set environment variables.

## 🆘 Troubleshooting

### Script fails to run
```bash
chmod +x deploy-full.sh
./deploy-full.sh
```

### Railway/Railway CLI not found
The script installs it automatically, but if it fails:
```bash
curl -fsSL https://railway.app/install.sh | sh
export PATH="$HOME/.railway/bin:$PATH"
```

### Netlify CLI not found
```bash
npm install -g netlify-cli
```

### Build errors
```bash
cd Client
rm -rf node_modules dist
npm install
npm run build
```

## 📞 Support

If you encounter issues:
1. Check the error messages in the terminal
2. Verify all prerequisites are installed
3. Make sure you're logged into Railway and Netlify

## 🎉 Success!

After successful deployment, anyone can access your app using the Netlify URL!

---

**Made with ❤️ for easy deployment**


