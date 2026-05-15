# Database Schema & Implementation Guide
## Unified Regulatory Compliance Engine (URCE)

**Version**: 2.0  
**Database**: PostgreSQL 14+  
**ORM**: Drizzle ORM (with TypeScript)

---

## DATABASE INITIALIZATION SCRIPT

### Schema Creation with Drizzle ORM

```typescript
// src/schema/index.ts - Main schema exports

import { 
  pgTable, 
  pgEnum, 
  serial, 
  varchar, 
  text, 
  boolean, 
  timestamp, 
  json, 
  jsonb,
  integer,
  uniqueIndex,
  index,
  foreignKey,
  primaryKey
} from 'drizzle-orm/pg-core';
import { relations } from 'drizzle-orm';

// ============================================================================
// ENUMS
// ============================================================================

export const frameworkTypeEnum = pgEnum('framework_type', ['legal', 'standard', 'mandate']);
export const controlStatusEnum = pgEnum('control_status', [
  'compliant',
  'partial',
  'non_compliant',
  'under_review',
  'not_applicable'
]);
export const controlPriorityEnum = pgEnum('control_priority', [
  'critical',
  'high',
  'medium',
  'low'
]);
export const evidenceSourceTypeEnum = pgEnum('evidence_source_type', [
  'active-directory',
  'siem',
  'cloud-api',
  'database',
  'application',
  'manual'
]);
export const complianceStatusEnum = pgEnum('compliance_status', [
  'compliant',
  'at-risk',
  'non-compliant'
]);
export const gapStatusEnum = pgEnum('gap_status', [
  'open',
  'in-progress',
  'resolved',
  'accepted-risk'
]);
export const alertTypeEnum = pgEnum('alert_type', [
  'critical',
  'high',
  'medium',
  'low'
]);
export const urgencyEnum = pgEnum('urgency', [
  'immediate',
  '24hrs',
  '1week',
  'ongoing'
]);
export const sovereigntyRequirementEnum = pgEnum('sovereignty_requirement_type', [
  'must',
  'should',
  'cannot'
]);
export const dataReplicaPurposeEnum = pgEnum('data_replica_purpose', [
  'backup',
  'failover',
  'cache',
  'archive'
]);

// ============================================================================
// FRAMEWORK & CONTROL MANAGEMENT
// ============================================================================

export const frameworks = pgTable('frameworks', {
  id: serial('id').primaryKey(),
  name: varchar('name', { length: 255 }).notNull(),
  shortCode: varchar('short_code', { length: 20 }).notNull().unique(),
  version: varchar('version', { length: 50 }),
  type: frameworkTypeEnum('type').notNull(),
  issuingBody: varchar('issuing_body', { length: 255 }),
  description: text('description'),
  
  // Egyptian-specific
  egyptianJurisdiction: boolean('egyptian_jurisdiction').default(false),
  cbeLicenseApplicable: boolean('cbe_license_applicable').default(false),
  mandatoryComplianceLevel: integer('mandatory_compliance_level').default(5),
  
  // Lifecycle
  effectiveDate: timestamp('effective_date'),
  sunsetDate: timestamp('sunset_date'),
  isActive: boolean('is_active').default(true),
  
  // Audit
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
  updatedByUserId: varchar('updated_by_user_id', { length: 36 }),
}, (table) => ({
  shortCodeIdx: uniqueIndex('idx_frameworks_short_code').on(table.shortCode),
  typeIdx: index('idx_frameworks_type').on(table.type),
  egyptianIdx: index('idx_frameworks_egyptian').on(table.egyptianJurisdiction),
}));

export const frameworkRelationships = pgTable('framework_relationships', {
  id: serial('id').primaryKey(),
  fromFrameworkId: integer('from_framework_id')
    .notNull()
    .references(() => frameworks.id),
  toFrameworkId: integer('to_framework_id')
    .notNull()
    .references(() => frameworks.id),
  relationshipType: pgEnum('relationship_type', ['supersedes', 'coexists', 'conflicts'])('relationship_type').notNull(),
  description: text('description'),
  createdAt: timestamp('created_at').defaultNow(),
});

export const controlRequirements = pgTable('control_requirements', {
  id: serial('id').primaryKey(),
  frameworkId: integer('framework_id')
    .notNull()
    .references(() => frameworks.id),
  controlCode: varchar('control_code', { length: 50 }).notNull().unique(),
  title: varchar('title', { length: 255 }).notNull(),
  description: text('description'),
  requirementText: text('requirement_text').notNull(),
  
  // Regulatory specifics
  egyptianLawArticle: varchar('egyptian_law_article', { length: 100 }),
  cbeGuidance: varchar('cbe_guidance', { length: 255 }),
  legalPenalty: text('legal_penalty'),
  
  // Severity
  criticality: controlPriorityEnum('criticality').default('medium'),
  
  // Implementation
  implementationGuidance: text('implementation_guidance'),
  acceptedEvidenceTypes: json('accepted_evidence_types'),
  
  // Audit
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
}, (table) => ({
  frameworkIdx: index('idx_control_requirements_framework').on(table.frameworkId),
  controlCodeIdx: index('idx_control_requirements_code').on(table.controlCode),
  fk: foreignKey({
    columns: [table.frameworkId, table.controlCode],
    foreignColumns: [frameworks.id],
  }).onDelete('cascade'),
}));

// ============================================================================
// CROSSWALK MAPPING
// ============================================================================

export const controlCrosswalk = pgTable('control_crosswalks', {
  id: serial('id').primaryKey(),
  name: varchar('name', { length: 255 }).notNull(),
  description: text('description'),
  
  // Primary control
  primaryFrameworkId: integer('primary_framework_id')
    .notNull()
    .references(() => frameworks.id),
  primaryControlCode: varchar('primary_control_code', { length: 50 }).notNull(),
  
  // Implementation details
  implementationDescription: text('implementation_description'),
  testProcedure: text('test_procedure'),
  acceptanceCriteria: text('acceptance_criteria'),
  
  // Review cycle
  reviewCycle: pgEnum('review_cycle', ['quarterly', 'semi-annual', 'annual'])('review_cycle').default('annual'),
  
  // Compliance status
  status: controlStatusEnum('status'),
  coveragePercentage: integer('coverage_percentage').default(0),
  lastAssessedAt: timestamp('last_assessed_at'),
  nextDueDate: timestamp('next_due_date'),
  
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
}, (table) => ({
  coverageIdx: index('idx_crosswalk_coverage').on(table.coveragePercentage),
  statusIdx: index('idx_crosswalk_status').on(table.status),
}));

export const crosswalkMappedControls = pgTable('crosswalk_mapped_controls', {
  id: serial('id').primaryKey(),
  crosswalkId: integer('crosswalk_id')
    .notNull()
    .references(() => controlCrosswalk.id, { onDelete: 'cascade' }),
  frameworkId: integer('framework_id')
    .notNull()
    .references(() => frameworks.id),
  controlCode: varchar('control_code', { length: 50 }).notNull(),
  
  // Alignment
  alignmentScore: integer('alignment_score').default(0),
  gapDescription: text('gap_description'),
  
  // Regulatory impact
  regulatoryImpactSeverity: controlPriorityEnum('regulatory_impact_severity'),
  
  createdAt: timestamp('created_at').defaultNow(),
}, (table) => ({
  crosswalkIdx: index('idx_mapped_controls_crosswalk').on(table.crosswalkId),
  alignmentIdx: index('idx_mapped_controls_alignment').on(table.alignmentScore),
  unique: uniqueIndex('idx_unique_mapping').on(
    table.crosswalkId,
    table.frameworkId,
    table.controlCode
  ),
}));

// ============================================================================
// EVIDENCE COLLECTION & AUTOMATION
// ============================================================================

export const evidenceSources = pgTable('evidence_sources', {
  id: serial('id').primaryKey(),
  name: varchar('name', { length: 255 }).notNull(),
  type: evidenceSourceTypeEnum('type').notNull(),
  
  // Connection
  apiEndpoint: varchar('api_endpoint', { length: 500 }),
  authenticationType: pgEnum('auth_type', ['oauth2', 'api-key', 'service-principal'])('authentication_type'),
  connectionStatus: pgEnum('conn_status', ['active', 'inactive', 'error'])('connection_status'),
  
  // Query
  queryTemplate: text('query_template'),
  extractFields: json('extract_fields'),
  transformationLogic: text('transformation_logic'),
  
  // Frequency
  collectionFrequency: pgEnum('collection_freq', ['real-time', 'hourly', 'daily', 'weekly'])('collection_frequency'),
  lastCollectionAt: timestamp('last_collection_at'),
  nextCollectionAt: timestamp('next_collection_at'),
  
  // Error tracking
  lastError: text('last_error'),
  errorCount: integer('error_count').default(0),
  
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
}, (table) => ({
  typeIdx: index('idx_evidence_sources_type').on(table.type),
  statusIdx: index('idx_evidence_sources_status').on(table.connectionStatus),
}));

export const evidenceSourceMappings = pgTable('evidence_source_mappings', {
  id: serial('id').primaryKey(),
  evidenceSourceId: integer('evidence_source_id')
    .notNull()
    .references(() => evidenceSources.id),
  crosswalkId: integer('crosswalk_id')
    .notNull()
    .references(() => controlCrosswalk.id),
  
  // Field mapping
  fieldMappings: jsonb('field_mappings').notNull(),
  confidenceThreshold: integer('confidence_threshold').default(70),
  
  createdAt: timestamp('created_at').defaultNow(),
}, (table) => ({
  unique: uniqueIndex('idx_unique_evidence_mapping').on(
    table.evidenceSourceId,
    table.crosswalkId
  ),
}));

export const evidenceCollections = pgTable('evidence_collections', {
  id: serial('id').primaryKey(),
  crosswalkId: integer('crosswalk_id')
    .notNull()
    .references(() => controlCrosswalk.id),
  collectionDate: timestamp('collection_date'),
  
  // Evidence data
  rawEvidence: jsonb('raw_evidence'),
  validatedEvidence: jsonb('validated_evidence'),
  
  // Compliance determination
  isCompliant: boolean('is_compliant'),
  evidenceQuality: pgEnum('evidence_quality', ['strong', 'adequate', 'weak'])('evidence_quality').default('adequate'),
  confidence: integer('confidence').default(0),
  expiryDate: timestamp('expiry_date'),
  
  // Audit
  collectedBySourceId: integer('collected_by_source_id')
    .references(() => evidenceSources.id),
  nextReviewDate: timestamp('next_review_date'),
  
  createdAt: timestamp('created_at').defaultNow(),
}, (table) => ({
  crosswalkIdx: index('idx_evidence_crosswalk').on(table.crosswalkId),
  dateIdx: index('idx_evidence_collection_date').on(table.collectionDate),
  compliantIdx: index('idx_evidence_compliant').on(table.isCompliant),
}));

// ============================================================================
// DATA SOVEREIGNTY & LOCALIZATION
// ============================================================================

export const dataSovereigntyPolicies = pgTable('data_sovereignty_policies', {
  id: serial('id').primaryKey(),
  name: varchar('name', { length: 255 }).notNull(),
  description: text('description'),
  
  // Legal basis
  legalBasisLaw: pgEnum('legal_law', ['LAW151', 'LAW194', 'CBE'])('legal_basis_law'),
  legalBasisArticles: json('legal_basis_articles'),
  legalBasisText: text('legal_basis_text'),
  
  // Applicability
  dataTypes: json('data_types'),
  sensitivityLevels: json('sensitivity_levels'),
  
  // Residency requirements
  allowedRegions: json('allowed_regions'),
  prohibitedRegions: json('prohibited_regions'),
  requirementType: sovereigntyRequirementEnum('requirement_type'),
  
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
}, (table) => ({
  legalIdx: index('idx_sovereignty_legal').on(table.legalBasisLaw),
}));

export const dataLocationRegistry = pgTable('data_location_registry', {
  id: serial('id').primaryKey(),
  dataType: varchar('data_type', { length: 100 }).notNull(),
  region: varchar('region', { length: 50 }).notNull(),
  dataCenter: varchar('data_center', { length: 255 }),
  provider: varchar('provider', { length: 100 }),
  
  // Replication
  replicaPurpose: dataReplicaPurposeEnum('replica_purpose'),
  replicaEncryptionKeyId: varchar('replica_encryption_key_id', { length: 36 }),
  
  // Compliance
  complianceStatus: pgEnum('compliance_stat', ['compliant', 'violation'])('compliance_status').default('compliant'),
  lastCheckedAt: timestamp('last_checked_at'),
  
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
}, (table) => ({
  dataTypeIdx: index('idx_location_data_type').on(table.dataType),
  regionIdx: index('idx_location_region').on(table.region),
  complianceIdx: index('idx_location_compliance').on(table.complianceStatus),
}));

export const dataMovements = pgTable('data_movements', {
  id: serial('id').primaryKey(),
  dataLocationRegistryId: integer('data_location_registry_id')
    .notNull()
    .references(() => dataLocationRegistry.id),
  fromRegion: varchar('from_region', { length: 50 }),
  toRegion: varchar('to_region', { length: 50 }),
  movementDate: timestamp('movement_date').notNull(),
  reason: varchar('reason', { length: 500 }),
  approvedByUserId: varchar('approved_by_user_id', { length: 36 }),
  approvalDate: timestamp('approval_date'),
  
  createdAt: timestamp('created_at').defaultNow(),
}, (table) => ({
  dateIdx: index('idx_movements_date').on(table.movementDate),
  registryIdx: index('idx_movements_registry').on(table.dataLocationRegistryId),
}));

// ============================================================================
// GAP ANALYSIS & ALERTS
// ============================================================================

export const complianceGaps = pgTable('compliance_gaps', {
  id: serial('id').primaryKey(),
  crosswalkId: integer('crosswalk_id')
    .notNull()
    .references(() => controlCrosswalk.id),
  frameworkId: integer('framework_id')
    .notNull()
    .references(() => frameworks.id),
  
  // Gap details
  gapDescription: text('gap_description').notNull(),
  rootCause: text('root_cause'),
  
  // Egyptian law impact
  egyptianLaw: varchar('egyptian_law', { length: 50 }),
  egyptianLawArticle: varchar('egyptian_law_article', { length: 100 }),
  violationType: pgEnum('violation_type', ['critical', 'significant', 'minor'])('violation_type').default('minor'),
  violationConsequences: text('violation_consequences'),
  
  // Remediation
  remediationSteps: json('remediation_steps'),
  remediationTimeline: varchar('remediation_timeline', { length: 100 }),
  remediationOwnerUserId: varchar('remediation_owner_user_id', { length: 36 }),
  remediationPriority: integer('remediation_priority'),
  
  // Status
  status: gapStatusEnum('status').default('open'),
  resolvedAt: timestamp('resolved_at'),
  
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
}, (table) => ({
  statusIdx: index('idx_gaps_status').on(table.status),
  frameworkIdx: index('idx_gaps_framework').on(table.frameworkId),
  createdIdx: index('idx_gaps_created').on(table.createdAt),
}));

export const gapAlerts = pgTable('gap_alerts', {
  id: serial('id').primaryKey(),
  complianceGapId: integer('compliance_gap_id')
    .notNull()
    .references(() => complianceGaps.id),
  
  // Alert details
  alertType: alertTypeEnum('alert_type').notNull(),
  alertMessage: text('alert_message').notNull(),
  
  // Egyptian regulatory violations
  egyptianLawViolations: json('egyptian_law_violations'),
  
  // Escalation
  notifyRoles: json('notify_roles'),
  urgency: urgencyEnum('urgency'),
  
  // Tracking
  acknowledged: boolean('acknowledged').default(false),
  acknowledgedByUserId: varchar('acknowledged_by_user_id', { length: 36 }),
  acknowledgedAt: timestamp('acknowledged_at'),
  
  createdAt: timestamp('created_at').defaultNow(),
  updatedAt: timestamp('updated_at').defaultNow(),
}, (table) => ({
  typeIdx: index('idx_alerts_type').on(table.alertType),
  urgencyIdx: index('idx_alerts_urgency').on(table.urgency),
  acknowledgedIdx: index('idx_alerts_acknowledged').on(table.acknowledged),
}));

// ============================================================================
// AUDITING & COMPLIANCE REPORTING
// ============================================================================

export const complianceAssessments = pgTable('compliance_assessments', {
  id: serial('id').primaryKey(),
  frameworkId: integer('framework_id')
    .notNull()
    .references(() => frameworks.id),
  assessmentDate: timestamp('assessment_date').notNull(),
  
  // Metrics
  totalControls: integer('total_controls'),
  compliantControls: integer('compliant_controls'),
  partialControls: integer('partial_controls'),
  nonCompliantControls: integer('non_compliant_controls'),
  notApplicableControls: integer('not_applicable_controls'),
  
  // Overall status
  compliancePercentage: integer('compliance_percentage'),
  assessmentStatus: pgEnum('assessment_status', ['passed', 'conditional', 'failed'])('assessment_status'),
  
  // Audit info
  assessedByUserId: varchar('assessed_by_user_id', { length: 36 }),
  assessmentNotes: text('assessment_notes'),
  
  createdAt: timestamp('created_at').defaultNow(),
}, (table) => ({
  frameworkIdx: index('idx_assessment_framework').on(table.frameworkId),
  dateIdx: index('idx_assessment_date').on(table.assessmentDate),
  percentageIdx: index('idx_assessment_percentage').on(table.compliancePercentage),
}));

export const auditLog = pgTable('audit_log', {
  id: serial('id').primaryKey(),
  entityType: varchar('entity_type', { length: 100 }).notNull(),
  entityId: integer('entity_id'),
  action: varchar('action', { length: 50 }).notNull(),
  
  // User & timestamp
  userId: varchar('user_id', { length: 36 }),
  userRole: varchar('user_role', { length: 50 }),
  changeTimestamp: timestamp('change_timestamp').notNull().defaultNow(),
  
  // Change details
  changes: jsonb('changes'),
  reason: text('reason'),
  
  // Regulatory context
  regulatoryImpact: boolean('regulatory_impact').default(false),
  regulatoryImpactDescription: text('regulatory_impact_description'),
  
  createdAt: timestamp('created_at').defaultNow(),
}, (table) => ({
  entityIdx: index('idx_audit_entity').on(table.entityType, table.entityId),
  timestampIdx: index('idx_audit_timestamp').on(table.changeTimestamp),
  userIdx: index('idx_audit_user').on(table.userId),
  regulatoryIdx: index('idx_audit_regulatory').on(table.regulatoryImpact),
}));

// ============================================================================
// RELATIONS
// ============================================================================

export const frameworkRelations = relations(frameworks, ({ many }) => ({
  controls: many(controlRequirements),
  crosswalks: many(controlCrosswalk),
  assessments: many(complianceAssessments),
  gaps: many(complianceGaps),
}));

export const controlRequirementRelations = relations(controlRequirements, ({ one }) => ({
  framework: one(frameworks, {
    fields: [controlRequirements.frameworkId],
    references: [frameworks.id],
  }),
}));

export const controlCrosswalkRelations = relations(controlCrosswalk, ({ many, one }) => ({
  mappedControls: many(crosswalkMappedControls),
  evidence: many(evidenceCollections),
  gaps: many(complianceGaps),
  one: one(frameworks, {
    fields: [controlCrosswalk.primaryFrameworkId],
    references: [frameworks.id],
  }),
}));

export const evidenceSourceRelations = relations(evidenceSources, ({ many }) => ({
  mappings: many(evidenceSourceMappings),
  collections: many(evidenceCollections),
}));

export const complianceGapRelations = relations(complianceGaps, ({ many, one }) => ({
  alerts: many(gapAlerts),
  crosswalk: one(controlCrosswalk, {
    fields: [complianceGaps.crosswalkId],
    references: [controlCrosswalk.id],
  }),
  framework: one(frameworks, {
    fields: [complianceGaps.frameworkId],
    references: [frameworks.id],
  }),
}));
```

### Database Migration Command

```bash
# Generate schema from Drizzle definition
pnpm drizzle-kit generate:pg --schema ./src/schema/index.ts

# Apply migrations to database
pnpm drizzle-kit migrate:pg

# Push schema directly to database (development only)
pnpm drizzle-kit push:pg
```

---

## SAMPLE DATA SEED SCRIPT

```typescript
// src/scripts/seed-urce.ts

import { db } from '@workspace/db';
import { 
  frameworks,
  controlRequirements,
  controlCrosswalk,
  crosswalkMappedControls,
  evidenceSources,
  dataSovereigntyPolicies
} from '@workspace/db';

async function seedFrameworks() {
  const egyptianFrameworks = [
    {
      name: 'Law No. 151/2020 - Personal Data Protection Law',
      shortCode: 'LAW151',
      version: '2020',
      type: 'legal' as const,
      issuingBody: 'Egyptian Government',
      description: 'Egyptian Personal Data Protection Law (PDPL)',
      egyptianJurisdiction: true,
      cbeLicenseApplicable: true,
      mandatoryComplianceLevel: 1,
      effectiveDate: new Date('2020-07-01'),
    },
    {
      name: 'Law No. 175/2018 - Anti-Cybercrime Law',
      shortCode: 'LAW175',
      version: '2018',
      type: 'legal' as const,
      issuingBody: 'Egyptian Government',
      description: 'Anti-Cybercrime Law',
      egyptianJurisdiction: true,
      cbeLicenseApplicable: true,
      mandatoryComplianceLevel: 1,
      effectiveDate: new Date('2018-12-01'),
    },
    {
      name: 'Law No. 194/2020 - Central Bank & Banking System Law',
      shortCode: 'LAW194',
      version: '2020',
      type: 'legal' as const,
      issuingBody: 'Egyptian Government',
      description: 'Central Bank and Banking System Law',
      egyptianJurisdiction: true,
      cbeLicenseApplicable: true,
      mandatoryComplianceLevel: 1,
      effectiveDate: new Date('2020-06-01'),
    },
    {
      name: 'CBE Cybersecurity Framework',
      shortCode: 'CBE',
      version: '2022',
      type: 'mandate' as const,
      issuingBody: 'Central Bank of Egypt',
      description: 'CBE Mandatory Cybersecurity Framework',
      egyptianJurisdiction: true,
      cbeLicenseApplicable: true,
      mandatoryComplianceLevel: 1,
      effectiveDate: new Date('2022-01-01'),
    },
    {
      name: 'ISO/IEC 27001:2022',
      shortCode: 'ISO27001',
      version: '2022',
      type: 'standard' as const,
      issuingBody: 'ISO/IEC',
      description: 'Information Security Management System Standard',
      egyptianJurisdiction: false,
      cbeLicenseApplicable: true,
      mandatoryComplianceLevel: 2,
      effectiveDate: new Date('2022-10-01'),
    },
  ];

  await db.insert(frameworks).values(egyptianFrameworks);
}

async function seedCrosswalks() {
  // Example: MFA Control crosswalk
  const mfaCrosswalk = await db.insert(controlCrosswalk).values({
    name: 'Multi-Factor Authentication (MFA)',
    description: 'Implementation of MFA across all user access points',
    primaryFrameworkId: 5, // ISO27001
    primaryControlCode: 'ISO27001-A.9.2',
    implementationDescription: 'Azure AD MFA deployment with Authenticator app',
    testProcedure: 'Test login with valid credentials but invalid MFA code',
    acceptanceCriteria: 'Access denied when MFA code is incorrect',
    reviewCycle: 'quarterly' as const,
    status: 'compliant' as const,
    coveragePercentage: 95,
  }).returning({ id: controlCrosswalk.id });

  // Map to other frameworks
  await db.insert(crosswalkMappedControls).values([
    {
      crosswalkId: mfaCrosswalk[0].id,
      frameworkId: 1, // LAW151
      controlCode: 'LAW151-ART.23.1',
      alignmentScore: 100,
    },
    {
      crosswalkId: mfaCrosswalk[0].id,
      frameworkId: 4, // CBE
      controlCode: 'CBE-ID.6.1',
      alignmentScore: 95,
    },
    {
      crosswalkId: mfaCrosswalk[0].id,
      frameworkId: 5, // ISO27001
      controlCode: 'ISO27001-A.9.4.4',
      alignmentScore: 100,
    },
  ]);
}

async function seedDataSovereignty() {
  await db.insert(dataSovereigntyPolicies).values([
    {
      name: 'Personal Data Residency (Law 151)',
      legalBasisLaw: 'LAW151',
      legalBasisArticles: ['Article 37'],
      legalBasisText: 'Personal data of Egyptian data subjects must be stored in Egypt',
      dataTypes: ['personal_data'],
      sensitivityLevels: ['confidential'],
      allowedRegions: ['Egypt'],
      prohibitedRegions: ['US', 'China'],
      requirementType: 'must' as const,
    },
    {
      name: 'Critical Banking Data Sovereignty (Law 194)',
      legalBasisLaw: 'LAW194',
      legalBasisArticles: ['Article 55', 'Article 56'],
      legalBasisText: 'Core banking systems must reside in Egypt; backups in MENA region',
      dataTypes: ['financial_data', 'transaction_logs'],
      sensitivityLevels: ['secret'],
      allowedRegions: ['Egypt', 'MENA'],
      prohibitedRegions: ['US', 'EU', 'APAC'],
      requirementType: 'must' as const,
    },
  ]);
}

async function main() {
  console.log('🌱 Seeding URCE database...');
  
  try {
    await seedFrameworks();
    console.log('✅ Frameworks seeded');
    
    await seedCrosswalks();
    console.log('✅ Crosswalks seeded');
    
    await seedDataSovereignty();
    console.log('✅ Data sovereignty policies seeded');
    
    console.log('✨ Database seeding complete!');
  } catch (error) {
    console.error('❌ Seeding failed:', error);
    process.exit(1);
  }
}

main();
```

---

## PERFORMANCE OPTIMIZATION

### Indexing Strategy

```sql
-- High-priority indexes for common queries
CREATE INDEX CONCURRENTLY idx_frameworks_search 
  ON frameworks(short_code, name) 
  WHERE is_active = true;

CREATE INDEX CONCURRENTLY idx_crosswalk_status_framework 
  ON control_crosswalks(status, primary_framework_id);

CREATE INDEX CONCURRENTLY idx_evidence_compliance 
  ON evidence_collections(crosswalk_id, is_compliant, collection_date DESC);

CREATE INDEX CONCURRENTLY idx_gaps_framework_priority 
  ON compliance_gaps(framework_id, remediation_priority DESC);

-- JSONB indexes for query performance
CREATE INDEX CONCURRENTLY idx_evidence_quality 
  ON evidence_collections USING GIN (validated_evidence);

CREATE INDEX CONCURRENTLY idx_gap_violations 
  ON compliance_gaps USING GIN (remediation_steps);
```

### Caching Strategy (Redis)

```typescript
// src/lib/cache.ts

import Redis from 'ioredis';

const redis = new Redis(process.env.REDIS_URL);

export const cacheKeys = {
  framework: (id: number) => `framework:${id}`,
  crosswalk: (id: number) => `crosswalk:${id}`,
  crosswalkStatus: (id: number) => `crosswalk:status:${id}`,
  complianceScore: (frameworkId: number) => `compliance:score:${frameworkId}`,
  evidenceValid: (crosswalkId: number) => `evidence:valid:${crosswalkId}`,
};

export async function cacheFramework(id: number, data: any, ttl = 3600) {
  await redis.setex(cacheKeys.framework(id), ttl, JSON.stringify(data));
}

export async function getCachedFramework(id: number) {
  const cached = await redis.get(cacheKeys.framework(id));
  return cached ? JSON.parse(cached) : null;
}

// Invalidate caches on updates
export async function invalidateFrameworkCache(id: number) {
  await redis.del(
    cacheKeys.framework(id),
    cacheKeys.complianceScore(id),
  );
}
```

---

## DATA RETENTION & ARCHIVAL

```sql
-- Archive old assessments (data older than 2 years)
CREATE TABLE compliance_assessments_archive AS 
SELECT * FROM compliance_assessments 
WHERE assessment_date < NOW() - INTERVAL '2 years';

DELETE FROM compliance_assessments 
WHERE assessment_date < NOW() - INTERVAL '2 years';

-- Archive audit logs annually
CREATE TABLE audit_log_archive_2025 AS 
SELECT * FROM audit_log 
WHERE EXTRACT(YEAR FROM created_at) = 2024;

DELETE FROM audit_log 
WHERE EXTRACT(YEAR FROM created_at) = 2024;
```

---

## BACKUP & DISASTER RECOVERY

```bash
# Daily backup
pg_dump -h localhost -U grc_user -d grc_urce > /backups/grc_urce_$(date +%Y%m%d).sql

# Full backup with compression
pg_dump -h localhost -U grc_user -d grc_urce | gzip > /backups/grc_urce_full.sql.gz

# Restore from backup
psql -h localhost -U grc_user -d grc_urce < /backups/grc_urce_20260512.sql

# Point-in-time recovery (if WAL archiving enabled)
pg_basebackup -h localhost -U grc_user -D /backup/pg_data -Fp -Pv
```

---

**Schema Version**: 2.0  
**Last Updated**: May 12, 2026  
**Status**: Production Ready
