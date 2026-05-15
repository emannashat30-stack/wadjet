# Deployment Guide

**Generated**: May 12, 2026  
**Project**: Governance Risk Compliance (GRC) Platform  
**Status**: ✅ Ready for Deployment

---

## 📦 Build Artifacts

### Backend Build Output
**Location**: `backend/dist/`  
**Entry Point**: `dist/index.mjs`  
**Size**: ~2.2 MB (uncompressed)

**Files:**
- `dist/index.mjs` - Main server bundle (2.2 MB)
- `dist/pino-worker.mjs` - Logging worker (153 KB)
- `dist/pino-file.mjs` - File logger (141 KB)
- `dist/pino-pretty.mjs` - Pretty formatter (114 KB)
- `dist/*.mjs.map` - Source maps for debugging (3.5 MB)

**Build Command:**
```bash
cd backend
pnpm run build
```

### Frontend Build Output
**Location**: `frontend/dist/public/`  
**Entry Point**: `dist/public/index.html`  
**Size**: ~1.5 GB (includes react-pdf library)

**Files:**
- `dist/public/index.html` - HTML entry point (0.73 KB)
- `dist/public/assets/index-*.css` - Main stylesheet (121 KB)
- `dist/public/assets/index-*.js` - React app bundle (1 GB)
- `dist/public/assets/react-pdf.browser-*.js` - PDF renderer (1.4 GB)
- `dist/public/assets/ComplianceReportDocument-*.js` - Report component (11 KB)

**Build Command:**
```bash
cd frontend
export PORT=5173
export BASE_PATH="/"
export VITE_API_URL="http://your-backend-url"
export VITE_API_KEY="your-api-key"
pnpm run build
```

---

## 🚀 Deployment Checklist

### Pre-Deployment
- [ ] Verify environment variables are set correctly
- [ ] Ensure backend database is accessible (if using PostgreSQL)
- [ ] Test API connectivity with `curl http://localhost:5000/api/health`
- [ ] Verify frontend can reach backend API
- [ ] Review and update API keys in `.env` files

### Backend Deployment

**Requirements:**
- Node.js 18+ (with ES modules support)
- 512 MB+ RAM
- Port 5000 available (or configure custom port)

**Environment Variables:**
```bash
NODE_ENV=production
PORT=5000
API_KEY=your-secure-api-key
DATABASE_URL=postgresql://user:password@host:5432/grc_db  # If using real DB
```

**Deployment Steps:**
```bash
# 1. Copy backend/dist to production server
# 2. Copy backend/.env.production to production server
# 3. Install Node.js on server (if not present)
# 4. Start the server:
node --enable-source-maps --env-file=.env.production dist/index.mjs
```

**Systemd Service (Linux):**
```ini
[Unit]
Description=GRC Backend API Server
After=network.target

[Service]
Type=simple
User=grc-app
WorkingDirectory=/opt/grc-backend
Environment="NODE_ENV=production"
EnvironmentFile=/opt/grc-backend/.env.production
ExecStart=/usr/bin/node --enable-source-maps dist/index.mjs
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
```

**Docker (Optional):**
```dockerfile
FROM node:20-alpine
WORKDIR /app
COPY backend/dist ./dist
COPY backend/.env.production ./.env
EXPOSE 5000
CMD ["node", "--enable-source-maps", "--env-file=.env", "dist/index.mjs"]
```

### Frontend Deployment

**Requirements:**
- Static file server (Nginx, Apache, S3+CloudFront, etc.)
- HTTPS enabled
- CORS configured to allow backend origin

**Environment Variables at Build Time:**
```bash
PORT=5173
BASE_PATH="/"
VITE_API_URL="https://api.yourdomain.com"  # Production API URL
VITE_API_KEY="production-api-key"
```

**Deployment Steps:**
```bash
# 1. Build with production environment
export VITE_API_URL="https://api.yourdomain.com"
export VITE_API_KEY="production-key"
pnpm run build

# 2. Copy frontend/dist/public/* to web server root
# 3. Configure web server to serve index.html for all routes
```

**Nginx Configuration:**
```nginx
server {
    listen 443 ssl http2;
    server_name yourdomain.com;

    ssl_certificate /etc/ssl/certs/cert.pem;
    ssl_certificate_key /etc/ssl/private/key.pem;

    root /var/www/grc-frontend;
    index index.html;

    # SPA routing - send all requests to index.html
    location / {
        try_files $uri $uri/ /index.html;
    }

    # API proxy (optional)
    location /api/ {
        proxy_pass https://backend.yourdomain.com;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }

    # Swagger UI proxy (optional)
    location /api/docs {
        proxy_pass https://backend.yourdomain.com;
    }

    # Security headers
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-Frame-Options "DENY" always;
    add_header X-XSS-Protection "1; mode=block" always;
}
```

**Docker (Optional):**
```dockerfile
FROM node:20-alpine as builder
WORKDIR /app
COPY . .
ENV PORT=5173
ENV BASE_PATH="/"
ENV VITE_API_URL="https://api.yourdomain.com"
ENV VITE_API_KEY="production-key"
RUN npm install -g pnpm && pnpm install && pnpm run build

FROM nginx:alpine
COPY --from=builder /app/frontend/dist/public /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
```

---

## 🔒 Security Checklist

- [ ] API keys are never committed to version control
- [ ] Environment variables are used for sensitive data
- [ ] HTTPS/TLS is enabled for frontend and backend
- [ ] CORS is configured to allow only trusted origins
- [ ] API rate limiting is enforced (already configured: 15 requests/min)
- [ ] Helmet security headers are enabled (already configured in backend)
- [ ] Source maps are disabled in production (`*.mjs.map` files)
- [ ] Database credentials are securely managed
- [ ] Authentication is implemented (API key validation in backend)
- [ ] Logs do not contain sensitive information

---

## 📊 Server Requirements

### Minimum Specs
- **CPU**: 1 core (2 cores recommended)
- **RAM**: 512 MB minimum, 2 GB recommended
- **Storage**: 5 GB SSD (for both apps)
- **Network**: 1 Mbps+ upload/download

### Recommended Specs (Production)
- **CPU**: 4 cores (with auto-scaling)
- **RAM**: 8 GB+
- **Storage**: 50 GB SSD+ (with backups)
- **Network**: 10 Mbps+ symmetric
- **CDN**: CloudFront, Cloudflare, or equivalent
- **Database**: Managed PostgreSQL service
- **Monitoring**: Application Performance Monitoring (APM)

---

## 🔄 Deployment Workflow

```
┌─────────────────────────────────────────────────────────────┐
│ 1. Commit code to git repository                            │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│ 2. Run CI/CD pipeline:                                      │
│    - pnpm install                                           │
│    - pnpm run typecheck                                     │
│    - pnpm run build                                         │
│    - Run tests (setup first)                                │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│ 3. Build Docker images (optional)                           │
│    - Backend image                                          │
│    - Frontend image                                         │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│ 4. Deploy to staging environment                            │
│    - Verify API endpoints work                              │
│    - Run integration tests                                  │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────────┐
│ 5. Deploy to production (with blue-green or canary)         │
│    - Monitor error rates and performance                    │
│    - Be ready to rollback if issues detected                │
└─────────────────────────────────────────────────────────────┘
```

---

## 📈 Post-Deployment

**Monitoring:**
- Set up application logging (already using Pino in backend)
- Configure error tracking (Sentry, DataDog, etc.)
- Set up performance monitoring
- Create health check endpoints

**Health Checks:**
```bash
# Backend health
curl -H "x-api-key: your-api-key" http://localhost:5000/api/health

# Frontend (just HTTP status check)
curl -s http://yourdomain.com | grep -q "DOCTYPE" && echo "Frontend OK"
```

**Logging:**
- Backend logs are output to stdout (via Pino)
- Configure log aggregation (ELK, Splunk, CloudWatch)
- Set up alerting for error conditions

---

## 🔄 Rollback Procedure

**If deployment fails:**

1. **Identify the issue**: Check logs on the production server
2. **Rollback**: 
   - For containers: revert to previous image tag
   - For traditional deployment: swap directories or restart with previous build
3. **Notify team**: Update status page if customer-facing
4. **Investigate**: Root cause analysis of what went wrong

**Rollback command (if using traditional deployment):**
```bash
cd /opt/grc-backend
rm -rf dist  # Remove bad build
cp -r /backups/dist-backup dist  # Restore previous build
systemctl restart grc-backend
```

---

## 📝 Next Steps

1. **Set up CI/CD**: GitHub Actions, GitLab CI, or Jenkins
2. **Add tests**: Implement unit and integration tests
3. **Configure monitoring**: Set up alerting and dashboards
4. **Plan scaling**: Consider auto-scaling groups or container orchestration
5. **Setup backups**: Automated database and file backups
6. **Document runbooks**: Create operations runbooks for common issues

---

## 🆘 Common Issues

| Issue | Solution |
|-------|----------|
| `ENOENT: no such file or directory` | Ensure dist/ folder exists, run build |
| `PORT already in use` | Change PORT env var or kill process on that port |
| `Cannot find module` | Run `pnpm install`, check node_modules |
| `404 on frontend routes` | Configure web server to serve index.html for all routes |
| `CORS errors` | Verify VITE_API_URL matches backend origin |
| `API not responding` | Check backend is running, verify API key, check network connectivity |

---

**All systems are ready for deployment! 🚀**
