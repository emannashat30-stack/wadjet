# Production Dependencies & Libraries Guide

## Backend Dependencies

### Core Framework
```json
{
  "express": "^4.18.2",                // Web framework
  "@types/express": "^4.17.17",
  "typescript": "^5.0.0",              // TypeScript compiler
  "ts-node": "^10.9.1"                 // Run TypeScript directly
}
```

### Database & ORM
```json
{
  "@prisma/client": "^5.0.0",          // Modern ORM (REQUIRED)
  "@prisma/cli": "^5.0.0",             // Database migrations
  "pg": "^8.10.0"                      // PostgreSQL driver
}
```

### Authentication & Security
```json
{
  "jsonwebtoken": "^9.0.0",            // JWT generation/verification
  "@types/jsonwebtoken": "^9.0.2",
  "bcrypt": "^5.1.0",                  // Password hashing
  "@types/bcrypt": "^5.0.0",
  "speakeasy": "^2.0.0",               // 2FA TOTP generation
  "@types/speakeasy": "^2.0.8",
  "qrcode": "^1.5.3",                  // QR code generation for 2FA
  "helmet": "^7.0.0",                  // Security headers middleware
  "cors": "^2.8.5",                    // CORS support
  "express-rate-limit": "^6.7.0"       // Rate limiting
}
```

### Validation & Error Handling
```json
{
  "joi": "^17.9.2",                    // Input validation
  "zod": "^3.22.2"                     // Alternative: Type-safe validation
}
```

### Logging
```json
{
  "pino": "^8.14.1",                   // High-performance logger
  "pino-http": "^8.3.3",               // Express logging middleware
  "pino-pretty": "^10.2.0"             // Pretty printing for dev
}
```

### File Handling
```json
{
  "multer": "^1.4.5-lts.1",            // File upload middleware
  "@types/multer": "^1.4.7",
  "sharp": "^0.32.0"                   // Image processing
}
```

### AWS/Cloud Storage (Optional)
```json
{
  "@aws-sdk/client-s3": "^3.350.0",    // AWS S3 for file uploads
  "@aws-sdk/s3-request-presigner": "^3.350.0"
}
```

### Email Service
```json
{
  "nodemailer": "^6.9.3",              // Email sending
  "@types/nodemailer": "^6.4.8",
  "handlebars": "^4.7.7"               // Email templates
}
```

### SMS Service (For 2FA)
```json
{
  "twilio": "^3.88.0",                 // SMS via Twilio
  "aws-sdk": "^2.1400.0"               // SMS via AWS SNS
}
```

### Scheduling & Jobs
```json
{
  "node-cron": "^3.0.2",               // Background job scheduling
  "bull": "^4.11.2"                    // Job queue (with Redis)
}
```

### Data Transformation
```json
{
  "lodash": "^4.17.21",                // Utility functions
  "date-fns": "^2.30.0",               // Date manipulation
  "uuid": "^9.0.0"                     // UUID generation
}
```

### Redis (Caching)
```json
{
  "redis": "^4.6.7",                   // Redis client
  "ioredis": "^5.3.2"                  // Better Redis client
}
```

### Monitoring & Analytics
```json
{
  "@sentry/node": "^7.52.0",           // Error tracking
  "datadog-api-client": "^1.18.0",     // Datadog integration
  "opentelemetry-api": "^1.4.1"        // Distributed tracing
}
```

### API Documentation
```json
{
  "swagger-ui-express": "^4.6.3",      // Swagger UI
  "swagger-jsdoc": "^6.2.8"            // JSDoc to Swagger
}
```

### LDAP (For Active Directory/IAM integration)
```json
{
  "ldapjs": "^2.3.1",                  // LDAP client
  "@types/ldapjs": "^1.0.11"
}
```

### Development Dependencies
```json
{
  "nodemon": "^3.0.1",                 // Auto-reload on file changes
  "jest": "^29.5.0",                   // Testing framework
  "@types/jest": "^29.5.2",
  "ts-jest": "^29.1.0",
  "supertest": "^6.3.3",               // HTTP testing
  "@types/supertest": "^2.0.12",
  "eslint": "^8.44.0",                 // Code linting
  "@typescript-eslint/eslint-plugin": "^5.61.0",
  "@typescript-eslint/parser": "^5.61.0",
  "prettier": "^2.8.8"                 // Code formatting
}
```

## Frontend Dependencies

### Core Framework
```json
{
  "react": "^18.2.0",
  "react-dom": "^18.2.0",
  "typescript": "^5.0.0",
  "vite": "^4.3.9"                     // Build tool (faster than Webpack)
}
```

### UI Component Library
```json
{
  "shadcn-ui": "^0.3.0",               // Headless UI components
  "@radix-ui/react-dialog": "^1.1.1",
  "@radix-ui/react-tabs": "^1.0.4",
  "@radix-ui/react-dropdown-menu": "^2.0.5",
  "@radix-ui/react-slot": "^2.0.1",
  "clsx": "^1.2.1",                    // Conditional classNames
  "class-variance-authority": "^0.7.0" // Style variants
}
```

### Styling
```json
{
  "tailwindcss": "^3.3.2",             // Utility-first CSS
  "postcss": "^8.4.24",
  "autoprefixer": "^10.4.14",
  "tailwind-rtl": "^0.9.0"             // RTL support for Tailwind
}
```

### Routing
```json
{
  "react-router-dom": "^6.14.0"        // Client-side routing
}
```

### State Management
```json
{
  "zustand": "^4.3.9",                 // Lightweight state management
  "@tanstack/react-query": "^4.29.15"  // Server state management
}
```

### API Client & Data Fetching
```json
{
  "axios": "^1.4.0",                   // HTTP client
  "react-query": "^3.39.3"             // Async state management
}
```

### Forms
```json
{
  "react-hook-form": "^7.44.4",        // Form state management
  "zod": "^3.22.2"                     // Schema validation
}
```

### Data Visualization
```json
{
  "recharts": "^2.7.2",                // React charting library (RECOMMENDED)
  "@visx/visx": "^3.10.0",             // Visualization components
  "chart.js": "^3.9.1",
  "react-chartjs-2": "^4.3.1"
}
```

### PDF Generation & Reporting
```json
{
  "pdfkit": "^0.13.0",                 // PDF generation
  "html2pdf": "^0.10.1",               // HTML to PDF
  "jspdf": "^2.5.1",                   // PDF library
  "html2canvas": "^1.4.1"              // Capture HTML as canvas
}
```

### Internationalization (i18n)
```json
{
  "i18next": "^23.1.0",                // i18n framework
  "react-i18next": "^12.1.4",
  "i18next-browser-languagedetector": "^7.1.0",
  "i18next-http-backend": "^2.2.2"
}
```

### Date & Time
```json
{
  "react-datepicker": "^4.11.0",       // Date picker component
  "dayjs": "^1.11.9",                  // Lightweight date library
  "date-fns": "^2.30.0"
}
```

### Notifications & Toasts
```json
{
  "sonner": "^1.0.3",                  // Toast notifications (better than React Hot Toast)
  "react-hot-toast": "^2.4.0"
}
```

### 2FA QR Code Display
```json
{
  "qrcode.react": "^1.0.1"             // QR code component for 2FA setup
}
```

### HTTP Client with Interceptors
```json
{
  "axios-retry": "^2.8.0",             // Retry logic for failed requests
  "axios-mock-adapter": "^1.21.2"      // Mock API for testing
}
```

### RTL Support
```json
{
  "rtl-detect": "^1.1.2",              // Detect RTL languages
  "jss-rtl": "^0.3.0"                  // RTL CSS-in-JS
}
```

### Testing
```json
{
  "@testing-library/react": "^14.0.0",
  "@testing-library/jest-dom": "^5.16.5",
  "vitest": "^0.34.1"                  // Fast unit test framework
}
```

### Development Tools
```json
{
  "@vitejs/plugin-react": "^4.0.0",    // React plugin for Vite
  "eslint": "^8.44.0",
  "@typescript-eslint/eslint-plugin": "^5.61.0",
  "prettier": "^2.8.8"
}
```

## Recommended Additional Libraries

### Security & Encryption
```json
{
  "crypto-js": "^4.1.1",               // Client-side encryption for sensitive data
  "tweetnacl-js": "^1.1.2"             // NaCl for WebCrypto
}
```

### Document Management
```json
{
  "docx": "^8.5.0",                    // Generate Word documents
  "xlsx": "^0.18.5"                    // Excel file generation
}
```

### Audit & Compliance
```json
{
  "js-sha256": "^0.10.1"               // SHA-256 hashing for evidence integrity
}
```

### Performance Monitoring
```json
{
  "web-vitals": "^3.3.1",              // Core Web Vitals monitoring
  "@sentry/react": "^7.52.0"           // Error tracking for frontend
}
```

### Development Environment
```json
{
  "dotenv": "^16.3.1",                 // Environment variable management
  "dotenv-cli": "^7.3.0"
}
```

## Installation Command (Backend)

```bash
cd backend

npm install \
  express jsonwebtoken bcrypt speakeasy qrcode helmet cors express-rate-limit \
  joi pino pino-http pino-pretty multer sharp nodemailer handlebars \
  node-cron bull lodash date-fns uuid redis ioredis @sentry/node \
  swagger-ui-express swagger-jsdoc \
  @prisma/client pg twilio \
  --save

npm install -D \
  @types/express @types/jsonwebtoken @types/bcrypt @types/speakeasy \
  typescript ts-node nodemon \
  jest @types/jest ts-jest supertest @types/supertest \
  eslint @typescript-eslint/eslint-plugin @typescript-eslint/parser prettier \
  --save-dev
```

## Installation Command (Frontend)

```bash
cd frontend

npm install \
  react react-dom react-router-dom \
  tailwindcss recharts react-datepicker react-hook-form zod \
  axios zustand @tanstack/react-query \
  i18next react-i18next i18next-browser-languagedetector \
  sonner qrcode.react rtl-detect \
  jspdf html2canvas html2pdf \
  dayjs date-fns uuid \
  shadcn-ui @radix-ui/react-dialog @radix-ui/react-tabs clsx \
  class-variance-authority \
  --save

npm install -D \
  vite @vitejs/plugin-react typescript \
  tailwind-rtl postcss autoprefixer \
  eslint @typescript-eslint/eslint-plugin prettier \
  @testing-library/react @testing-library/jest-dom vitest \
  --save-dev
```

## Key Recommendations

### 1. **Data Visualization**
- **Recharts**: Best for banking/compliance dashboards (heatmaps, trend charts)
- Lightweight, React-native, supports RTL
- Use for: Risk heatmap, compliance trends, control effectiveness

### 2. **PDF Reporting**
- **jsPDF + html2canvas**: Generate compliance reports
- Convert HTML dashboard to PDF for regulators
- Or use **pdfkit** on backend for server-side PDF generation

### 3. **RTL Support**
- **tailwind-rtl**: Automatically mirror Tailwind utilities for RTL
- **i18next**: Handle text direction in i18n config
- Use `dir="rtl"` in HTML root for all RTL content

### 4. **Security**
- Never store tokens in local storage; consider httpOnly cookies
- Encrypt sensitive data (evidence, compliance notes) before transmission
- Use crypto-js only for client-side hashing, not storage

### 5. **Performance**
- Use **@tanstack/react-query** for efficient server state management
- Implement pagination for large datasets (assessments, audit logs)
- Cache framework/control/risk data using Redis

### 6. **Monitoring**
- Integrate Sentry for production error tracking
- Use Datadog for APM (Application Performance Monitoring)
- Track Core Web Vitals with web-vitals library

## Database Connection Pooling

For production, configure in `backend/src/config/database.ts`:

```typescript
const prisma = new PrismaClient({
  log: ['info', 'warn', 'error'],
});

// Connection pooling via .env DATABASE_URL:
// postgresql://user:password@host:5432/db?schema=public&pool_size=10
```

## Notes for Egyptian Banking Context

1. Use **Recharts** for compliance scorecard visualization
2. Implement **RTL-aware** components for Arabic users
3. Store evidence files in **S3** (scalable, secure)
4. Log all changes to audit trail (Prisma middleware can help)
5. Use **JWT + 2FA** for security compliance
6. Export reports as **PDF** for regulator submissions
