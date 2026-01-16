# Fix MongoDB Atlas Connection Error

The backend is trying to connect to MongoDB Atlas but getting SSL handshake errors. This is because Railway's IP addresses are not whitelisted in MongoDB Atlas.

## Quick Fix:

1. **Go to MongoDB Atlas:**
   https://cloud.mongodb.com

2. **Navigate to Network Access:**
   - Click on your cluster
   - Go to "Network Access" (left sidebar)
   - Or go directly: https://cloud.mongodb.com/v2#/security/network/whitelist

3. **Add IP Address:**
   - Click "ADD IP ADDRESS"
   - Click "ALLOW ACCESS FROM ANYWHERE"
   - This will add `0.0.0.0/0` (allows all IPs)
   - Click "Confirm"

4. **Wait 1-2 minutes** for changes to take effect

5. **Railway will automatically redeploy** when it detects the connection works

## Alternative: Add Specific Railway IPs

If you don't want to allow all IPs:
- Railway uses dynamic IPs, so you'd need to check Railway logs for the IP
- But it's easier to just allow all IPs for development

## After Fixing:

The backend should automatically reconnect and start working. Then:
1. Test: https://delicate-rolypoly-9e3ca2.netlify.app
2. Try Gmail login
3. CORS should work once backend is running

---

**Note:** Allowing `0.0.0.0/0` is fine for development. For production, you can restrict it later if needed.

