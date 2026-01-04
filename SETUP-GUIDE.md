# Personal Expense Tracker - Manual Setup Guide

## Quick Start (if automated scripts fail)

### Option 1: Use PowerShell Launcher (Recommended)
1. Right-click on `PowerShell-Launcher.ps1`
2. Select "Run with PowerShell"
3. If prompted about execution policy, type `Y` and press Enter

### Option 2: Use Universal Batch Script
1. Double-click on `UNIVERSAL-START.bat`
2. Wait for both terminal windows to open

### Option 3: Manual Setup (Step by Step)

#### Backend Setup:
1. Open Command Prompt or PowerShell as Administrator
2. Navigate to backend folder:
   ```
   cd "E:\personal exp. tracker\backend"
   ```
3. Install dependencies:
   ```
   npm install
   ```
4. Start backend server:
   ```
   node server.js
   ```

#### Frontend Setup (in a new terminal):
1. Open another Command Prompt or PowerShell
2. Navigate to frontend folder:
   ```
   cd "E:\personal exp. tracker\frontend"
   ```
3. Install dependencies:
   ```
   npm install
   ```
4. Start frontend server:
   ```
   npm run dev
   ```

#### Access Application:
- Frontend: http://localhost:5173
- Backend API: http://localhost:5000

## Troubleshooting

### Common Issues:

1. **"Filename, directory name, or volume label syntax is incorrect"**
   - Use PowerShell instead of Command Prompt
   - Make sure to use quotes around paths with spaces

2. **Port already in use (EADDRINUSE)**
   - Kill existing Node.js processes: `taskkill /f /im node.exe`
   - Or restart your computer

3. **MongoDB connection error**
   - Install MongoDB Community Edition
   - Start MongoDB service: `net start MongoDB`
   - Or use MongoDB Atlas (cloud) and update .env file

4. **npm install fails**
   - Clear npm cache: `npm cache clean --force`
   - Delete node_modules and package-lock.json, then run `npm install` again

5. **TailwindCSS/PostCSS errors**
   - Make sure TailwindCSS version is 3.3.3 (not 4.x)
   - Check postcss.config.cjs file exists in frontend folder

### Required Environment:
- Node.js 16+ (check with `node --version`)
- npm 7+ (check with `npm --version`)
- MongoDB 5+ (local) or MongoDB Atlas (cloud)

### Demo Login Credentials:
- Email: demo@example.com
- Password: demo123

### File Structure:
```
E:\personal exp. tracker\
├── backend/
│   ├── server.js
│   ├── package.json
│   ├── .env
│   ├── models/
│   └── routes/
├── frontend/
│   ├── src/
│   ├── package.json
│   ├── vite.config.ts
│   └── postcss.config.cjs
├── UNIVERSAL-START.bat
├── PowerShell-Launcher.ps1
└── SETUP-GUIDE.md
```

### Environment Variables (.env file in backend folder):
```
MONGODB_URI=mongodb://localhost:27017/expense-tracker
JWT_SECRET=your-super-secret-jwt-key-here
PORT=5000
NODE_ENV=development
```

If you're still having issues, try renaming the project folder to remove spaces:
`"personal exp. tracker"` → `"personal-expense-tracker"`