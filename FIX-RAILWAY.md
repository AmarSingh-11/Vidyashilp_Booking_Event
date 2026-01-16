# Fix Railway MongoDB Connection

Your backend deployed but can't connect to MongoDB because environment variables aren't set.

## Quick Fix via Railway Dashboard

1. **Go to your Railway project:**
   https://railway.com/project/1b63323f-1333-487a-b7c3-8ac0c8cb533f

2. **Click on your service** (the backend service)

3. **Go to "Variables" tab**

4. **Add these two variables:**

   **Variable 1:**
   - Key: `MONGODB_URL`
   - Value: `mongodb+srv://namaah:vidyashilp%40123@namaah.iiu1nug.mongodb.net/eventdb`
   
   **Variable 2:**
   - Key: `SECRET_KEY`
   - Value: `nkjEMHUOOKiaTlgnLSFwvxRQ7mIWOYzu9JM6u-KdyCo`

5. **Save** - Railway will automatically redeploy

6. **Wait for deployment to complete** (check the Deployments tab)

7. **Test your backend** - Visit the service URL to see if it's working

## Verify It's Working

After redeployment, check:
- Service logs should show "Application startup complete"
- Visit your service URL - should show `{"message": "Backend running"}`

## Get Your Backend URL

In Railway dashboard:
- Click on your service
- Go to "Settings" → "Networking"
- Copy the "Public Domain" URL

This is your backend URL that you'll use for the frontend!


