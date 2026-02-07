# Push Portfolio to GitHub - Step by Step

## Prerequisites
- GitHub account
- Git installed on your machine

## Steps:

### 1. Create New Repository on GitHub
1. Go to https://github.com/new
2. Repository name: `siva-portfolio`
3. Description: "Professional Full-Stack Portfolio - React + FastAPI + MongoDB"
4. Choose: Public or Private
5. **DO NOT** initialize with README
6. Click "Create repository"

### 2. Push Code from Emergent (Run these commands in terminal)

```bash
cd /app/portfolio_export

# Configure git (use your details)
git config user.email "sivateja12466@gmail.com"
git config user.name "Siva Teja Reddy"

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Full-stack portfolio with React, FastAPI, and MongoDB"

# Add your GitHub repository (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/siva-portfolio.git

# Push to GitHub
git push -u origin main
```

### 3. If you get "main" branch error, use:
```bash
git branch -M main
git push -u origin main
```

### 4. Clone on Your Local Machine

```bash
# On your local computer
git clone https://github.com/YOUR_USERNAME/siva-portfolio.git
cd siva-portfolio
```

Then follow QUICK_START.txt for setup!

---

## Alternative: Download as ZIP from GitHub

After pushing, go to your repository and click:
**Code** → **Download ZIP**

