# Environment Configuration Template

## Backend (.env)

```env
# ============================================================================
# APP CONFIGURATION
# ============================================================================
NODE_ENV=development                   # development, staging, production
PORT=5000
API_VERSION=v1

# ============================================================================
# DATABASE
# ============================================================================
DATABASE_URL=postgresql://user:password@localhost:5432/grc_banking
DATABASE_POOL_MIN=2
DATABASE_POOL_MAX=10
DATABASE_TIMEOUT=30000

# ============================================================================
# JWT & AUTHENTICATION
# ============================================================================
JWT_SECRET=your-super-secret-key-change-in-production-minimum-32-chars
JWT_EXPIRY=1h
REFRESH_TOKEN_EXPIRY=7d
PASSWORD_RESET_EXPIRY=15m

# ============================================================================
# 2FA (Multi-Factor Authentication)
# ============================================================================
MFA_ENABLED=true
MFA_WINDOW=2                           # Time window for TOTP verification

# ============================================================================
# SECURITY
# ============================================================================
CORS_ORIGINS=http://localhost:5173,http://localhost:3000
ALLOWED_ORIGINS=http://localhost:5173
RATE_LIMIT_WINDOW_MS=900000            # 15 minutes
RATE_LIMIT_MAX_REQUESTS=100
SESSION_SECRET=your-session-secret-key-change-in-production
BCRYPT_ROUNDS=12

# ============================================================================
# EMAIL (For password reset, notifications)
# ============================================================================
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=your-app-password
SMTP_FROM=noreply@grcplatform.bank
SMTP_TLS=true

# ============================================================================
# SMS (For 2FA via SMS)
# ============================================================================
SMS_PROVIDER=twilio                    # twilio or aws-sns
TWILIO_ACCOUNT_SID=your-account-sid
TWILIO_AUTH_TOKEN=your-auth-token
TWILIO_PHONE_NUMBER=+1234567890

# ============================================================================
# FILE UPLOAD
# ============================================================================
FILE_UPLOAD_DIR=./uploads
FILE_UPLOAD_MAX_SIZE=52428800           # 50MB in bytes
ALLOWED_FILE_TYPES=pdf,docx,xlsx,jpg,png,xls
S3_ENABLED=false                        # Use AWS S3 instead of local storage
S3_BUCKET=grc-evidence-bucket
S3_REGION=us-east-1
S3_ACCESS_KEY_ID=your-access-key
S3_SECRET_ACCESS_KEY=your-secret-key

# ============================================================================
# LOGGING
# ============================================================================
LOG_LEVEL=debug                         # debug, info, warn, error
LOG_FORMAT=json
LOG_FILE=./logs/app.log
LOG_MAX_SIZE=10M
LOG_MAX_FILES=10

# ============================================================================
# INTEGRATIONS
# ============================================================================

# SIEM Integration (e.g., ELK Stack)
SIEM_ENABLED=false
SIEM_URL=https://siem.yourbank.com
SIEM_API_KEY=your-siem-api-key

# Ticketing System (e.g., Jira)
TICKETING_ENABLED=false
JIRA_URL=https://jira.yourbank.com
JIRA_USERNAME=bot@yourbank.com
JIRA_API_TOKEN=your-jira-token

# IAM System
IAM_ENABLED=false
LDAP_URL=ldap://ldap.yourbank.com
LDAP_BASE_DN=dc=yourbank,dc=com
LDAP_BIND_DN=cn=admin,dc=yourbank,dc=com
LDAP_BIND_PASSWORD=password

# ============================================================================
# EGYPTAIN BANKING COMPLIANCE
# ============================================================================

# CBE (Central Bank of Egypt) Framework
CBE_FRAMEWORK_VERSION=2024-Q1
CBE_CYBERSECURITY_ENABLED=true
LAW_194_ENABLED=true                   # Law No. 194 of 2020

# ============================================================================
# FEATURES FLAGS
# ============================================================================
FEATURE_AUDIT_TRAIL_ENABLED=true
FEATURE_2FA_MANDATORY=false            # Force 2FA for all users
FEATURE_RISK_HEATMAP_ENABLED=true
FEATURE_REMEDIATION_SLA=true
FEATURE_EXPORT_REPORTS_ENABLED=true

# ============================================================================
# MULTI-TENANCY
# ============================================================================
MULTI_TENANCY_ENABLED=true
TENANT_ISOLATION_LEVEL=strict          # strict, moderate, lenient

# ============================================================================
# API DOCUMENTATION
# ============================================================================
SWAGGER_ENABLED=true
SWAGGER_PATH=/api/docs

# ============================================================================
# MONITORING & OBSERVABILITY
# ============================================================================
DATADOG_ENABLED=false
DATADOG_API_KEY=your-datadog-api-key
SENTRY_ENABLED=true
SENTRY_DSN=https://key@sentry.io/project-id

# ============================================================================
# CACHE (Redis)
# ============================================================================
REDIS_ENABLED=true
REDIS_URL=redis://localhost:6379
REDIS_PASSWORD=
REDIS_DB=0
REDIS_TTL=3600                         # Cache TTL in seconds

# ============================================================================
# JOBS & SCHEDULING
# ============================================================================
JOB_SCHEDULER_ENABLED=true
ASSESSMENT_REMINDER_ENABLED=true
REMEDIATION_DUE_REMINDER_ENABLED=true
EVIDENCE_EXPIRY_CHECK_ENABLED=true
AUDIT_LOG_RETENTION_DAYS=2555          # ~7 years
```

## Frontend (.env)

```env
# ============================================================================
# APP CONFIGURATION
# ============================================================================
VITE_API_URL=http://localhost:5000
VITE_API_BASE_PATH=/api
VITE_APP_NAME=GRC Platform - Egyptian Banking
VITE_ENVIRONMENT=development           # development, staging, production

# ============================================================================
# AUTHENTICATION
# ============================================================================
VITE_JWT_TOKEN_KEY=access_token
VITE_JWT_REFRESH_KEY=refresh_token
VITE_TOKEN_STORAGE=localStorage        # localStorage or sessionStorage

# ============================================================================
# LOCALIZATION (i18n)
# ============================================================================
VITE_DEFAULT_LANGUAGE=ar               # ar, en
VITE_SUPPORTED_LANGUAGES=ar,en
VITE_DEFAULT_DIRECTION=rtl             # rtl, ltr

# ============================================================================
# FEATURES
# ============================================================================
VITE_FEATURE_2FA=true
VITE_FEATURE_AUDIT_LOGS=true
VITE_FEATURE_RISK_HEATMAP=true
VITE_FEATURE_COMPLIANCE_SCORECARD=true
VITE_FEATURE_EXPORT_PDF=true

# ============================================================================
# API DOCUMENTATION
# ============================================================================
VITE_API_DOCS_URL=http://localhost:5000/api/docs

# ============================================================================
# ANALYTICS & MONITORING
# ============================================================================
VITE_GOOGLE_ANALYTICS_ID=
VITE_SENTRY_DSN=

# ============================================================================
# COLORS & THEME (Fintech Design System)
# ============================================================================
VITE_PRIMARY_COLOR=#001F3F             # Navy Blue
VITE_SECONDARY_COLOR=#7FDBCA           # Teal
VITE_SUCCESS_COLOR=#2ECC40             # Green
VITE_WARNING_COLOR=#FF851B             # Orange
VITE_ERROR_COLOR=#FF4136               # Red
VITE_NEUTRAL_COLOR=#64748B             # Slate
```

## Production Environment (.env.production)

```env
NODE_ENV=production
PORT=5000
DATABASE_URL=postgresql://prod_user:${DB_PASSWORD}@prod-db.rds.amazonaws.com:5432/grc_banking_prod
DATABASE_POOL_MIN=5
DATABASE_POOL_MAX=20

JWT_SECRET=${JWT_SECRET_PROD}
CORS_ORIGINS=https://grc.yourbank.com
RATE_LIMIT_MAX_REQUESTS=50

SMTP_HOST=smtp.sendgrid.net
SMTP_USER=apikey
SMTP_PASSWORD=${SENDGRID_API_KEY}

S3_ENABLED=true
S3_BUCKET=grc-evidence-prod
S3_REGION=us-east-1

LOG_LEVEL=info
FEATURE_2FA_MANDATORY=true
MFA_ENABLED=true

SENTRY_ENABLED=true
REDIS_ENABLED=true
REDIS_URL=${REDIS_URL_PROD}

DATADOG_ENABLED=true
```

## Notes

1. **Sensitive Values**: Never commit actual secrets. Use:
   - `.env.local` for local development
   - Environment variable injection in CI/CD pipelines
   - AWS Secrets Manager / Azure Key Vault in production

2. **Database**:
   - Ensure PostgreSQL 13+ is running
   - Test connection: `psql postgresql://user:password@host:5432/dbname`

3. **Security**:
   - Change `JWT_SECRET` to a 32+ character random string
   - Rotate secrets periodically
   - Use HTTPS in production

4. **Egyptian Compliance**:
   - Enable CBE Cybersecurity Framework checks
   - Enable Law No. 194 of 2020 (Non-cash Payments Law)
   - Ensure audit logging is always enabled

5. **2FA Setup**:
   - Users can optionally enable 2FA in settings
   - Use TOTP apps (Google Authenticator, Microsoft Authenticator)
   - SMS option requires Twilio or AWS SNS setup

6. **File Upload**:
   - Local storage: Files go to `./backend/uploads/`
   - S3 storage: Configure AWS credentials for scalable storage

7. **Email Configuration**:
   - SendGrid recommended for production reliability
   - Test email service before deployment
   - Configure bounce/complaint handling

8. **Logging**:
   - JSON logs recommended for centralized log aggregation
   - Integrate with ELK Stack or CloudWatch
