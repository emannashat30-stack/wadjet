# Quick Start Guide

## 1. Install Dependencies
```bash
pnpm install
```

## 2. Start Backend
```bash
# Terminal 1
pnpm --filter @workspace/backend dev
```

Backend runs on: http://localhost:5000

## 3. Start Frontend
```bash
# Terminal 2
pnpm --filter @workspace/frontend dev
```

Frontend runs on: http://localhost:5173

## 4. Open Browser
Navigate to: http://localhost:5173

---

## Alternative: Use Start Script

```bash
# Windows
start.bat

# This will open both backend and frontend in separate terminals
```

---

## Test API

### Health Check (No Auth)
```bash
curl http://localhost:5000/health
```

### Get Frameworks (With Auth)
```bash
curl -H "x-api-key: dev-api-key-change-in-production" \
     http://localhost:5000/api/frameworks
```

### API Documentation
Visit: http://localhost:5000/api/docs

---

## Environment Variables

### Backend (.env)
```env
PORT=5000
API_KEY=dev-api-key-change-in-production
ALLOWED_ORIGINS=http://localhost:5173
NODE_ENV=development
```

### Frontend (.env)
```env
PORT=5173
VITE_API_URL=http://localhost:5000
VITE_API_KEY=dev-api-key-change-in-production
```

---

## What's Included

The backend comes with sample data:
- 2 Compliance Frameworks (CBE, ISO 27001)
- 1 Security Control
- 1 Risk Assessment

You can add more via the API or frontend UI.

---

## Troubleshooting

### Port Already in Use
Change `PORT` in respective `.env` files.

### CORS Errors
Verify `ALLOWED_ORIGINS` in backend `.env` includes frontend URL.

### API Key Errors
Ensure both frontend and backend use the same `API_KEY`.
