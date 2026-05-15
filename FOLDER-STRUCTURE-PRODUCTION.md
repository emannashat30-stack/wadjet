# Updated Production-Ready Folder Structure

## Backend Structure

```
backend/
├── src/
│   ├── app.ts                          # Express app initialization
│   ├── index.ts                        # Server entry point
│   ├── swagger.ts                      # Swagger/OpenAPI setup
│   │
│   ├── controllers/
│   │   ├── AuthController.ts           # JWT, login, 2FA, password reset
│   │   ├── UserController.ts           # User management, RBAC admin
│   │   ├── FrameworkController.ts      # Framework CRUD
│   │   ├── ControlController.ts        # Control CRUD
│   │   ├── RiskController.ts           # Risk register management
│   │   ├── AssessmentController.ts     # Assessment state machine
│   │   ├── EvidenceController.ts       # Evidence upload/verification
│   │   ├── FindingController.ts        # Finding management
│   │   ├── RemediationController.ts    # Remediation tracking
│   │   ├── DashboardController.ts      # Compliance scorecard, heatmap
│   │   ├── AuditLogController.ts       # Audit trail queries
│   │   ├── RegulatoryController.ts     # CBE framework mapping
│   │   └── IntegrationController.ts    # SIEM/Ticketing integrations
│   │
│   ├── routes/
│   │   ├── auth.ts                     # POST /api/auth/login, /refresh, /logout
│   │   ├── users.ts                    # User management endpoints
│   │   ├── frameworks.ts               # Framework endpoints
│   │   ├── controls.ts                 # Control endpoints
│   │   ├── risks.ts                    # Risk endpoints
│   │   ├── assessments.ts              # Assessment workflow endpoints
│   │   ├── evidence.ts                 # Evidence upload/download
│   │   ├── findings.ts                 # Finding endpoints
│   │   ├── remediations.ts             # Remediation endpoints
│   │   ├── dashboard.ts                # Dashboard data endpoints
│   │   ├── auditLogs.ts                # Audit trail endpoints
│   │   ├── regulatory.ts               # CBE/regulatory endpoints
│   │   ├── integrations.ts             # Integration endpoints
│   │   ├── health.ts                   # Health check (no auth)
│   │   └── index.ts                    # Route aggregation
│   │
│   ├── middleware/
│   │   ├── auth.ts                     # JWT verification
│   │   ├── rbac.ts                     # Role & permission checks
│   │   ├── errorHandler.ts             # Global error handler
│   │   ├── rateLimiter.ts              # Rate limiting
│   │   ├── validate.ts                 # Input validation
│   │   ├── upload.ts                   # File upload handling
│   │   ├── requestLogger.ts            # HTTP request logging
│   │   ├── cors.ts                     # CORS configuration
│   │   └── tenantIsolation.ts          # Multi-tenancy enforcement
│   │
│   ├── services/
│   │   ├── AuthService.ts              # JWT, 2FA, password mgmt
│   │   ├── UserService.ts              # User CRUD & RBAC setup
│   │   ├── FrameworkService.ts         # Framework logic
│   │   ├── ControlService.ts           # Control logic
│   │   ├── RiskService.ts              # Risk calculation & heatmap
│   │   ├── AssessmentService.ts        # Assessment state machine
│   │   ├── EvidenceService.ts          # Evidence verification logic
│   │   ├── FindingService.ts           # Finding workflow
│   │   ├── RemediationService.ts       # Remediation tracking
│   │   ├── DashboardService.ts         # Dashboard aggregation
│   │   ├── AuditService.ts             # Audit logging
│   │   ├── RegulatoryService.ts        # CBE/regulation mapping
│   │   ├── NotificationService.ts      # Alerts & notifications
│   │   └── IntegrationService.ts       # External system sync
│   │
│   ├── repositories/
│   │   ├── BaseRepository.ts           # Shared CRUD patterns
│   │   ├── UserRepository.ts           # User queries
│   │   ├── FrameworkRepository.ts      # Framework queries
│   │   ├── ControlRepository.ts        # Control queries
│   │   ├── RiskRepository.ts           # Risk queries
│   │   ├── AssessmentRepository.ts     # Assessment queries
│   │   └── AuditLogRepository.ts       # Audit queries
│   │
│   ├── utils/
│   │   ├── logger.ts                   # Pino logger setup
│   │   ├── constants.ts                # App constants & defaults
│   │   ├── helpers.ts                  # Utility functions
│   │   ├── encryption.ts               # Data encryption/decryption
│   │   ├── validators.ts               # Custom validation logic
│   │   ├── formatters.ts               # Response formatting
│   │   └── cbeMapping.ts               # CBE framework helpers
│   │
│   ├── validators/
│   │   ├── auth.validators.ts          # Login, password, 2FA schemas
│   │   ├── user.validators.ts          # User creation/update schemas
│   │   ├── framework.validators.ts     # Framework schemas
│   │   ├── control.validators.ts       # Control schemas
│   │   ├── risk.validators.ts          # Risk schemas
│   │   ├── assessment.validators.ts    # Assessment schemas
│   │   ├── evidence.validators.ts      # Evidence schemas
│   │   └── finding.validators.ts       # Finding schemas
│   │
│   ├── types/
│   │   ├── grc.types.ts                # Domain types
│   │   ├── api.types.ts                # API request/response types
│   │   ├── auth.types.ts               # Auth-related types
│   │   └── index.ts                    # Type exports
│   │
│   ├── config/
│   │   ├── database.ts                 # Prisma setup
│   │   ├── environment.ts              # Environment variables
│   │   ├── constants.ts                # App-wide constants
│   │   └── permissions.ts              # Default permissions/roles
│   │
│   ├── workers/
│   │   ├── monitoring.ts               # Background monitoring tasks
│   │   ├── notifications.ts            # Email/SMS notifications
│   │   └── scheduler.ts                # Task scheduling (node-cron)
│   │
│   └── lib/
│       └── logger.ts                   # Logging utilities
│
├── prisma/
│   ├── schema.prisma                   # Database schema
│   ├── seed.ts                         # Seed script (roles, permissions, CBE data)
│   └── migrations/                     # Database migrations
│
├── .env.example                        # Environment template
├── .env                                # Environment variables (gitignored)
├── package.json
├── tsconfig.json
├── build.mjs                           # Build script
└── README.md

## Frontend Structure (RTL-Aware)

```
frontend/
├── src/
│   ├── App.tsx
│   ├── main.tsx
│   ├── index.css
│   │
│   ├── components/
│   │   ├── layout/
│   │   │   ├── Navbar.tsx              # RTL-aware navbar
│   │   │   ├── Sidebar.tsx             # RTL navigation
│   │   │   ├── MainLayout.tsx          # Master layout
│   │   │   └── Footer.tsx
│   │   │
│   │   ├── auth/
│   │   │   ├── LoginForm.tsx
│   │   │   ├── RegisterForm.tsx
│   │   │   ├── MFASetup.tsx            # 2FA setup UI
│   │   │   ├── MFAVerify.tsx           # 2FA verification UI
│   │   │   └── PasswordReset.tsx
│   │   │
│   │   ├── dashboard/
│   │   │   ├── ComplianceScorecard.tsx # Compliance metrics
│   │   │   ├── RiskHeatmap.tsx         # Risk heatmap visualization
│   │   │   ├── OpenFindings.tsx        # Open findings list
│   │   │   ├── ControlStatus.tsx       # Control effectiveness
│   │   │   └── RemediationTrends.tsx   # Remediation progress chart
│   │   │
│   │   ├── frameworks/
│   │   │   ├── FrameworkList.tsx
│   │   │   ├── FrameworkForm.tsx
│   │   │   ├── ControlMapping.tsx      # CBE mapping UI
│   │   │   └── RegulatoryMapping.tsx
│   │   │
│   │   ├── controls/
│   │   │   ├── ControlList.tsx
│   │   │   ├── ControlForm.tsx
│   │   │   ├── ControlDetail.tsx
│   │   │   └── ControlTesting.tsx
│   │   │
│   │   ├── risks/
│   │   │   ├── RiskList.tsx
│   │   │   ├── RiskForm.tsx
│   │   │   ├── RiskHeatmap.tsx
│   │   │   └── RiskTrend.tsx
│   │   │
│   │   ├── assessments/
│   │   │   ├── AssessmentList.tsx
│   │   │   ├── AssessmentForm.tsx      # State machine UI
│   │   │   ├── AssessmentReview.tsx    # Reviewer workflow
│   │   │   └── AssessmentHistory.tsx
│   │   │
│   │   ├── evidence/
│   │   │   ├── EvidenceUpload.tsx      # File upload
│   │   │   ├── EvidenceList.tsx
│   │   │   ├── EvidenceVerification.tsx # Auditor verification
│   │   │   └── ExpiryTracker.tsx
│   │   │
│   │   ├── findings/
│   │   │   ├── FindingList.tsx
│   │   │   ├── FindingDetail.tsx
│   │   │   ├── FindingAssignment.tsx
│   │   │   └── FindingStats.tsx
│   │   │
│   │   ├── remediations/
│   │   │   ├── RemediationList.tsx
│   │   │   ├── RemediationForm.tsx
│   │   │   └── RemediationTracking.tsx
│   │   │
│   │   ├── audit/
│   │   │   ├── AuditTrail.tsx          # Audit log viewer
│   │   │   ├── ChangeHistory.tsx
│   │   │   └── AuditSearch.tsx
│   │   │
│   │   ├── users/
│   │   │   ├── UserList.tsx
│   │   │   ├── UserForm.tsx
│   │   │   ├── RoleAssignment.tsx
│   │   │   └── PermissionMatrix.tsx
│   │   │
│   │   ├── settings/
│   │   │   ├── NotificationSettings.tsx
│   │   │   ├── LocalizationSettings.tsx
│   │   │   ├── SecuritySettings.tsx
│   │   │   └── IntegrationSettings.tsx
│   │   │
│   │   ├── ui/
│   │   │   ├── Button.tsx              # Shadcn/ui components
│   │   │   ├── Modal.tsx
│   │   │   ├── DataTable.tsx           # RTL-aware table
│   │   │   ├── Form.tsx
│   │   │   ├── Card.tsx
│   │   │   ├── Alert.tsx
│   │   │   ├── Badge.tsx               # Severity badges
│   │   │   ├── Select.tsx
│   │   │   ├── DatePicker.tsx
│   │   │   ├── Heatmap.tsx             # Risk heatmap component
│   │   │   └── Chart.tsx               # Recharts wrapper
│   │   │
│   │   └── ComplianceReportDocument.tsx
│   │
│   ├── pages/
│   │   ├── Dashboard.tsx
│   │   ├── Frameworks.tsx
│   │   ├── Controls.tsx
│   │   ├── Risks.tsx
│   │   ├── Assessments.tsx
│   │   ├── Evidence.tsx
│   │   ├── Findings.tsx
│   │   ├── Remediations.tsx
│   │   ├── AuditLogs.tsx
│   │   ├── Users.tsx
│   │   ├── RegulatoryMapping.tsx
│   │   ├── Reports.tsx
│   │   └── NotFound.tsx
│   │
│   ├── hooks/
│   │   ├── useAuth.ts                  # Auth context hook
│   │   ├── usePermission.ts            # Permission checking
│   │   ├── usePagination.ts            # Pagination logic
│   │   ├── useForm.ts                  # Form state management
│   │   ├── useMFASetup.ts              # 2FA setup flow
│   │   ├── use-mobile.tsx              # Mobile detection
│   │   └── use-toast.ts                # Toast notifications
│   │
│   ├── context/
│   │   ├── AuthContext.tsx             # Auth provider
│   │   ├── TenantContext.tsx           # Multi-tenancy context
│   │   ├── NotificationContext.tsx     # Notifications state
│   │   └── LocalizationContext.tsx     # i18n state
│   │
│   ├── lib/
│   │   ├── api-config.ts               # API client setup
│   │   ├── utils.ts                    # Helper functions
│   │   ├── constants.ts                # App constants
│   │   ├── colors.ts                   # Fintech color palette
│   │   ├── i18n.ts                     # i18n setup (Arabic/English)
│   │   └── formatters.ts               # Data formatters
│   │
│   ├── styles/
│   │   ├── globals.css                 # Global styles (RTL)
│   │   ├── variables.css               # CSS variables
│   │   ├── rtl.css                     # RTL-specific styles
│   │   └── fintech-theme.css           # Fintech design tokens
│   │
│   └── i18n/
│       ├── ar.json                     # Arabic translations
│       └── en.json                     # English translations
│
├── public/
│   ├── report.html                     # PDF report template
│   ├── cbe-logo.svg
│   └── bank-logo.svg
│
├── .env.example
├── .env
├── package.json
├── tsconfig.json
├── vite.config.ts
├── tailwind.config.js
├── index.html
└── README.md

## Shared Libraries

```
lib/
├── api-spec/
│   ├── openapi.yaml                    # Updated OpenAPI schema
│   ├── orval.config.ts
│   └── package.json
│
├── api-client-react/
│   ├── src/
│   │   └── index.ts                    # Generated client exports
│   └── package.json
│
└── db/
    ├── prisma/
    │   ├── schema.prisma
    │   └── migrations/
    ├── package.json
    └── README.md

## Scripts

```
scripts/
├── seed.ts                             # Seed default roles, CBE data
├── migrateDown.ts                      # Database rollback
├── generatePermissions.ts              # Generate permission matrix
├── exportAuditLog.ts                   # Export audit trail
└── syncRegulations.ts                  # Sync CBE regulations from source
```

## Configuration Files

Root level:
- `.env.example` - Environment template
- `.env` - Local environment (gitignored)
- `.env.production` - Production environment
- `.env.staging` - Staging environment
- `.gitignore`
- `pnpm-workspace.yaml`
- `package.json`
- `README.md`
- `DEPLOYMENT-GUIDE.md`
- `ARCHITECTURE.md`
