# Deployment Guide

This guide will help you deploy the LinkedIn Clone application to various hosting platforms.

## 🚀 Quick Start (Local Development)

### Option 1: Using the startup script (Recommended)

**macOS/Linux:**
```bash
./start.sh
```

**Windows:**
```cmd
start.bat
```

### Option 2: Manual setup

1. **Backend Setup:**
```bash
cd backend
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
python init_db.py
python app.py
```

2. **Frontend Setup:**
```bash
cd frontend
npm install
npm start
```

## 🌐 Production Deployment

### Backend Deployment

#### Option 1: Render (Recommended)

1. **Create a Render account** at [render.com](https://render.com)

2. **Connect your GitHub repository**

3. **Create a new Web Service:**
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `gunicorn app:app`
   - **Environment Variables:**
     - `SECRET_KEY`: Your secret key
     - `JWT_SECRET_KEY`: Your JWT secret key

4. **Add gunicorn to requirements.txt:**
```
gunicorn==21.2.0
```

#### Option 2: Heroku

1. **Install Heroku CLI**

2. **Create Procfile:**
```
web: gunicorn app:app
```

3. **Deploy:**
```bash
heroku create your-app-name
git push heroku main
```

#### Option 3: Railway

1. **Connect your GitHub repository** to [railway.app](https://railway.app)

2. **Set environment variables** in the Railway dashboard

3. **Deploy automatically** from your repository

### Frontend Deployment

#### Option 1: Vercel (Recommended)

1. **Create a Vercel account** at [vercel.com](https://vercel.com)

2. **Import your GitHub repository**

3. **Configure build settings:**
   - **Framework Preset:** Create React App
   - **Build Command:** `npm run build`
   - **Output Directory:** `build`

4. **Set environment variables:**
   - `REACT_APP_API_URL`: Your backend API URL

#### Option 2: Netlify

1. **Create a Netlify account** at [netlify.com](https://netlify.com)

2. **Connect your GitHub repository**

3. **Build settings:**
   - **Build command:** `npm run build`
   - **Publish directory:** `build`

#### Option 3: GitHub Pages

1. **Add homepage to package.json:**
```json
{
  "homepage": "https://yourusername.github.io/your-repo-name"
}
```

2. **Install gh-pages:**
```bash
npm install --save-dev gh-pages
```

3. **Add scripts to package.json:**
```json
{
  "scripts": {
    "predeploy": "npm run build",
    "deploy": "gh-pages -d build"
  }
}
```

4. **Deploy:**
```bash
npm run deploy
```

## 🔧 Environment Variables

### Backend (.env file)
```
SECRET_KEY=your-secret-key-here
JWT_SECRET_KEY=your-jwt-secret-key-here
DATABASE_URL=sqlite:///linkedin_clone.db
```

### Frontend (.env file)
```
REACT_APP_API_URL=http://localhost:5000
```

## 📊 Database Setup

### SQLite (Development)
- Automatically created when running `python init_db.py`
- File: `backend/linkedin_clone.db`

### PostgreSQL (Production)
1. **Update requirements.txt:**
```
psycopg2-binary==2.9.9
```

2. **Update database URL:**
```
DATABASE_URL=postgresql://username:password@host:port/database
```

### MySQL (Production)
1. **Update requirements.txt:**
```
PyMySQL==1.1.0
```

2. **Update database URL:**
```
DATABASE_URL=mysql+pymysql://username:password@host:port/database
```

## 🔒 Security Considerations

1. **Change default secret keys** in production
2. **Use HTTPS** in production
3. **Set up CORS** properly for your domain
4. **Use environment variables** for sensitive data
5. **Regular security updates** for dependencies

## 📱 PWA Features

The application includes basic PWA features:
- Web app manifest
- Service worker (can be added)
- Responsive design
- Offline capabilities (can be enhanced)

## 🚀 Performance Optimization

1. **Enable gzip compression** on your server
2. **Use CDN** for static assets
3. **Implement caching** strategies
4. **Optimize images** and assets
5. **Use production builds** for React

## 📈 Monitoring

Consider adding:
- Error tracking (Sentry)
- Analytics (Google Analytics)
- Performance monitoring
- Uptime monitoring

## 🔄 CI/CD Pipeline

### GitHub Actions Example

Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy to Production

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    
    - name: Deploy to Vercel
      uses: amondnet/vercel-action@v20
      with:
        vercel-token: ${{ secrets.VERCEL_TOKEN }}
        vercel-org-id: ${{ secrets.ORG_ID }}
        vercel-project-id: ${{ secrets.PROJECT_ID }}
```

## 🆘 Troubleshooting

### Common Issues

1. **CORS errors:** Check CORS configuration in backend
2. **Database connection:** Verify database URL and credentials
3. **Build failures:** Check Node.js and Python versions
4. **Environment variables:** Ensure all required variables are set

### Support

For issues and questions:
1. Check the README.md file
2. Review the API documentation
3. Check browser console for errors
4. Verify server logs

## 📝 License

This project is open source and available under the MIT License.
