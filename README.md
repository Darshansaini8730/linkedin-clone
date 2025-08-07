# Mini LinkedIn-like Community Platform

A full-stack social networking platform built with React, Flask, and SQLite.

## 🚀 Features

- **User Authentication**: Register, login, and profile management
- **Public Post Feed**: Create, read, and display posts with author information
- **Profile Pages**: View user profiles and their posts
- **Real-time Updates**: Live feed updates and notifications
- **Responsive Design**: Mobile-friendly interface

## 🛠️ Tech Stack

- **Frontend**: React 18 with Hooks, Context API, and CSS3
- **Backend**: Flask (Python) with RESTful API
- **Database**: SQLite with SQLAlchemy ORM
- **Authentication**: JWT tokens
- **Styling**: Modern CSS with Flexbox and Grid

## 📁 Project Structure

```
linkedin-clone/
├── frontend/          # React application
├── backend/           # Flask API server
├── database/          # SQLite database files
└── README.md
```

## 🚀 Quick Start

### Prerequisites

- Node.js (v16 or higher)
- Python (v3.8 or higher)
- pip (Python package manager)

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Create a virtual environment:
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. Install dependencies:
```bash
pip install -r requirements.txt
```

4. Initialize the databasee
```bash
python init_db.py
```

5. Start the Flask server:
```bash
python app.py
```

The backend will run on `http://localhost:5001`

### Frontend Setup

1. Navigate to the frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm start
```

The frontend will run on `http://localhost:3000`

## 👤 Demo Accounts

You can use these demo accounts to test the platform:

- **Email**: demo@example.com | **Password**: demo123
- **Email**: admin@example.com | **Password**: admin123

Or register a new account to get started!

## 🔧 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/profile` - Get user profile

### Posts
- `GET /api/posts` - Get all posts
- `POST /api/posts` - Create new post
- `GET /api/posts/<id>` - Get specific post
- `DELETE /api/posts/<id>` - Delete post (author only)

### Users
- `GET /api/users/<id>` - Get user profile
- `GET /api/users/<id>/posts` - Get user's posts

## 🌟 Extra Features

- **Real-time Feed**: Posts appear instantly without refresh
- **Responsive Design**: Works perfectly on mobile and desktop
- **Clean UI**: Modern, LinkedIn-inspired interface
- **JWT Authentication**: Secure token-based authentication
- **Error Handling**: Comprehensive error messages and validation
- **Optimized Performance**: Efficient database queries and caching

## 🚀 Deployment

### Backend Deployment (Render/Heroku)
1. Push your code to GitHub
2. Connect your repository to Render/Heroku
3. Set environment variables
4. Deploy!

### Frontend Deployment (Vercel/Netlify)
1. Build the React app: `npm run build`
2. Deploy the `build` folder to Vercel/Netlify
3. Configure environment variables for API URL

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 🤝 Contributing

Feel free to submit issues and enhancement requests!
