# Pet Adoption App - Deployment Guide

## 🚀 Deploy Your Application Forever (Free)

### Option 1: Deploy to Vercel + MongoDB Atlas (Recommended - Easiest)

#### Step 1: Setup MongoDB Atlas (Free Database)
1. Go to [https://www.mongodb.com/cloud/atlas](https://www.mongodb.com/cloud/atlas)
2. Sign up for a free account
3. Create a new cluster (choose Free tier)
4. Create a database user with password
5. Whitelist all IP addresses (0.0.0.0/0) for Network Access
6. Get your connection string (looks like: `mongodb+srv://username:password@cluster.mongodb.net/petadoption`)

#### Step 2: Deploy Backend to Render
1. Go to [https://render.com](https://render.com)
2. Sign up with GitHub
3. Create a new "Web Service"
4. Connect your GitHub repository (or upload this project to GitHub first)
5. Configure:
   - **Name:** pet-adoption-backend
   - **Root Directory:** `Projects/backend`
   - **Environment:** Node
   - **Build Command:** `npm install`
   - **Start Command:** `node server.js`
6. Add Environment Variables:
   - `MONGO_URI` = your MongoDB Atlas connection string
   - `JWT_SECRET` = any random secure string (e.g., `mySecretKey12345`)
   - `PORT` = 5000
7. Click "Create Web Service"
8. Copy your backend URL (e.g., `https://pet-adoption-backend.onrender.com`)

#### Step 3: Update Frontend Configuration
Update your frontend API URL to point to your deployed backend:

In `fend/src/App.js` or wherever you make API calls, replace:
```javascript
const API_URL = 'http://localhost:5000';
```
with:
```javascript
const API_URL = 'https://your-backend-url.onrender.com';
```

#### Step 4: Deploy Frontend to Vercel
1. Go to [https://vercel.com](https://vercel.com)
2. Sign up with GitHub
3. Click "New Project"
4. Import your repository
5. Configure:
   - **Framework Preset:** Create React App
   - **Root Directory:** `Projects/fend`
   - **Build Command:** `npm run build`
   - **Output Directory:** `build`
6. Click "Deploy"
7. Your app will be live at: `https://your-app-name.vercel.app`

---

### Option 2: Deploy to Netlify + Railway

#### Backend on Railway:
1. Go to [https://railway.app](https://railway.app)
2. Sign up with GitHub
3. Create "New Project" → "Deploy from GitHub repo"
4. Select your repository
5. Add MongoDB from Railway's database services OR use MongoDB Atlas
6. Set environment variables (MONGO_URI, JWT_SECRET, PORT)
7. Deploy and get your backend URL

#### Frontend on Netlify:
1. Go to [https://www.netlify.com](https://www.netlify.com)
2. Sign up with GitHub
3. Click "Add new site" → "Import an existing project"
4. Connect to GitHub and select your repository
5. Configure:
   - **Base directory:** `Projects/fend`
   - **Build command:** `npm run build`
   - **Publish directory:** `Projects/fend/build`
6. Deploy and get your frontend URL

---

### Important Notes:

1. **First-time GitHub Setup** (if you haven't pushed to GitHub):
   ```bash
   cd "c:\Users\Sumanth Naik\OneDrive\Desktop\REACTJS\project\Projects"
   git init
   git add .
   git commit -m "Initial commit"
   gh repo create pet-adoption-app --public --source=. --remote=origin
   git push -u origin main
   ```

2. **Environment Variables:** Never commit your `.env` file to GitHub!

3. **CORS Configuration:** Make sure your backend allows requests from your frontend domain

4. **Free Tier Limitations:**
   - Render: May sleep after 15 mins of inactivity (takes 30s to wake up)
   - Railway: 500 hours/month free
   - Vercel/Netlify: Unlimited for personal projects

---

## 🎉 Your Application is Now Live Forever!

Once deployed:
- **Frontend URL:** `https://your-app.vercel.app` or `https://your-app.netlify.app`
- **Backend URL:** `https://your-backend.onrender.com` or `https://your-backend.railway.app`

Share your frontend URL with anyone to access your pet adoption application!

### Need Help?
- Make sure your backend is running before testing the frontend
- Check browser console for API connection errors
- Verify all environment variables are set correctly on hosting platforms
