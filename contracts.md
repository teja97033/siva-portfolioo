# Backend Integration Contracts

## Overview
This document outlines the API contracts for integrating the portfolio backend with the React frontend. All data currently in `/app/frontend/src/data/mock.js` will be migrated to MongoDB and served via FastAPI endpoints.

---

## 1. Contact Form Submission

### Frontend Mock Location
- `/app/frontend/src/components/Contact.jsx` - Mock form submission (console.log only)

### API Endpoint
**POST** `/api/contact`

### Request Body
```json
{
  "name": "string (required)",
  "email": "string (required, valid email)",
  "subject": "string (required)",
  "message": "string (required)"
}
```

### Response
**Success (201)**
```json
{
  "success": true,
  "message": "Message sent successfully",
  "id": "mongodb_object_id"
}
```

**Error (400)**
```json
{
  "success": false,
  "error": "Validation error message"
}
```

### MongoDB Model: `ContactMessage`
```python
{
  "_id": ObjectId,
  "name": str,
  "email": str,
  "subject": str,
  "message": str,
  "created_at": datetime,
  "read": bool (default: False)
}
```

### Frontend Integration
- Replace mock `handleSubmit` in Contact.jsx
- Show success/error toast notifications
- Reset form on success

---

## 2. Resume Download

### Frontend Mock Location
- `/app/frontend/src/data/mock.js` - `personalInfo.resumeUrl: "#"`
- `/app/frontend/src/components/Contact.jsx` - Download button with placeholder URL

### API Endpoint
**GET** `/api/resume/download`

### Response
- Content-Type: `application/pdf`
- File download with proper headers

### Backend Implementation
- Store resume PDF in `/app/backend/static/resume/`
- Serve file with download headers
- Track download count (optional)

### Frontend Integration
- Update `resumeUrl` in mock.js to point to backend endpoint
- Button triggers actual file download

---

## 3. Portfolio Data (Optional Enhancement)

### Current State
All portfolio data (projects, experience, skills, education) is hardcoded in `/app/frontend/src/data/mock.js`

### Future Enhancement Options
If dynamic content management is needed:

#### A. Projects API
**GET** `/api/projects`
- Returns all projects from MongoDB
- Allows admin to add/edit projects via dashboard (future feature)

#### B. Experience API
**GET** `/api/experience`
- Returns work experience from MongoDB

#### C. Skills API
**GET** `/api/skills`
- Returns categorized skills

**Decision for MVP**: Keep projects, experience, and skills in frontend mock.js (static content). Only implement dynamic contact form.

---

## 4. Analytics (Optional)

### API Endpoint
**POST** `/api/analytics/track`

### Request Body
```json
{
  "event": "page_view | button_click | project_view",
  "page": "string",
  "metadata": {}
}
```

### Purpose
- Track portfolio visits
- Monitor user engagement
- Analyze which projects get most attention

**Decision for MVP**: Skip for now, can be added later.

---

## Backend Implementation Plan

### Phase 1: Contact Form (Core Feature)
1. Create `ContactMessage` model in `/app/backend/models/contact.py`
2. Create POST `/api/contact` endpoint in `/app/backend/routes/contact.py`
3. Add email validation using pydantic
4. Test with Postman/curl
5. Integrate with frontend Contact.jsx

### Phase 2: Resume Download
1. Create static folder structure
2. Add resume PDF file
3. Create GET `/api/resume/download` endpoint
4. Update frontend resumeUrl

### Phase 3: Frontend Integration
1. Replace mock data calls with actual API calls
2. Add error handling and loading states
3. Add toast notifications for user feedback
4. Test end-to-end flow

---

## Environment Variables Required

### Backend (.env)
```
MONGO_URL=<existing>
DB_NAME=portfolio_db
```

### Frontend (.env)
```
REACT_APP_BACKEND_URL=<existing>
```

---

## API Base URL
All endpoints are prefixed with `/api` to match Kubernetes ingress rules.

Frontend will use: `${REACT_APP_BACKEND_URL}/api/endpoint`

---

## Testing Checklist

### Backend
- [ ] Contact form validation (missing fields, invalid email)
- [ ] Successful message submission
- [ ] MongoDB document creation
- [ ] Error handling for database failures

### Frontend
- [ ] Form submission with valid data
- [ ] Form validation (client-side)
- [ ] Success toast notification
- [ ] Error toast notification
- [ ] Form reset after success
- [ ] Resume download functionality

### Integration
- [ ] CORS configuration working
- [ ] Backend URL correctly configured
- [ ] API calls from frontend successful
- [ ] Error messages displayed properly

---

## Summary

**What's Mock in frontend:**
- All data in `/app/frontend/src/data/mock.js` (projects, experience, skills, education)
- Contact form submission (console.log only)
- Resume download (placeholder URL)

**What needs Backend:**
1. ✅ Contact form API - Store messages in MongoDB
2. ✅ Resume download endpoint - Serve PDF file

**What stays Frontend-only:**
- Portfolio content (projects, experience, skills) - static in mock.js
- UI components and styling
- Client-side routing and navigation

---

## Notes
- Contact form is the primary backend feature for MVP
- Portfolio content remains static for easier maintenance
- Future: Can add admin dashboard to manage content dynamically
