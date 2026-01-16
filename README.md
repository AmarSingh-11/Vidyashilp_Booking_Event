# Event Booking Management - Setup Guide

## Prerequisites
- Python 3.8+ installed
- Node.js and npm installed
- MongoDB Atlas account (or local MongoDB)

## Step-by-Step Setup

### 1. Backend Setup (FastAPI Server)

#### Step 1.1: Navigate to Server directory
```bash
cd Event-Booking-Management/Server
```

#### Step 1.2: Activate Virtual Environment

**On Linux/Mac:**
```bash
source venv/bin/activate
```

**On Windows:**
```bash
venv\Scripts\activate
```

#### Step 1.3: Install/Update Dependencies
```bash
pip install -r requirements.txt
```

#### Step 1.4: Create .env file
Create a file named `.env` in the `Server` folder with the following content:

```env
MONGODB_URL=mongodb+srv://namaah:vidyashilp@123@namaah.iiu1nug.mongodb.net/eventdb
SECRET_KEY=your-secret-key-change-this-in-production
```

**Note:** Replace `your-secret-key-change-this-in-production` with a strong random string.

#### Step 1.5: Run the Backend Server
```bash
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

The backend will run on `http://localhost:8000`

You can test it by visiting: `http://localhost:8000` in your browser. You should see `{"message": "Backend running"}`

---

### 2. Frontend Setup (React Client)

#### Step 2.1: Open a New Terminal and Navigate to Client directory
```bash
cd Event-Booking-Management/Client
```

#### Step 2.2: Install Dependencies (if not already installed)
```bash
npm install
```

#### Step 2.3: Run the Frontend Server
```bash
npm run dev
```

The frontend will run on `http://localhost:5173`

---

### 3. Access the Application

1. Open your browser and go to: `http://localhost:5173`
2. You should see the login page
3. Click "Continue with Google" to test Gmail login

---

## Troubleshooting

### Backend Issues:

**MongoDB Connection Error:**
- Check if your MongoDB URL is correct in the `.env` file
- Ensure your MongoDB Atlas cluster allows connections from your IP (or use `0.0.0.0/0` for all IPs during development)
- Verify your MongoDB username and password are correct

**Module Not Found Error:**
- Make sure virtual environment is activated
- Run `pip install -r requirements.txt` again

**Port Already in Use:**
- Change the port: `uvicorn main:app --reload --port 8001`
- Or kill the process using port 8000

### Frontend Issues:

**Cannot connect to backend:**
- Ensure backend is running on `http://localhost:8000`
- Check browser console for CORS errors

**npm install fails:**
- Delete `node_modules` and `package-lock.json`
- Run `npm install` again

---

## Quick Start (All Commands)

**Terminal 1 (Backend):**
```bash
cd Event-Booking-Management/Server
source venv/bin/activate  # Linux/Mac
# OR
venv\Scripts\activate  # Windows
pip install -r requirements.txt
uvicorn main:app --reload --port 8000
```

**Terminal 2 (Frontend):**
```bash
cd Event-Booking-Management/Client
npm install
npm run dev
```

Then open `http://localhost:5173` in your browser!


