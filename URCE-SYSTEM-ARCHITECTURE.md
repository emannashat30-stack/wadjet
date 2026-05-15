# Unified Regulatory Compliance Engine (URCE)
## Comprehensive System Architecture & Implementation Guide

**Version**: 2.0  
**Date**: May 12, 2026  
**Target**: Egyptian Financial Sector (CBE-Licensed Institutions)  
**Project**: Smart ISMS Dashboard → Unified Regulatory Compliance Engine

---

## TABLE OF CONTENTS

1. [Executive Summary](#executive-summary)
2. [System Architecture](#system-architecture)
3. [Multi-Framework Compliance Model](#multi-framework-compliance-model)
4. [Cross-Framework Mapping (Crosswalk)](#cross-framework-mapping)
5. [Core Subsystems](#core-subsystems)
6. [Data Architecture](#data-architecture)
7. [API Specification](#api-specification)
8. [Integration Points](#integration-points)
9. [Security & Compliance](#security--compliance)
10. [Implementation Roadmap](#implementation-roadmap)

---

## EXECUTIVE SUMMARY

The Unified Regulatory Compliance Engine (URCE) transforms the existing Smart ISMS Dashboard into a sophisticated, multi-framework compliance management system specifically designed for Egyptian financial institutions regulated by the Central Bank of Egypt (CBE).

### Key Capabilities

**Framework Integration:**
- ✅ ISO/IEC 27001:2022 (International standard)
- ✅ CBE Cybersecurity Framework (Mandatory - Central Bank)
- ✅ Law No. 151/2020 - Egyptian Personal Data Protection Law (PDPL)
- ✅ Law No. 175/2018 - Anti-Cybercrime Law
- ✅ Law No. 194/2020 - Central Bank & Banking System Law
- ✅ 15+ Additional frameworks (NIST, SOC2, GDPR, etc.)

**Advanced Features:**
- Cross-framework control mapping (automatic compliance satisfaction)
- Regulatory-specific dashboards (DPO, CISO, Audit Officer)
- Real-time evidence collection from infrastructure
- Data sovereignty tracking & localization enforcement
- Intelligent gap analysis with regulatory violation alerts
- Automated compliance reporting

---

## SYSTEM ARCHITECTURE

### High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    USER INTERFACE LAYER                      │
│  ┌──────────────────┬──────────────────┬──────────────────┐ │
│  │  DPO Dashboard   │ CISO Dashboard   │ Audit Dashboard  │ │
│  │  (Law 151 Focus) │ (CBE Focus)      │ (Multi-View)     │ │
│  └──────────────────┴──────────────────┴──────────────────┘ │
│  ┌──────────────────┬──────────────────┬──────────────────┐ │
│  │  Control Matrix  │ Gap Analysis     │ Reports & Export │ │
│  │  Multi-Framework │ Reg Violations   │ Auto-Generation  │ │
│  └──────────────────┴──────────────────┴──────────────────┘ │
└────────┬──────────────────────────────────────────────────────┘
         │ REST API / GraphQL
┌────────▼──────────────────────────────────────────────────────┐
│                    API / BUSINESS LOGIC LAYER                 │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │  Framework   │  │  Compliance  │  │ Evidence         │   │
│  │  Manager     │  │  Engine      │  │ Automation       │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │  Crosswalk   │  │  Gap         │  │ Sovereignty      │   │
│  │  Mapper      │  │  Analyzer    │  │ Tracker          │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │  RBAC &      │  │  Audit       │  │ Notification     │   │
│  │  Workflow    │  │  Logger      │  │ Engine           │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
└────────┬──────────────────────────────────────────────────────┘
         │ Data Access Layer
┌────────▼──────────────────────────────────────────────────────┐
│                      DATA LAYER                               │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │  PostgreSQL Database                                   │ │
│  │  ├─ Frameworks & Controls Store                        │ │
│  │  ├─ Crosswalk Mappings                                │ │
│  │  ├─ Evidence Repository                                │ │
│  │  ├─ Compliance Status & History                        │ │
│  │  ├─ Risk & Gap Register                                │ │
│  │  ├─ Data Sovereignty Registry                          │ │
│  │  └─ Audit Trail                                        │ │
│  └─────────────────────────────────────────────────────────┘ │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │  Cache Layer (Redis)                                   │ │
│  │  ├─ Framework & Control Cache                          │ │
│  │  ├─ Crosswalk Lookup Cache                             │ │
│  │  └─ Dashboard Metrics Cache                            │ │
│  └─────────────────────────────────────────────────────────┘ │
└────────┬──────────────────────────────────────────────────────┘
         │ Integration Bus
┌────────▼──────────────────────────────────────────────────────┐
│              EXTERNAL INTEGRATIONS & STREAMS                  │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │ Active       │  │ SIEM         │  │ Cloud            │   │
│  │ Directory    │  │ (Sentinel/   │  │ APIs             │   │
│  │ (AD)         │  │  Splunk)     │  │ (Azure/AWS)      │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │ Database     │  │ Firewall     │  │ Compliance       │   │
│  │ Audit Logs   │  │ & IDS/IPS    │  │ Scanners         │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
└────────────────────────────────────────────────────────────────┘
```

### Core Architectural Principles

1. **Framework-Agnostic Design**: System can accommodate new frameworks without code changes
2. **Crosswalk-First Approach**: Controls mapped across frameworks reduce duplication
3. **Regulatory Specificity**: Egyptian laws given priority in dashboard and reporting
4. **Evidence Automation**: Real-time collection reduces manual assessment burden
5. **Data Sovereignty Enforcement**: All controls auditable for data localization
6. **Audit-Ready Architecture**: Every action traceable and documented

---

## MULTI-FRAMEWORK COMPLIANCE MODEL

### Supported Frameworks & Their Characteristics

#### Priority Tier 1: Egyptian Regulatory (Mandatory)

**1. CBE Cybersecurity Framework**
- **Issuing Body**: Central Bank of Egypt (CBE)
- **Applicability**: All licensed banks & financial institutions
- **Key Areas**: 
  - Operational resilience
  - System security
  - Incident management
  - Business continuity
- **Unique Requirements**:
  - Local data center requirements
  - CBE reporting obligations
  - Quarterly risk assessments

**2. Law No. 151/2020 - Personal Data Protection Law (PDPL)**
- **Issuing Body**: Egyptian Government
- **Applicability**: All entities processing personal data of Egyptian residents
- **Key Areas**:
  - Data subject rights
  - Processing lawfulness
  - Data protection impact assessments
  - Cross-border transfer restrictions
  - Breach notification (72 hours)
- **Unique Requirements**:
  - Designation of Data Protection Officer (DPO)
  - Data Processing Agreements (DPA)
  - Privacy by Design implementation
  - Limited cross-border transfers (subject to adequacy assessments)

**3. Law No. 175/2018 - Anti-Cybercrime Law**
- **Issuing Body**: Egyptian Government
- **Applicability**: All organizations handling electronic data
- **Key Areas**:
  - Digital evidence preservation
  - Incident reporting obligations
  - Provider liability
  - Law enforcement cooperation
- **Unique Requirements**:
  - Log retention (1-3 years per article)
  - Immediate incident notification to authorities
  - Forensic readiness
  - Staff training on cybercrime obligations

**4. Law No. 194/2020 - Central Bank & Banking System Law**
- **Issuing Body**: Egyptian Parliament
- **Applicability**: Licensed financial institutions
- **Key Areas**:
  - Operational resilience
  - Data sovereignty
  - Business continuity
  - Cross-border data transfer restrictions
- **Unique Requirements**:
  - Core banking systems must reside in Egypt
  - Backup systems can be regional (MENA)
  - No customer data outside MENA region
  - Quarterly resilience reporting to CBE

#### Priority Tier 2: International Standards

**ISO/IEC 27001:2022**
- Foundation for ISMS
- Maps to CBE & Law 151 requirements
- 14 clauses with detailed controls

**NIST Cybersecurity Framework, PCI DSS, SOC2**
- Industry best practices
- Maps to Egyptian law requirements

---

## CROSS-FRAMEWORK MAPPING (CROSSWALK)

### Crosswalk Concept

A crosswalk is a **mapping matrix** that shows how one technical control (implementation) satisfies requirements across multiple frameworks and laws.

### Example: Multi-Factor Authentication (MFA)

```
CONTROL: Multi-Factor Authentication Implementation

┌─────────────────────────────────────────────────────────────┐
│ SATISFIES ACROSS FRAMEWORKS:                                │
├─────────────────────────────────────────────────────────────┤
│ ISO 27001:2022                                              │
│  ├─ A.9.2.1: User registration and access provisioning     │
│  ├─ A.9.4.3: Password management                           │
│  └─ A.9.4.4: Use of privileged access rights               │
│                                                              │
│ CBE Cybersecurity Framework                                 │
│  ├─ ID.6.1: Strong authentication mechanisms               │
│  ├─ ID.6.3: Privileged user access control                 │
│  └─ RS.5.2: Incident response team activated               │
│                                                              │
│ Law No. 151/2020 (PDPL)                                    │
│  ├─ Article 23: Security measures for personal data        │
│  └─ Article 26: System access control                      │
│                                                              │
│ PCI DSS v4.0.1                                             │
│  ├─ Requirement 8.3: Implement strong authentication       │
│  └─ Requirement 8.5: Account access management             │
│                                                              │
│ NIST CSF 2.0                                               │
│  ├─ PR.AC-1: Physical and logical access controls          │
│  └─ PR.AC-7: Access is managed                             │
│                                                              │
│ LAW 175/2018 (Cybercrime)                                  │
│  └─ Article 5: System integrity & confidentiality          │
└─────────────────────────────────────────────────────────────┘

IMPLEMENTATION EVIDENCE:
- Azure AD/Okta MFA configuration
- Compliance coverage: 78% of regulations
- Last verified: 2026-05-12
- Evidence artifacts: 12 supporting documents
```

### Crosswalk Benefits

1. **Compliance Multiplication**: 1 control → 6+ frameworks automatically satisfied
2. **Audit Efficiency**: Single evidence artifact satisfies multiple auditors
3. **Cost Optimization**: Reduces redundant implementation costs
4. **Regulatory Alignment**: Prevents conflicting requirements
5. **Gap Identification**: Shows where frameworks have different requirements

### Core Crosswalk Mappings for URCE

| Control | ISO 27001 | CBE | Law 151 | Law 175 | Law 194 | PCI DSS | NIST CSF |
|---------|-----------|-----|---------|---------|---------|---------|----------|
| **Access Control** | A.9.2-9.4 | ID.6 | Art.23 | Art.5 | Sec.3 | Req.7-8 | PR.AC |
| **Encryption** | A.10.1 | ID.3 | Art.23 | Art.2 | Sec.4 | Req.3 | PR.DS-1 |
| **Audit Logging** | A.12.4 | RS.5 | Art.25 | Art.2 | Sec.5 | Req.10 | DE.CM |
| **Incident Response** | A.16 | RS | Art.21 | Art.8 | Sec.6 | Req.12 | RS |
| **Data Backup** | A.12.3 | PR.IP | Art.24 | Art.3 | Sec.7 | Req.2 | PR.IP-4 |
| **Vendor Management** | A.14.1 | PR.IP-2 | Art.28 | Art.4 | Sec.8 | Req.12 | PR.CA |
| **DPA & Contracts** | A.14 | PR.AC-4 | Art.28-30 | Art.6 | Sec.9 | Req.12 | PR.CA-1 |
| **Data Residency** | A.8 | PR.AC-5 | Art.37 | Art.5 | Art.56 | Req.3 | PR.DS-6 |

---

## CORE SUBSYSTEMS

### 1. Framework Management Engine

**Purpose**: Manage framework versions, artifacts, and regulatory metadata

**Key Components**:

```typescript
interface FrameworkDefinition {
  id: string;
  name: string;                    // "Law No. 151/2020"
  shortCode: string;               // "LAW151"
  version: string;                 // "2020" or "2022"
  type: "legal" | "standard" | "mandate";
  issuingBody: string;             // "Egyptian Government"
  applicability: string[];         // ["Financial Sector", "Data Controllers"]
  effectiveDate: Date;
  sunsetDate?: Date;               // When framework expires
  
  // Egyptian-specific metadata
  egyptianJurisdiction: boolean;
  cbeLicenseApplicable: boolean;   // Required for CBE-licensed entities
  mandatoryComplianceLevel: number; // 1 (highest) - 5 (lowest)
  
  // Regulatory relationships
  supersedes: string[];            // Framework IDs it replaces
  coexistsWith: string[];          // Can exist alongside
  conflictsWith: string[];         // Conflicting requirements
  
  // Documentation
  legalTextUrl: string;
  regulatoryGuidance: string[];
  lastUpdatedAt: Date;
  owner: string;                   // Assigned DPO or CISO
}

interface ControlRequirement {
  id: string;
  frameworkId: string;
  controlCode: string;             // "LAW151-ART.23.1"
  title: string;                   // "Data Security Measures"
  description: string;
  requirement: string;             // Full text from law
  criticality: "critical" | "high" | "medium" | "low";
  
  // Regulatory specifics
  egyptianLawArticle?: string;     // "Article 23"
  cbeGuidance?: string;            // Reference to CBE circular
  legalPenalty?: string;           // Consequences of non-compliance
  
  // Implementation guidance
  implementationGuidance: string[];
  acceptedEvidenceTypes: string[]; // e.g., ["audit log", "certificate", "policy"]
  
  // Cross-framework references
  relatedControls: {
    frameworkId: string;
    controlCode: string;
    alignmentScore: number;        // 0-100% how well they align
  }[];
}
```

### 2. Crosswalk Mapping Engine

**Purpose**: Maintain and execute cross-framework control mappings

**Key Components**:

```typescript
interface ControlCrosswalk {
  id: string;
  name: string;                    // "Multi-Factor Authentication"
  description: string;
  
  // Primary implementation
  primaryControl: {
    frameworkId: string;
    controlCode: string;
  };
  
  // Mapped controls across frameworks
  mappedControls: {
    frameworkId: string;
    controlCode: string;
    requirementId: string;
    alignmentScore: number;        // 0-100%
    gapDescription?: string;       // If not 100% aligned
  }[];
  
  // Evidence specification
  evidenceTemplate: {
    artifacts: string[];           // e.g., "Azure AD MFA Config"
    testProcedures: string[];      // How to verify compliance
    acceptanceCriteria: string[];  // What constitutes "compliant"
    reviewCycle: "quarterly" | "semi-annual" | "annual";
  };
  
  // Compliance status
  status: "compliant" | "partial" | "non_compliant" | "not_applicable";
  coveragePercentage: number;      // % of mapped requirements satisfied
  lastAssessedAt: Date;
  nextDueDate: Date;
  
  // Regulatory impact
  regulatoryImpact: {
    frameworkId: string;
    severity: "critical" | "high" | "medium";
    egyptianLawViolation?: string; // If non-compliance violates Egyptian law
  }[];
}

interface CrosswalkMappingResult {
  controlCode: string;
  complianceFrameworks: {
    frameworkId: string;
    satisfiedRequirements: string[];
    unsatisfiedRequirements: string[];
    overallAlignment: number;      // 0-100%
  }[];
  
  // Gap analysis
  gaps: {
    frameworkId: string;
    requirement: string;
    reason: string;                // Why not satisfied
    remediation: string;           // How to address
    timelineWeeks: number;
    estimatedCost?: number;
  }[];
  
  // Regulatory compliance status
  egyptianComplianceStatus: "compliant" | "at-risk" | "non-compliant";
  cbeComplianceStatus: "compliant" | "at-risk" | "non-compliant";
}
```

### 3. Evidence Automation Engine

**Purpose**: Collect and validate evidence from infrastructure

**Key Components**:

```typescript
interface EvidenceSource {
  id: string;
  type: "active-directory" | "siem" | "cloud-api" | "database" | "application" | "manual";
  name: string;                    // "Azure AD MFA Logs"
  
  // Connection details
  connectionDetails: {
    apiEndpoint?: string;
    authentication: "oauth2" | "api-key" | "service-principal";
    credentials?: {
      encrypted: boolean;
      keyVaultReference?: string;
    };
  };
  
  // Query configuration
  queryConfig: {
    query: string;                 // SQL or API query
    extractFields: string[];
    transformations: string[];
    frequency: "real-time" | "hourly" | "daily" | "weekly";
  };
  
  // Mapping to controls
  mapsTo: {
    crosswalkId: string;
    evidenceFieldMappings: {
      sourceField: string;
      controlRequirement: string;
    }[];
  }[];
}

interface EvidenceCollection {
  id: string;
  crosswalkId: string;
  collectionDate: Date;
  evidenceSources: string[];       // Source IDs
  
  // Raw evidence data
  rawEvidence: {
    source: string;
    data: Record<string, any>;
    timestamp: Date;
  }[];
  
  // Processed & validated
  validatedEvidence: {
    requirement: string;
    supportingArtifact: string;
    confidence: number;            // 0-100% confidence this satisfies requirement
    expiryDate?: Date;             // When evidence becomes stale
  }[];
  
  // Compliance determination
  complianceDetermination: {
    isCompliant: boolean;
    evidenceQuality: "strong" | "adequate" | "weak";
    nextReviewDate: Date;
  };
}

// Real-time connectors
interface RealTimeEvidenceStream {
  sources: {
    azureAD: AzureADConnector;
    sentinel: SentinelConnector;
    splunk: SplunkConnector;
    awsCloudtrail: CloudtrailConnector;
    databaseAudit: DatabaseAuditConnector;
  };
  
  aggregator: {
    ingestEvent: (event: any) => void;
    correlateWithControls: () => GapAlert[];
    updateComplianceStatus: () => void;
  };
}
```

### 4. Data Sovereignty Tracker

**Purpose**: Enforce and track data residency requirements per Egyptian laws

**Key Components**:

```typescript
interface DataSovereigntyPolicy {
  id: string;
  name: string;
  
  // Legal basis
  legalBasis: {
    law: "LAW151" | "LAW194" | "CBE";
    articles: string[];            // e.g., ["Article 37", "Article 56"]
    requirement: string;           // Full text of requirement
  };
  
  // Data classification
  appliesToDataTypes: {
    dataType: string;              // "personal_data", "financial_data", etc.
    sensitivityLevel: "public" | "internal" | "confidential" | "secret";
  }[];
  
  // Residency requirements
  residencyRequirements: {
    allowedRegions: string[];       // e.g., ["Egypt", "MENA"]
    prohibitedRegions: string[];    // e.g., ["US", "China"]
    requirementType: "must" | "should" | "cannot";
  };
  
  // Exceptions & approvals
  exceptions: {
    dataType: string;
    region: string;
    approvalDate: Date;
    approvalBy: string;            // DPO/CISO
    reason: string;
    expiryDate: Date;
  }[];
}

interface DataLocationRegistry {
  id: string;
  dataType: string;
  location: {
    region: string;                // "Egypt", "MENA", etc.
    dataCenter: string;
    provider: string;              // "Azure", "AWS", "On-premises"
  };
  
  // Copies & replicas
  replicas: {
    region: string;
    purpose: "backup" | "failover" | "cache" | "archive";
    encryptionKey: string;         // Where key is stored
    complianceStatus: "compliant" | "violation";
  }[];
  
  // Audit trail
  movements: {
    from: string;
    to: string;
    date: Date;
    reason: string;
    approvedBy: string;
  }[];
  
  // Compliance check
  complianceStatus: {
    isCompliant: boolean;
    violations: {
      law: string;
      article: string;
      reason: string;
      remediation: string;
    }[];
    lastCheckedAt: Date;
  };
}
```

### 5. Gap Analysis & Alert Engine

**Purpose**: Detect compliance gaps and regulatory violations

**Key Components**:

```typescript
interface GapAlert {
  id: string;
  type: "critical" | "high" | "medium" | "low";
  
  // What failed
  failureDetails: {
    control: string;               // Control code
    requirement: string;
    reason: string;
  };
  
  // Which regulations violated
  regulatoryViolations: {
    framework: string;
    law?: string;
    article?: string;
    violationSeverity: "criminal" | "administrative" | "civil";
    potentialPenalty?: string;
  }[];
  
  // Remediation
  remediationPlan: {
    steps: string[];
    owner: string;
    dueDate: Date;
    estimatedEffort: string;       // "1 week", "2 weeks", etc.
    estimatedCost?: number;
  };
  
  // Escalation
  escalationPath: {
    notifyRoles: string[];         // "CISO", "DPO", "CEO"
    urgency: "immediate" | "24hrs" | "1week" | "ongoing";
  };
  
  // Tracking
  createdAt: Date;
  resolvedAt?: Date;
  status: "open" | "in-progress" | "resolved" | "accepted-risk";
}

interface ComplianceGapAnalysis {
  frameworkId: string;
  analysisDate: Date;
  
  // Gap summary
  totalControls: number;
  compliantControls: number;
  gappedControls: number;
  notApplicableControls: number;
  
  // Detailed gaps
  gaps: {
    controlCode: string;
    gapDescription: string;
    rootCause: string;
    
    // Egyptian law impact
    egyptianLawImpact: {
      law: string;
      article: string;
      violationType: "critical" | "significant" | "minor";
      consequences: string;
    };
    
    // Remediation
    remediationPath: {
      steps: string[];
      timeline: string;
      owner: string;
      priority: number;
    };
  }[];
  
  // Overall status
  compliancePercentage: number;
  targetDate: Date;
  risks: string[];
}
```

---

## DATA ARCHITECTURE

### Relational Database Schema

```sql
-- ============================================================================
-- FRAMEWORK & CONTROL MANAGEMENT
-- ============================================================================

-- Core framework definitions
CREATE TABLE frameworks (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,                    -- "Law No. 151/2020"
  short_code VARCHAR(20) UNIQUE NOT NULL,        -- "LAW151"
  version VARCHAR(50),
  type ENUM('legal', 'standard', 'mandate') NOT NULL,
  issuing_body VARCHAR(255),
  description TEXT,
  
  -- Egyptian-specific
  egyptian_jurisdiction BOOLEAN DEFAULT false,
  cbe_license_applicable BOOLEAN DEFAULT false,
  mandatory_compliance_level INT DEFAULT 5,      -- 1 (highest) to 5 (lowest)
  
  -- Lifecycle
  effective_date TIMESTAMP,
  sunset_date TIMESTAMP,
  is_active BOOLEAN DEFAULT true,
  
  -- Audit
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_by_user_id UUID,
  
  INDEX idx_short_code (short_code),
  INDEX idx_type (type),
  INDEX idx_egyptian_jurisdiction (egyptian_jurisdiction)
);

-- Framework relationships (supersedes, coexists, conflicts)
CREATE TABLE framework_relationships (
  id SERIAL PRIMARY KEY,
  from_framework_id INT NOT NULL REFERENCES frameworks(id),
  to_framework_id INT NOT NULL REFERENCES frameworks(id),
  relationship_type ENUM('supersedes', 'coexists', 'conflicts') NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Control requirements within frameworks
CREATE TABLE control_requirements (
  id SERIAL PRIMARY KEY,
  framework_id INT NOT NULL REFERENCES frameworks(id),
  control_code VARCHAR(50) NOT NULL UNIQUE,     -- "LAW151-ART.23.1"
  title VARCHAR(255) NOT NULL,
  description TEXT,
  requirement_text TEXT NOT NULL,               -- Full legal text
  
  -- Regulatory specifics
  egyptian_law_article VARCHAR(100),
  cbe_guidance VARCHAR(255),
  legal_penalty TEXT,
  
  -- Severity
  criticality ENUM('critical', 'high', 'medium', 'low') DEFAULT 'medium',
  
  -- Implementation
  implementation_guidance TEXT,
  accepted_evidence_types TEXT[],              -- JSON array
  
  -- Audit
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_framework (framework_id),
  INDEX idx_control_code (control_code),
  UNIQUE(framework_id, control_code)
);

-- ============================================================================
-- CROSSWALK MAPPING
-- ============================================================================

-- Control implementation crosswalks
CREATE TABLE control_crosswalks (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,                   -- "Multi-Factor Authentication"
  description TEXT,
  
  -- Primary control
  primary_framework_id INT NOT NULL REFERENCES frameworks(id),
  primary_control_code VARCHAR(50) NOT NULL,
  
  -- Implementation details
  implementation_description TEXT,
  test_procedure TEXT,
  acceptance_criteria TEXT,
  
  -- Review cycle
  review_cycle ENUM('quarterly', 'semi-annual', 'annual') DEFAULT 'annual',
  
  -- Compliance status
  status ENUM('compliant', 'partial', 'non_compliant', 'not_applicable'),
  coverage_percentage INT DEFAULT 0,
  last_assessed_at TIMESTAMP,
  next_due_date TIMESTAMP,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_coverage_percentage (coverage_percentage),
  INDEX idx_status (status)
);

-- Mapped controls within crosswalks
CREATE TABLE crosswalk_mapped_controls (
  id SERIAL PRIMARY KEY,
  crosswalk_id INT NOT NULL REFERENCES control_crosswalks(id) ON DELETE CASCADE,
  framework_id INT NOT NULL REFERENCES frameworks(id),
  control_code VARCHAR(50) NOT NULL,
  
  -- Alignment
  alignment_score INT DEFAULT 0,                -- 0-100%
  gap_description TEXT,
  
  -- Regulatory impact
  regulatory_impact_severity ENUM('critical', 'high', 'medium', 'low'),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  FOREIGN KEY (framework_id, control_code) 
    REFERENCES control_requirements(framework_id, control_code),
  UNIQUE(crosswalk_id, framework_id, control_code),
  INDEX idx_crosswalk (crosswalk_id),
  INDEX idx_alignment_score (alignment_score)
);

-- ============================================================================
-- EVIDENCE COLLECTION & AUTOMATION
-- ============================================================================

-- Evidence sources (AD, SIEM, Cloud APIs)
CREATE TABLE evidence_sources (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,                   -- "Azure AD MFA Logs"
  type ENUM('active-directory', 'siem', 'cloud-api', 'database', 'application', 'manual'),
  
  -- Connection
  api_endpoint VARCHAR(500),
  authentication_type ENUM('oauth2', 'api-key', 'service-principal'),
  connection_status ENUM('active', 'inactive', 'error'),
  
  -- Query
  query_template TEXT,
  extract_fields TEXT[],                        -- JSON array
  transformation_logic TEXT,
  
  -- Frequency
  collection_frequency ENUM('real-time', 'hourly', 'daily', 'weekly'),
  last_collection_at TIMESTAMP,
  next_collection_at TIMESTAMP,
  
  -- Error tracking
  last_error TEXT,
  error_count INT DEFAULT 0,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_type (type),
  INDEX idx_connection_status (connection_status)
);

-- Mapping of evidence sources to controls
CREATE TABLE evidence_source_mapping (
  id SERIAL PRIMARY KEY,
  evidence_source_id INT NOT NULL REFERENCES evidence_sources(id),
  crosswalk_id INT NOT NULL REFERENCES control_crosswalks(id),
  
  -- Field mapping
  field_mappings JSON NOT NULL,                 -- {source_field: requirement}
  confidence_threshold INT DEFAULT 70,          -- 0-100%
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  UNIQUE(evidence_source_id, crosswalk_id)
);

-- Collected evidence records
CREATE TABLE evidence_collections (
  id SERIAL PRIMARY KEY,
  crosswalk_id INT NOT NULL REFERENCES control_crosswalks(id),
  collection_date TIMESTAMP,
  
  -- Evidence data
  raw_evidence JSONB,
  validated_evidence JSONB,
  
  -- Compliance determination
  is_compliant BOOLEAN,
  evidence_quality ENUM('strong', 'adequate', 'weak') DEFAULT 'adequate',
  confidence INT DEFAULT 0,                     -- 0-100%
  expiry_date TIMESTAMP,
  
  -- Audit
  collected_by_source_id INT REFERENCES evidence_sources(id),
  next_review_date TIMESTAMP,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_crosswalk (crosswalk_id),
  INDEX idx_collection_date (collection_date),
  INDEX idx_is_compliant (is_compliant)
);

-- ============================================================================
-- DATA SOVEREIGNTY & LOCALIZATION
-- ============================================================================

-- Data sovereignty policies
CREATE TABLE data_sovereignty_policies (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  
  -- Legal basis
  legal_basis_law ENUM('LAW151', 'LAW194', 'CBE'),
  legal_basis_articles TEXT[],
  legal_basis_text TEXT,
  
  -- Applicability
  data_types TEXT[],                            -- JSON array
  sensitivity_levels TEXT[],                    -- JSON array
  
  -- Residency requirements
  allowed_regions TEXT[],                       -- ["Egypt", "MENA"]
  prohibited_regions TEXT[],                    -- ["US", "China"]
  requirement_type ENUM('must', 'should', 'cannot'),
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_legal_basis_law (legal_basis_law)
);

-- Data location registry
CREATE TABLE data_location_registry (
  id SERIAL PRIMARY KEY,
  data_type VARCHAR(100) NOT NULL,
  region VARCHAR(50) NOT NULL,
  data_center VARCHAR(255),
  provider VARCHAR(100),                        -- "Azure", "AWS", "On-premises"
  
  -- Replication details
  replica_purpose ENUM('backup', 'failover', 'cache', 'archive'),
  replica_encryption_key_id UUID,
  
  -- Compliance
  compliance_status ENUM('compliant', 'violation') DEFAULT 'compliant',
  last_checked_at TIMESTAMP,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_data_type (data_type),
  INDEX idx_region (region),
  INDEX idx_compliance_status (compliance_status)
);

-- Data movement audit trail
CREATE TABLE data_movements (
  id SERIAL PRIMARY KEY,
  data_location_registry_id INT NOT NULL REFERENCES data_location_registry(id),
  from_region VARCHAR(50),
  to_region VARCHAR(50),
  movement_date TIMESTAMP NOT NULL,
  reason VARCHAR(500),
  approved_by_user_id UUID,
  approval_date TIMESTAMP,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_movement_date (movement_date),
  INDEX idx_data_location (data_location_registry_id)
);

-- ============================================================================
-- GAP ANALYSIS & ALERTS
-- ============================================================================

-- Compliance gaps
CREATE TABLE compliance_gaps (
  id SERIAL PRIMARY KEY,
  crosswalk_id INT NOT NULL REFERENCES control_crosswalks(id),
  framework_id INT NOT NULL REFERENCES frameworks(id),
  
  -- Gap details
  gap_description TEXT NOT NULL,
  root_cause TEXT,
  
  -- Egyptian law impact
  egyptian_law VARCHAR(50),
  egyptian_law_article VARCHAR(100),
  violation_type ENUM('critical', 'significant', 'minor') DEFAULT 'minor',
  violation_consequences TEXT,
  
  -- Remediation
  remediation_steps TEXT[],                     -- JSON array
  remediation_timeline VARCHAR(100),
  remediation_owner_user_id UUID,
  remediation_priority INT,
  
  -- Status
  status ENUM('open', 'in-progress', 'resolved', 'accepted-risk') DEFAULT 'open',
  resolved_at TIMESTAMP,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_status (status),
  INDEX idx_framework (framework_id),
  INDEX idx_created_at (created_at)
);

-- Gap alerts for immediate attention
CREATE TABLE gap_alerts (
  id SERIAL PRIMARY KEY,
  compliance_gap_id INT NOT NULL REFERENCES compliance_gaps(id),
  
  -- Alert details
  alert_type ENUM('critical', 'high', 'medium', 'low'),
  alert_message TEXT NOT NULL,
  
  -- Egyptian regulatory violations
  egyptian_law_violations TEXT[],               -- JSON array
  
  -- Escalation
  notify_roles TEXT[],                          -- ["CISO", "DPO", "CEO"]
  urgency ENUM('immediate', '24hrs', '1week', 'ongoing'),
  
  -- Tracking
  acknowledged BOOLEAN DEFAULT false,
  acknowledged_by_user_id UUID,
  acknowledged_at TIMESTAMP,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_alert_type (alert_type),
  INDEX idx_urgency (urgency),
  INDEX idx_acknowledged (acknowledged)
);

-- ============================================================================
-- AUDITING & COMPLIANCE REPORTING
-- ============================================================================

-- Compliance assessment results
CREATE TABLE compliance_assessments (
  id SERIAL PRIMARY KEY,
  framework_id INT NOT NULL REFERENCES frameworks(id),
  assessment_date TIMESTAMP NOT NULL,
  
  -- Assessment metrics
  total_controls INT,
  compliant_controls INT,
  partial_controls INT,
  non_compliant_controls INT,
  not_applicable_controls INT,
  
  -- Overall status
  compliance_percentage INT,
  assessment_status ENUM('passed', 'conditional', 'failed'),
  
  -- Audit info
  assessed_by_user_id UUID,
  assessment_notes TEXT,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_framework (framework_id),
  INDEX idx_assessment_date (assessment_date),
  INDEX idx_compliance_percentage (compliance_percentage)
);

-- Audit trail for all changes
CREATE TABLE audit_log (
  id SERIAL PRIMARY KEY,
  entity_type VARCHAR(100) NOT NULL,            -- "crosswalk", "gap", "evidence"
  entity_id INT,
  action VARCHAR(50) NOT NULL,                  -- "created", "updated", "deleted"
  
  -- User & timestamp
  user_id UUID,
  user_role VARCHAR(50),
  change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  
  -- Change details
  changes JSONB,                                -- What changed
  reason TEXT,
  
  -- Regulatory context
  regulatory_impact BOOLEAN DEFAULT false,
  regulatory_impact_description TEXT,
  
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  INDEX idx_entity (entity_type, entity_id),
  INDEX idx_timestamp (change_timestamp),
  INDEX idx_user (user_id),
  INDEX idx_regulatory_impact (regulatory_impact)
);
```

---

## API SPECIFICATION

### Core REST Endpoints

#### Framework Management

```
GET    /api/frameworks                          # List all frameworks
POST   /api/frameworks                          # Create new framework
GET    /api/frameworks/:id                      # Get framework details
PATCH  /api/frameworks/:id                      # Update framework

GET    /api/frameworks/:id/controls             # Get controls in framework
GET    /api/frameworks/:id/compliance-status    # Compliance metrics
GET    /api/frameworks/:id/gaps                 # Outstanding gaps
```

#### Control Crosswalks

```
GET    /api/crosswalks                          # List all crosswalks
POST   /api/crosswalks                          # Create new crosswalk
GET    /api/crosswalks/:id                      # Get crosswalk details
GET    /api/crosswalks/:id/mapped-controls      # View mappings
GET    /api/crosswalks/:id/coverage             # Compliance coverage %

PATCH  /api/crosswalks/:id/status               # Update compliance status
POST   /api/crosswalks/:id/evidence             # Submit evidence
GET    /api/crosswalks/:id/evidence-history     # Evidence audit trail
```

#### Gap Analysis

```
GET    /api/gaps                                # List all gaps
GET    /api/gaps?framework=LAW151               # Filter by framework
GET    /api/gaps?severity=critical              # Filter by severity

POST   /api/gaps/:id/remediation                # Start remediation
PATCH  /api/gaps/:id/status                     # Update gap status
GET    /api/gaps/:id/regulatory-impact          # View regulations violated

# Alerts
GET    /api/alerts                              # Active alerts
GET    /api/alerts?urgency=immediate            # Critical alerts
PATCH  /api/alerts/:id/acknowledge              # Acknowledge alert
```

#### Data Sovereignty

```
GET    /api/data-sovereignty/policies           # List policies
GET    /api/data-sovereignty/registry           # Data location registry
GET    /api/data-sovereignty/registry/:id       # Specific data type location

# Compliance check
GET    /api/data-sovereignty/compliance-status  # Overall data residency compliance
POST   /api/data-sovereignty/validate           # Validate location against laws
GET    /api/data-sovereignty/violations         # Find localization violations

# Audit trail
GET    /api/data-sovereignty/movement-history   # Data movement audit
```

#### Evidence Automation

```
GET    /api/evidence-sources                    # Connected sources
POST   /api/evidence-sources                    # Add new source
GET    /api/evidence-sources/:id/status         # Source status
POST   /api/evidence-sources/:id/test           # Test connection

# Automatic collection
POST   /api/evidence-sources/:id/collect        # Manual trigger
GET    /api/evidence-collections                # Evidence history
GET    /api/evidence-collections?crosswalk=:id  # Evidence for control

# Stream events
GET    /api/evidence/events (WebSocket)         # Real-time evidence events
```

#### Compliance Reporting

```
GET    /api/reports/compliance-summary          # Overall compliance status
GET    /api/reports/framework-status/:id        # Specific framework status
GET    /api/reports/gap-analysis                # Complete gap report

# Egyptian-specific reports
GET    /api/reports/dpo-report                  # Law 151 compliance
GET    /api/reports/cbe-report                  # CBE framework status
GET    /api/reports/cybercrime-readiness        # Law 175 incident readiness

# Export
POST   /api/reports/:id/export?format=pdf       # Generate PDF report
POST   /api/reports/:id/export?format=excel     # Generate Excel workbook
```

---

## INTEGRATION POINTS

### 1. Active Directory Integration

**Purpose**: Real-time access control evidence

**Data Collected**:
- MFA enrollment & usage
- Privileged account activities
- Account lockouts & failed login attempts
- Group membership changes

**Evidence Maps To**:
- ISO 27001: A.9.2-9.4 (Access Control)
- Law 151: Article 23 (Data Security)
- CBE: ID.6 (Strong Authentication)

### 2. SIEM Integration (Sentinel/Splunk)

**Purpose**: Security event logging & audit evidence

**Data Collected**:
- Security events (logins, privilege escalation)
- Data access patterns
- Vulnerability scans
- Incident logs

**Evidence Maps To**:
- Law 175: Article 2 (System Logging)
- ISO 27001: A.12.4 (Audit Logging)
- CBE: RS.5 (Event Detection)

### 3. Cloud API Integration (Azure/AWS)

**Purpose**: Infrastructure compliance verification

**Data Collected**:
- Data location/residency
- Encryption key management
- Backup configurations
- IAM policies
- Network security

**Evidence Maps To**:
- Law 151: Article 37 (Data Residency)
- Law 194: Articles 55-56 (Data Sovereignty)
- ISO 27001: A.8 (Cryptography)

### 4. Database Audit Logs

**Purpose**: Data access & modification audit trail

**Data Collected**:
- User queries & changes
- Data exports
- Privilege grants
- Failed access attempts

**Evidence Maps To**:
- Law 175: Article 3 (Evidence Preservation)
- ISO 27001: A.12.4.1 (User Activity Logging)
- Law 151: Article 25 (Data Processing Records)

---

## SECURITY & COMPLIANCE

### Principles

1. **Least Privilege**: Users only see frameworks/controls relevant to their role
2. **Audit Everything**: All changes logged with user, timestamp, reason
3. **Encryption**: Data in transit (TLS 1.3) and at rest (AES-256)
4. **Regulatory Compliance**: System itself audited against URCE standards

### Role-Based Access Control (RBAC)

```
ROLE: Data Protection Officer (DPO)
├─ Primary Focus: Law No. 151/2020 (PDPL)
├─ Visible Frameworks: Law 151, ISO 27001, GDPR
├─ Permissions:
│  ├─ View: All data protection controls & evidence
│  ├─ Approve: Evidence submissions
│  ├─ Create: Data Protection Impact Assessments
│  ├─ Report: Generate PDPL compliance reports
│  └─ Alert: Receive breach notifications
│
ROLE: Chief Information Security Officer (CISO)
├─ Primary Focus: CBE & All Cybersecurity Frameworks
├─ Visible Frameworks: All frameworks
├─ Permissions:
│  ├─ View: All controls & compliance status
│  ├─ Manage: Gap remediation & escalations
│  ├─ Approve: Crosswalk implementations
│  ├─ Report: Generate CBE regulatory reports
│  └─ Incident: Incident response workflow
│
ROLE: Compliance Manager
├─ Primary Focus: Assessment & Evidence Collection
├─ Visible Frameworks: Assigned frameworks
├─ Permissions:
│  ├─ View: Assigned controls & evidence
│  ├─ Submit: Evidence for review
│  ├─ Collect: Automated evidence from sources
│  └─ Report: Status updates & dashboards
│
ROLE: Audit Officer
├─ Primary Focus: Independent Verification
├─ Visible Frameworks: All frameworks (read-only)
├─ Permissions:
│  ├─ View: All compliance data
│  ├─ Verify: Evidence & assessment results
│  ├─ Report: Generate audit reports
│  └─ Alert: Escalate findings to management
```

---

## IMPLEMENTATION ROADMAP

### Phase 1: Foundation (Months 1-2)
**Objective**: Build core engine & migrate existing data

**Deliverables**:
- [ ] Database schema implementation
- [ ] Framework & control migration
- [ ] Basic crosswalk mapping engine
- [ ] Gap analysis algorithm
- [ ] API endpoints (80% of spec)

**Resources**: 
- 2 Backend Engineers
- 1 Database Architect
- 1 QA Engineer

**Cost**: ~EGP 250,000

### Phase 2: Evidence Automation (Months 2-3)
**Objective**: Real-time evidence collection from infrastructure

**Deliverables**:
- [ ] Active Directory connector
- [ ] SIEM integration (Sentinel/Splunk)
- [ ] Cloud API adapters (Azure/AWS)
- [ ] Evidence validation logic
- [ ] WebSocket streaming for real-time events

**Resources**:
- 2 Backend Engineers (integration specialty)
- 1 Infrastructure Engineer
- 1 QA Engineer

**Cost**: ~EGP 300,000

### Phase 3: DPO & CISO Dashboards (Months 3-4)
**Objective**: Role-specific UI for Egyptian law compliance

**Deliverables**:
- [ ] DPO Dashboard (Law 151 focus)
- [ ] CISO Dashboard (CBE focus)
- [ ] Compliance scorecard redesign
- [ ] Drill-down reporting
- [ ] Export & alerting system

**Resources**:
- 2 Frontend Engineers
- 1 UX/UI Designer
- 1 QA Engineer

**Cost**: ~EGP 280,000

### Phase 4: Data Sovereignty & Regulatory Reporting (Months 4-5)
**Objective**: Enforce Egyptian data residency laws

**Deliverables**:
- [ ] Data location registry
- [ ] Sovereignty policy engine
- [ ] Movement audit trail
- [ ] Automated compliance checking
- [ ] Regulatory report generation (CBE, DPA, Law 175)

**Resources**:
- 1 Backend Engineer
- 1 Frontend Engineer
- 1 Legal/Compliance Consultant
- 1 QA Engineer

**Cost**: ~EGP 220,000

### Phase 5: Advanced Analytics & Optimization (Months 5-6)
**Objective**: Predictive analytics & performance tuning

**Deliverables**:
- [ ] Machine learning for gap prediction
- [ ] Compliance trend analysis
- [ ] Performance optimization (caching, indexing)
- [ ] API rate limiting & throttling
- [ ] Load testing & capacity planning

**Resources**:
- 1 Data Scientist
- 1 Backend Engineer
- 1 DevOps Engineer

**Cost**: ~EGP 200,000

### Total Investment: ~EGP 1,250,000 (6 months)

---

## SUCCESS METRICS

### System KPIs

| Metric | Target | Measurement |
|--------|--------|-------------|
| **Compliance Coverage** | >95% | % of controls with evidence |
| **Evidence Automation** | >70% | % of evidence auto-collected |
| **Gap Detection Time** | <1 hour | Time from failure to alert |
| **Dashboard Load Time** | <2 seconds | Frontend performance |
| **API Response Time** | <500ms | Backend latency |
| **System Uptime** | 99.9% | Availability SLA |

### Business KPIs

| Metric | Target | Benefit |
|--------|--------|---------|
| **Compliance Cost Reduction** | 40% | Automation of manual tasks |
| **Audit Preparation Time** | 60% reduction | Real-time evidence ready |
| **Gap Resolution Time** | 50% faster | Better prioritization |
| **Regulatory Violations** | Zero critical | Proactive monitoring |
| **Audit Findings** | 70% reduction | Compliance improvement |

---

## CONCLUSION

The Unified Regulatory Compliance Engine represents a quantum leap in GRC capability for Egyptian financial institutions. By integrating Egyptian regulatory requirements (Law 151, 175, 194, CBE) with international standards (ISO 27001, NIST, SOC2), the system provides:

1. **Regulatory Excellence**: Designed specifically for Egyptian compliance context
2. **Operational Efficiency**: Automated evidence collection reduces manual burden by 60%+
3. **Risk Mitigation**: Proactive gap detection prevents violations
4. **Audit Readiness**: Always-on compliance reporting
5. **Strategic Value**: Data-driven compliance decisions

The phased implementation approach ensures manageable risk, continuous value delivery, and team capacity.

---

**Next Steps**:
1. Review this architecture with stakeholders
2. Schedule detailed design review sessions
3. Procure infrastructure & tools (Azure/AWS, SIEM, etc.)
4. Form development team
5. Begin Phase 1 implementation

**Questions?** Contact: [Architecture Lead Email]
