# Siva Teja Reddy - Portfolio Website

A professional full-stack portfolio website built with React, FastAPI, and MongoDB.

## 📋 Table of Contents
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Setup Instructions](#setup-instructions)
- [Configuration](#configuration)
- [Running the Application](#running-the-application)
- [API Documentation](#api-documentation)
- [Deployment](#deployment)

---

## ✨ Features

### Frontend
- **Hero Section**: Professional introduction with animated graphics
- **About Section**: Career summary, education, and certifications
- **Experience Section**: Interactive timeline of work history (3 companies)
- **Projects Section**: 6 featured projects with filtering capabilities
- **Skills Section**: Categorized technical skills
- **Contact Section**: Working contact form with backend integration
- **Resume Download**: Direct PDF download functionality
- **Responsive Design**: Works seamlessly on desktop, tablet, and mobile

### Backend
- **Contact Form API**: Stores messages in MongoDB with email validation
- **Resume Download API**: Serves PDF resume file
- **Health Check Endpoint**: Monitor system status
- **Admin Endpoints**: View and manage contact messages

### Design
- **Monochrome Aesthetic**: Professional black, white, and gray color palette
- **Clean Typography**: Ultra-light headlines with perfect hierarchy
- **Smooth Animations**: Subtle transitions and micro-interactions
- **Modern UI**: Built with Shadcn UI components

---

## 🛠 Tech Stack

### Frontend
- **React 19** - UI framework
- **React Router** - Client-side routing
- **Axios** - HTTP client
- **Tailwind CSS** - Utility-first styling
- **Shadcn UI** - Component library
- **Lucide React** - Icons

### Backend
- **FastAPI** - Python web framework
- **Motor** - Async MongoDB driver
- **Pydantic** - Data validation
- **Python 3.9+** - Programming language

### Database
- **MongoDB** - NoSQL database for contact messages

---

## 📁 Project Structure

```
portfolio/
├── frontend/
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── components/
│   │   │   ├── Header.jsx
│   │   │   ├── Hero.jsx
│   │   │   ├── About.jsx
│   │   │   ├── Experience.jsx
│   │   │   ├── Projects.jsx
│   │   │   ├── Skills.jsx
│   │   │   ├── Contact.jsx
│   │   │   ├── Footer.jsx
│   │   │   └── ui/              # Shadcn components
│   │   ├── data/
│   │   │   └── mock.js          # Portfolio data
│   │   ├── styles/              # Component-specific CSS
│   │   ├── App.js
│   │   └── index.js
│   ├── package.json
│   ├── tailwind.config.js
│   └── .env
├── backend/
│   ├── models/
│   │   └── contact.py
│   ├── routes/
│   │   ├── contact.py
│   │   └── resume.py
│   ├── static/
│   │   └── resume/
│   │       └── Siva_Teja_Reddy_Resume.pdf
│   ├── server.py
│   ├── requirements.txt
│   └── .env
└── contracts.md                 # API integration documentation
```

---

## 🚀 Setup Instructions

### Prerequisites
- **Node.js** (v16 or higher)
- **Python** (v3.9 or higher)
- **MongoDB** (local or cloud instance)
- **Yarn** (npm install -g yarn)

### 1. Clone or Extract the Project

```bash
# If you received a zip file, extract it
unzip siva_portfolio_code.zip
cd portfolio
```

### 2. Backend Setup

```bash
cd backend

# Create virtual environment
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Configure environment variables (see Configuration section)
nano .env
```

### 3. Frontend Setup

```bash
cd ../frontend

# Install dependencies
yarn install

# Configure environment variables (see Configuration section)
nano .env
```

---

## ⚙️ Configuration

### Backend Environment Variables (`backend/.env`)

```env
# MongoDB Configuration
MONGO_URL=mongodb://localhost:27017/
DB_NAME=portfolio_db

# Optional: If using MongoDB Atlas
# MONGO_URL=mongodb+srv://username:password@cluster.mongodb.net/

# Server Configuration
HOST=0.0.0.0
PORT=8001
```

### Frontend Environment Variables (`frontend/.env`)

```env
# Backend API URL
REACT_APP_BACKEND_URL=http://localhost:8001

# For production deployment, update to your domain:
# REACT_APP_BACKEND_URL=https://api.yourdomain.com
```

---

## 🏃 Running the Application

### Option 1: Development Mode (Separate Terminals)

**Terminal 1 - Backend:**
```bash
cd backend
source venv/bin/activate
uvicorn server:app --reload --host 0.0.0.0 --port 8001
```

**Terminal 2 - Frontend:**
```bash
cd frontend
yarn start
```

The application will be available at:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8001
- API Docs: http://localhost:8001/docs

### Option 2: Using Process Managers

**Using Supervisor (Production):**
```bash
# Install supervisor
sudo apt-get install supervisor

# Copy supervisor configs
sudo cp supervisor-configs/*.conf /etc/supervisor/conf.d/
sudo supervisorctl reread
sudo supervisorctl update
sudo supervisorctl start all
```

---

## 📚 API Documentation

### Contact Form

**Endpoint:** `POST /api/contact`

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "subject": "Job Opportunity",
  "message": "I would like to discuss..."
}
```

**Response (Success):**
```json
{
  "success": true,
  "message": "Message sent successfully! I'll get back to you soon.",
  "id": "123e4567-e89b-12d3-a456-426614174000"
}
```

### Resume Download

**Endpoint:** `GET /api/resume/download`

Downloads the resume PDF file.

### Health Check

**Endpoint:** `GET /api/health`

**Response:**
```json
{
  "status": "healthy",
  "database": "connected",
  "timestamp": "2026-02-06T13:50:52.573184+00:00"
}
```

### Admin: View Messages

**Endpoint:** `GET /api/contact/messages`

Returns all contact messages stored in the database.

---

## 📝 Customization Guide

### Update Personal Information

Edit `frontend/src/data/mock.js`:

```javascript
export const personalInfo = {
  name: "Your Name",
  title: "Your Title",
  email: "your.email@example.com",
  phone: "+1 (XXX)-XXX-XXXX",
  linkedin: "https://www.linkedin.com/in/yourprofile",
  github: "https://github.com/yourusername",
  // ... update other fields
};
```

### Add/Edit Projects

Edit the `projects` array in `frontend/src/data/mock.js`:

```javascript
export const projects = [
  {
    id: 1,
    title: "Your Project Title",
    description: "Brief description",
    problem: "Problem you solved",
    solution: "Your solution",
    techStack: ["React", "Node.js", "MongoDB"],
    category: "Web Application",
    githubUrl: "https://github.com/you/project",
    liveUrl: "https://project.com"
  },
  // ... add more projects
];
```

### Upload Your Resume

Replace the placeholder PDF:

```bash
cp /path/to/your/resume.pdf backend/static/resume/Siva_Teja_Reddy_Resume.pdf
```

Or rename your resume file to match the expected filename.

---

## 🌐 Deployment

### Deploy to Vercel (Frontend)

```bash
cd frontend
vercel deploy
```

### Deploy Backend to Heroku

```bash
cd backend
heroku create your-portfolio-api
git push heroku main
```

### Deploy to AWS/DigitalOcean

1. Set up a Linux server (Ubuntu 20.04+)
2. Install dependencies (Python, Node.js, MongoDB)
3. Clone your repository
4. Set up Nginx as reverse proxy
5. Configure SSL with Let's Encrypt
6. Use Supervisor for process management

**Sample Nginx Configuration:**

```nginx
server {
    listen 80;
    server_name yourdomain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    location /api {
        proxy_pass http://localhost:8001;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

---

## 🧪 Testing

### Backend Testing

```bash
cd backend
pytest tests/
```

### Frontend Testing

```bash
cd frontend
yarn test
```

### Test Contact Form

```bash
curl -X POST http://localhost:8001/api/contact \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "subject": "Test",
    "message": "This is a test message"
  }'
```

---

## 🐛 Troubleshooting

### MongoDB Connection Issues

```bash
# Check if MongoDB is running
sudo systemctl status mongod

# Start MongoDB
sudo systemctl start mongod
```

### Port Already in Use

```bash
# Find process using port 8001
lsof -i :8001

# Kill the process
kill -9 <PID>
```

### CORS Issues

Ensure your backend `.env` has the correct frontend URL, and CORS is properly configured in `server.py`.

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

---

## 👤 Contact

**Siva Teja Reddy**
- Email: sivateja12466@gmail.com
- LinkedIn: [linkedin.com/in/dotnet09874](https://www.linkedin.com/in/dotnet09874)
- GitHub: [github.com/teja97033](https://github.com/teja97033)

---

## 🙏 Acknowledgments

- Built with [Emergent AI](https://emergent.sh)
- UI Components by [Shadcn UI](https://ui.shadcn.com/)
- Icons by [Lucide](https://lucide.dev/)

---

**Built with ❤️ by Siva Teja Reddy**
