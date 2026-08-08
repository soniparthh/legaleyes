#34 PROJECT HANDOFF AND MAINTENANCE

## PURPOSE

This file defines the final project handoff, operational ownership, maintenance, and post-deployment rules.

The project is not considered fully delivered merely because the code builds.

The receiving owner must have the required source code, documentation, access, deployment knowledge, and system understanding.

##################################################
################ FINAL HANDOFF ###################

HandoffMustInclude

SourceCode
DatabaseMigrations
SupabaseConfiguration
StorageConfiguration
EnvironmentVariableDocumentation
DeploymentDocumentation
TestingDocumentation
ArchitectureDocumentation
ProjectMDs
FinalAcceptanceResults

##################################################
################ ACCESS ##########################

RequiredAccessMustBeTransferredOrDocumented

Repository
SupabaseProject
DeploymentPlatform
Domain
DNSWhenApplicable
Storage
RequiredThirdPartyServices
AnalyticsWhenApplicable

NeverPlaceSecretsInsideDocumentation=true

CredentialsMustBeStoredSecurely=true

CredentialsMustBeRotatedWhenRequired=true

##################################################
################ SUPABASE HANDOFF ################

Document

ProjectURL
DatabaseStructure
MigrationProcess
StorageBuckets
RLSPolicies
Functions
AuthenticationConfiguration
RequiredEnvironmentVariables

ServiceRoleKeyMustRemainPrivate=true

AnonKeyUsageMustFollowApprovedArchitecture=true

##################################################
################ LEGALEYES #######################

LegalEyesMustRemainSeparate=true

LegalEyesSupabaseMustRemainSeparate=true

LegalEyesCredentialsMustRemainSeparate=true

LegalEyesDeploymentMustRemainSeparate=true

MainProjectMustOnlyMaintainApprovedIntegrationEntry=true

DoNotMergeWithoutFutureApprovedRequirement=true

##################################################
################ DEPLOYMENT #####################

FinalDeploymentMustBeVerified=true

Verify

ProductionBuild
Database
Authentication
RLS
Storage
AI
RAG
AllMajorModules
LegalEyesEntry
ResponsiveUI

DeploymentDocumentationMustExplain

HowToBuild
HowToDeploy
HowToApplyMigrations
HowToUpdateEnvironmentVariables
HowToRollback
HowToCheckProductionHealth

##################################################
################ BACKUP ##########################

ProductionDatabaseBackupRequired=true

BackupBeforeMajorMigration=true

BackupBeforeMajorSchemaChange=true

RestoreProcedureMustBeDocumented=true

RestoreTestRequired=true

##################################################
################ MONITORING ######################

Monitor

ApplicationErrors
DatabaseErrors
AuthenticationFailures
StorageFailures
AIFailures
HighLatency
CriticalIntegrationFailures

SensitiveUserDataMustNotAppearInLogs=true

APIKeysMustNotAppearInLogs=true

ServiceRoleKeysMustNotAppearInLogs=true

##################################################
################ MAINTENANCE #####################

MaintenanceMustPreserve

Authentication
Authorization
RLS
Privacy
Verification
RoleRules
ProfessionalCriteria
LegalLearn
LegalConnect
LegalDesk
Library
SuperAdmin
LegalEyesBoundary

NeverFixUIByRemovingSecurity=true

NeverFixRLSByDisablingRLS=true

NeverFixAuthorizationByRemovingAuthorization=true

##################################################
################ BUG FIX PROCESS #################

BugReported

↓

Reproduce

↓

IdentifyAffectedFeature

↓

IdentifyRootCause

↓

ApplyMinimalCorrectFix

↓

RunRelevantTests

↓

RunSecurityTestsWhenRelevant

↓

RunRLSWhenRelevant

↓

Deploy

↓

Verify

##################################################
################ CHANGE PROCESS ##################

NewFeatureRequest

↓

CheckExistingMDs

↓

DetermineWhetherFeatureAlreadyExists

↓

DetermineAffectedArchitecture

↓

DetermineAffectedDatabase

↓

DetermineAffectedRLS

↓

DetermineAffectedUI

↓

DetermineAffectedTests

↓

ApproveChange

↓

Implement

NoUnapprovedMajorFeature=true

##################################################
################ DEPENDENCY UPDATES ##############

BeforeUpdatingDependencies

CheckCompatibility=true

CheckSecurity=true

CheckBuild=true

CheckExistingFeatures=true

CheckSupabaseCompatibility=true

RunTestsAfterUpdate=true

DoNotUpdateDependenciesOnlyForLatestVersion=true

##################################################
################ DATABASE MAINTENANCE ############

NeverModifyProductionSchemaManuallyWithoutApprovedProcess=true

DatabaseChangesRequireMigration=true

MigrationMustBeTestedBeforeProduction=true

MigrationMustRespectExistingData=true

RLSChangesMustBeTested=true

StoragePolicyChangesMustBeTested=true

##################################################
################ AI MAINTENANCE ##################

AIChangesMustBeTestedFor

Authorization
Privacy
RAGIsolation
PromptInjection
IncorrectContext
HallucinationHandling
FailureHandling

ChangingTheAIModelMustNotChangeSecurityRules=true

AICannotBecomeAuthorizationLayer=true

##################################################
################ CONTENT MAINTENANCE #############

ContentChangesMustRespect

RolePermissions
InstructorPermissions
SuperAdminPermissions
PublishingRules
VerificationRules

PublishedContentMustNotBeDeletedBlindly=true

ArchivedContentMustRemainConsistent=true

##################################################
################ HANDOFF ACCEPTANCE ##############

HandoffCompleteOnlyWhen

SourceCodeAvailable

AND

DocumentationAvailable

AND

RequiredAccessAvailable

AND

DeploymentProcessDocumented

AND

DatabaseProcessDocumented

AND

BackupProcessDocumented

AND

SecurityRequirementsDocumented

AND

TestingResultsAvailable

AND

ProductionSystemVerified

AND

LegalEyesBoundaryVerified

##################################################
################ POST-HANDOFF SUPPORT ############

PostHandoffIssuesMustBeClassified

CriticalBug
MajorBug
MinorBug
FeatureRequest
MaintenanceTask

CriticalBug

↓

ImmediateInvestigation

MajorBug

↓

PriorityFix

MinorBug

↓

ScheduledFix

FeatureRequest

↓

RequirementReview

MaintenanceTask

↓

ScheduledMaintenance

##################################################
################ PROJECT OWNERSHIP ###############

FinalProjectOwnerMustHave

SourceCode
Documentation
DeploymentKnowledge
DatabaseKnowledge
SupabaseAccess
RequiredServiceAccess
BackupKnowledge
RollbackKnowledge

NoSingleDeveloperMustBeTheOnlySourceOfOperationalKnowledge=true

##################################################
################ FINAL RECORD ####################

KeepFinalRecordsOf

ApprovedRequirements
FinalBuild
MigrationVersion
DeploymentVersion
TestResults
AcceptanceResults
KnownIssues
KnownLimitations
ImportantArchitectureDecisions

##################################################
################ FINAL RULE ######################

ProjectHandoffIsCompleteOnlyWhenTheSystemCanBeUnderstoodMaintainedAndRedeployedWithoutReconstructingTheEntireProjectHistory=true

NoCriticalKnowledgeMustExistOnlyInChat=true

NoCriticalConfigurationMustExistOnlyOnOneComputer=true

NoCriticalCredentialMustExistOnlyWithOnePerson=true

##################################################
################ END FILE ########################
##################################################
