# Fix Google OAuth Error 400: origin_mismatch

Your app is deployed but Google OAuth needs your Netlify URL registered.

## Quick Fix Steps:

1. **Go to Google Cloud Console:**
   https://console.cloud.google.com

2. **Navigate to OAuth Settings:**
   - Click on "APIs & Services" (left sidebar)
   - Click on "Credentials"
   - Find your OAuth 2.0 Client ID: `947113013769-dsal8c7k52irs6eokfnvl6o1a6v2rvea.apps.googleusercontent.com`
   - Click on it to edit

3. **Add Authorized JavaScript Origins:**
   - Scroll to "Authorized JavaScript origins"
   - Click "+ ADD URI"
   - Add: `https://delicate-rolypoly-9e3ca2.netlify.app`
   - Click "SAVE"

4. **Add Authorized Redirect URIs (if needed):**
   - Scroll to "Authorized redirect URIs"
   - Click "+ ADD URI"
   - Add: `https://delicate-rolypoly-9e3ca2.netlify.app`
   - Click "SAVE"

5. **Wait 1-2 minutes** for changes to propagate

6. **Test again:**
   - Go to: https://delicate-rolypoly-9e3ca2.netlify.app
   - Try Gmail login again

## Your URLs:

- **Frontend:** https://delicate-rolypoly-9e3ca2.netlify.app
- **Backend:** https://vidyashilpbooking-production.up.railway.app

## What to Add in Google Console:

**Authorized JavaScript origins:**
```
https://delicate-rolypoly-9e3ca2.netlify.app
http://localhost:5173
```

**Authorized redirect URIs:**
```
https://delicate-rolypoly-9e3ca2.netlify.app
http://localhost:5173
```

After adding these, wait a minute and try logging in again!

