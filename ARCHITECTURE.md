# Backend Architecture Diagram

## Request Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                         CLIENT REQUEST                          │
│                  (Frontend or API Consumer)                     │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                      EXPRESS APP (app.ts)                       │
├─────────────────────────────────────────────────────────────────┤
│  1. Logging Middleware (pino-http)                             │
│  2. Security Middleware (helmet)                               │
│  3. CORS Middleware                                            │
│  4. Body Parser (express.json)                                 │
│  5. Rate Limiter                                               │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                   AUTHENTICATION MIDDLEWARE                     │
│                    (middleware/auth.ts)                         │
│                                                                 │
│  • Validates x-api-key header                                  │
│  • Returns 401 if invalid                                      │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                         ROUTES (routes/)                        │
│                                                                 │
│  • /api/frameworks                                             │
│  • /api/controls                                               │
│  • /api/risks                                                  │
│  • /api/dashboard                                              │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                  VALIDATION MIDDLEWARE                          │
│                   (middleware/validate.ts)                      │
│                                                                 │
│  • Uses Joi schemas from validators/                           │
│  • Validates body, params, or query                            │
│  • Returns 400 if validation fails                             │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                      CONTROLLERS                                │
│                    (controllers/)                               │
│                                                                 │
│  • frameworkController.ts                                      │
│  • controlController.ts                                        │
│  • riskController.ts                                           │
│  • dashboardController.ts                                      │
│                                                                 │
│  Business Logic:                                               │
│  • Process request                                             │
│  • Interact with models                                        │
│  • Return response                                             │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                         MODELS                                  │
│                    (models/dataStore.ts)                        │
│                                                                 │
│  • In-memory data storage                                      │
│  • CRUD operations                                             │
│  • Data: frameworks, controls, risks, etc.                     │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                      RESPONSE TO CLIENT                         │
│                                                                 │
│  Success: 200/201/204 + JSON data                             │
│  Error: 400/401/404/500 + Error message                       │
└─────────────────────────────────────────────────────────────────┘
```

---

## Error Handling Flow

```
┌─────────────────────────────────────────────────────────────────┐
│                    ERROR OCCURS ANYWHERE                        │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│              Controller calls next(error)                       │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                   ERROR HANDLER MIDDLEWARE                      │
│                 (middleware/errorHandler.ts)                    │
│                                                                 │
│  • Catches all errors                                          │
│  • Logs error with Pino                                        │
│  • Returns consistent error response                           │
│  • AppError → Custom status code                               │
│  • Other errors → 500 Internal Server Error                    │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                    ERROR RESPONSE TO CLIENT                     │
│                                                                 │
│  {                                                             │
│    "error": "Error message",                                   │
│    "statusCode": 400/404/500                                   │
│  }                                                             │
└─────────────────────────────────────────────────────────────────┘
```

---

## MVC Architecture

```
┌──────────────────────────────────────────────────────────────────┐
│                            VIEW LAYER                            │
│                         (Frontend/Client)                        │
│                                                                  │
│  • React Components                                             │
│  • Makes HTTP requests to API                                   │
└────────────────────────────┬─────────────────────────────────────┘
                             │
                             │ HTTP Request
                             │
                             ▼
┌──────────────────────────────────────────────────────────────────┐
│                        CONTROLLER LAYER                          │
│                        (controllers/)                            │
│                                                                  │
│  • Receives HTTP requests                                       │
│  • Validates input (via middleware)                             │
│  • Calls model methods                                          │
│  • Formats response                                             │
│  • Handles errors                                               │
└────────────────────────────┬─────────────────────────────────────┘
                             │
                             │ Function Call
                             │
                             ▼
┌──────────────────────────────────────────────────────────────────┐
│                          MODEL LAYER                             │
│                      (models/dataStore.ts)                       │
│                                                                  │
│  • Data storage (in-memory)                                     │
│  • Business logic for data                                      │
│  • CRUD operations                                              │
│  • Data validation                                              │
└──────────────────────────────────────────────────────────────────┘
```

---

## File Organization

```
backend/src/
│
├── controllers/              # CONTROLLER LAYER
│   ├── frameworkController.ts
│   ├── controlController.ts
│   ├── riskController.ts
│   └── dashboardController.ts
│
├── models/                   # MODEL LAYER
│   └── dataStore.ts
│
├── routes/                   # ROUTING LAYER
│   ├── frameworks.ts         # Maps URLs to controllers
│   ├── controls.ts
│   ├── risks.ts
│   ├── dashboard.ts
│   ├── health.ts
│   └── index.ts
│
├── validators/               # VALIDATION LAYER
│   ├── frameworkValidator.ts # Joi schemas
│   ├── controlValidator.ts
│   └── riskValidator.ts
│
├── middleware/               # MIDDLEWARE LAYER
│   ├── auth.ts              # Authentication
│   ├── validate.ts          # Validation
│   ├── errorHandler.ts      # Error handling
│   ├── rateLimiter.ts       # Rate limiting
│   └── upload.ts            # File uploads
│
├── lib/                      # UTILITIES
│   └── logger.ts            # Pino logger
│
├── app.ts                    # Express app setup
├── index.ts                  # Entry point
└── swagger.ts                # API documentation
```

---

## Example: Create Framework Flow

```
1. CLIENT
   POST /api/frameworks
   Body: { name: "NIST", description: "...", ... }
   Header: x-api-key: dev-api-key-change-in-production

2. MIDDLEWARE CHAIN
   ├─ Logging (pino-http)
   ├─ Security (helmet)
   ├─ CORS
   ├─ Body Parser
   ├─ Rate Limiter
   └─ Auth (requireApiKey)

3. ROUTE
   POST /api/frameworks → frameworksRouter

4. VALIDATION
   validate(createFrameworkSchema) → Joi validation
   ├─ name: required, min 3, max 255
   ├─ description: required, min 10, max 1000
   ├─ version: required, max 50
   ├─ effectiveDate: required, ISO date
   └─ status: optional, enum [active, inactive, draft]

5. CONTROLLER
   frameworkController.createFramework()
   ├─ Generate new ID
   ├─ Add timestamps
   ├─ Call model to save data
   └─ Return 201 + created framework

6. MODEL
   dataStore.ts
   ├─ Get next ID
   ├─ Push to frameworks array
   └─ Return new framework

7. RESPONSE
   201 Created
   {
     "id": 3,
     "name": "NIST",
     "description": "...",
     "version": "1.1",
     "effectiveDate": "2024-01-01",
     "status": "active",
     "createdAt": "2024-01-15T10:30:00Z",
     "updatedAt": "2024-01-15T10:30:00Z"
   }
```

---

## Benefits of This Architecture

✅ **Separation of Concerns**
- Routes handle routing
- Validators handle validation
- Controllers handle business logic
- Models handle data

✅ **Testability**
- Each layer can be tested independently
- Mock dependencies easily

✅ **Maintainability**
- Clear structure
- Easy to find code
- Easy to modify

✅ **Scalability**
- Add new endpoints following same pattern
- Easy to add new features

✅ **Flexibility**
- Swap in-memory storage with database
- Add new middleware easily
- Change validation rules without touching controllers
