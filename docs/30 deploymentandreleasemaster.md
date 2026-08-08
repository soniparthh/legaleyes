#30_DEPLOYMENT_AND_RELEASE_MASTER

##PURPOSE

DeploymentMustBeRepeatable=true
ProductionMustMatchApprovedArchitecture=true
NoUnverifiedRelease=true
NoSecretsInRepository=true
NoCriticalKnownBugAtRelease=true

##################################################
################ ENVIRONMENTS ####################
##################################################

ENVIRONMENTS

Development
Staging
Production

DevelopmentUsedFor

LocalDevelopment
SchemaDevelopment
RLSDevelopment
UIDevelopment
FeatureDevelopment

StagingUsedFor

IntegrationTesting
RoleTesting
RLSTesting
SecurityTesting
SampleDataTesting
ResponsiveTesting
FinalAcceptance

ProductionUsedFor

RealUsers
RealData
RealAuthentication
RealStorage
RealAI

DevelopmentDataMustNeverBeProductionData=true

ProductionDataMustNeverBeCopiedIntoDevelopment=true

##################################################
################ ENVIRONMENT VARIABLES ###########
##################################################

FrontendVariables

SUPABASE_URL
SUPABASE_ANON_KEY

ServerVariables

SUPABASE_URL
SUPABASE_SERVICE_ROLE_KEY
GEMINI_API_KEY

OptionalIntegrationVariables

LEGALEYES_URL
LEGALEYES_INTEGRATION_ENABLED

SecretsMustRemainServerSide=true

.envFilesMustNotBeCommitted=true

.exampleEnvironmentFileAllowed=true

ExampleFileMustContainNoRealSecrets=true

##################################################
################ GIT STRUCTURE ###################
##################################################

RepositoryMustContain

SourceCode
DatabaseMigrations
SupabaseFunctions
Configuration
Documentation

RepositoryMustNotContain

.env
ProductionSecrets
ServiceRoleKeys
GeminiKeys
PrivateUserDocuments
RealVerificationDocuments
RealResumes
PrivateChats

.gitignoreMustProtectSecrets=true

##################################################
################ BUILD PROCESS ###################
##################################################

BUILD_SEQUENCE

InstallDependencies

↓

ValidateEnvironment

↓

RunLint

↓

RunTypeOrSyntaxChecks

↓

BuildFrontend

↓

ValidateBackend

↓

ValidateSupabaseMigrations

↓

ValidateFunctions

↓

RunAutomatedTests

↓

DeployStaging

↓

RunStagingAcceptance

↓

ProductionApproval

↓

DeployProduction

##################################################
################ DATABASE DEPLOYMENT #############
##################################################

DatabaseDeployment

↓

BackupWhenRequired

↓

ApplyMigrationsInOrder

↓

VerifyTables

↓

VerifyConstraints

↓

VerifyIndexes

↓

VerifyFunctions

↓

VerifyTriggers

↓

VerifyRLS

↓

VerifyStoragePolicies

DatabaseMigrationFailure

Expected=DeploymentStopped

NoPartialProductionMigration=true

##################################################
################ RLS RELEASE CHECK ################

EveryApplicationTable

↓

RLSEnabled

↓

PoliciesExist

↓

OwnerAccessTested

↓

UnauthorizedAccessTested

↓

RoleAccessTested

↓

SuperAdminAccessTested

NoReleaseIfCriticalRLSFailure=true

##################################################
################ STORAGE RELEASE #################

VerifyBuckets

VerifyBucketVisibility

VerifyUploadPolicies

VerifyDownloadPolicies

VerifySignedURLRules

VerifyFileTypeRestrictions

VerifyFileSizeRestrictions

VerifyOwnershipRules

PrivateBucketsMustRemainPrivate=true

##################################################
################ AUTH RELEASE ####################

Verify

Registration
Login
Logout
PasswordReset
SessionPersistence
ExpiredSession
ProtectedRoutes
RoleLoading
ProfileCompletionRedirect

NoReleaseIfAuthenticationBroken=true

##################################################
################ ROLE RELEASE ####################

TestRoles

GENERAL_PUBLIC
LAW_STUDENT
LAWYER
LAW_FIRM
INSTRUCTOR
SUPERADMIN

ForEachRoleVerify

DashboardAccess
Navigation
FeatureVisibility
APIAuthorization
DatabaseAuthorization
StorageAuthorization

FrontendVisibilityMustNotReplaceBackendAuthorization=true

##################################################
################ VERIFICATION RELEASE ############

Verify

StudentVerification
LawyerVerification
LawFirmVerification
InstructorApplication
SuperAdminApproval
SuperAdminRejection
Resubmission
Revocation

ProfessionalIdentifiers

BarCouncilEnrollmentNumber
StateBarCouncil
GSTIN
CIN
LLPIN
PAN

MustBeValidatedAndProtected=true

##################################################
################ LEGALLEARN RELEASE ##############

Verify

Categories
Courses
CourseDetails
Lessons
Videos
Notes
Resources
Quizzes
Progress
Certificates

VerifySampleCourse=true

VerifySampleLesson=true

VerifySampleVideo=true

VerifySampleQuiz=true

VerifyCertificateFlow=true

##################################################
################ LEGALCONNECT RELEASE ############

Verify

Profiles
Feed
Posts
Connections
Messages
Jobs
JobApplications
Bookmarks
Notifications

Verify

LawFirmCanCreateJob=true

LawyerCanApply=true

DuplicateApplicationBlocked=true

PrivateMessagesProtected=true

##################################################
################ LIBRARY RELEASE #################

Verify

Categories
Books
BookDetails
Reader
Download
Bookmarks

VerifySampleBook=true

VerifySampleCategory=true

UnauthorizedBookDownloadMustFail=true

##################################################
################ LEGAL EYES RELEASE ##############

LegalEyesAlreadyExists=true

DoNotRebuildLegalEyes=true

DoNotMergeItsSupabaseYet=true

MainPlatformMustContain

LegalEyesNavigationEntry
LegalEyesDashboardEntry

CurrentImplementationCanRemainSeparate=true

IntegrationURLOrConfiguredEntryMustBeVerified=true

IfIntegrationDisabled

ShowDefinedFallback=true

MainPlatformMustNotCreateDuplicateRSSBackend=true

##################################################
################ LEGALDESK RELEASE ################

Verify

Chat
ChatHistory
DocumentUpload
DocumentProcessing
DocumentQuestionAnswering
RAG
Disclaimer
DeleteChat
PrivateDocumentAccess

VerifyGeminiSecretServerSide=true

VerifyCrossUserDocumentIsolation=true

VerifyPromptInjectionProtection=true

##################################################
################ SAMPLE DATA RELEASE #############

EveryMajorFeatureMustHaveSample=true

RequiredSampleRecords

GeneralPublicProfile
LawStudentProfile
LawyerProfile
LawFirmProfile
InstructorProfile

CourseCategory
Course
Lesson
Video
Notes
Resource
Quiz
Certificate

BookCategory
Book

Job
JobApplication

Post
Connection
Message

Bookmark
Notification

LegalEyesEntry
LegalDeskConversation

SampleDataMustUseProductionSchema=true

SampleDataMustRespectRLS=true

SampleDataMustNotLookBroken=true

##################################################
################ UI RELEASE ######################

Verify

Desktop
Laptop
Tablet
Mobile

Verify

Navigation
Sidebar
Header
Dashboard
Cards
Forms
Tables
Modals
Dialogs
Search
Filters
Pagination
LoadingStates
EmptyStates
ErrorStates
SuccessStates

NoHorizontalOverflow=true

NoBrokenImages=true

NoBrokenLinks=true

NoUnstyledPages=true

##################################################
################ PERFORMANCE #####################

Verify

InitialPageLoad
DashboardLoad
CourseListLoad
LibraryLoad
JobListLoad
ProfileLoad
NotificationLoad

Avoid

UnnecessaryDatabaseRequests
DuplicateRequests
LargeUnoptimizedImages
UnboundedQueries
UnnecessaryRealtimeSubscriptions

PaginationRequiredForLargeLists=true

LazyLoadingUsedWhereAppropriate=true

##################################################
################ SECURITY RELEASE ################

Verify

Authentication
Authorization
RLS
IDOR
RoleEscalation
XSS
SQLInjection
FileUpload
PathTraversal
RateLimiting
PromptInjection
RAGIsolation
SecretExposure

NoProductionReleaseIfCriticalSecurityTestFails=true

##################################################
################ LOGGING #########################

ProductionLogsMustNotContain

Passwords
APIKeys
ServiceRoleKeys
GeminiKeys
VerificationDocuments
PrivateDocuments
PrivateMessages
FullResumeContents
SensitiveProfessionalIdentifiers

LogsShouldContain

Timestamp
Severity
Operation
SafeErrorCode
RequestCorrelationIDWhenImplemented

##################################################
################ MONITORING ######################

Monitor

ApplicationErrors
DatabaseErrors
FunctionErrors
AuthenticationFailures
StorageFailures
AIFailures
RLSFailures
HighLatency
RepeatedFailedRequests

CriticalErrorsMustBeInvestigated=true

##################################################
################ BACKUPS #########################

ProductionDatabaseBackupRequired=true

BackupBeforeMajorSchemaChange=true

BackupBeforeMajorMigration=true

BackupAccessRestricted=true

BackupCredentialsProtected=true

RestoreProcedureDocumented=true

RestoreTestingRequired=true

##################################################
################ DEPLOYMENT FAILURE ##############

IfDeploymentFails

↓

StopRelease

↓

IdentifyFailure

↓

DoNotContinueBlindly

↓

RollbackOrFix

↓

Retest

↓

Redeploy

NoPartialFeatureRelease=true

##################################################
################ ROLLBACK ########################

RollbackStrategyRequired=true

ApplicationRollbackPossible=true

DatabaseRollbackStrategyDefined=true

StorageChangesReviewedBeforeRelease=true

MigrationRollbackMustNotDestroyRequiredData=true

IfDatabaseMigrationCannotSafelyRollback

↓

UseForwardFixMigration

NeverDeleteProductionDataBlindly=true

##################################################
################ POST-DEPLOYMENT #################

ImmediatelyAfterDeployment

Check

Homepage
Authentication
ProfileCompletion
Dashboard
Course
Book
Job
LegalConnect
LegalEyesEntry
LegalDesk
Notifications

ThenCheck

DatabaseConnectivity
Storage
EdgeFunctions
Gemini
RLS

ThenCheck

SampleRecords
RoleAccess
MobileUI

##################################################
################ SMOKE TEST ######################

SMOKE_001

OpenLandingPage

Expected=Success

SMOKE_002

RegisterUser

Expected=Success

SMOKE_003

CompleteProfile

Expected=Success

SMOKE_004

OpenDashboard

Expected=Success

SMOKE_005

OpenCourse

Expected=Success

SMOKE_006

OpenBook

Expected=Success

SMOKE_007

OpenJob

Expected=Success

SMOKE_008

OpenLegalEyes

Expected=ExistingLegalEyesLoads

SMOKE_009

OpenLegalDesk

Expected=ChatAvailable

SMOKE_010

Logout

Expected=SessionEnded

##################################################
################ PRODUCTION CHECKLIST ############

BeforeRelease

[ ] EnvironmentVariablesVerified

[ ] SecretsProtected

[ ] BuildPasses

[ ] MigrationsApplied

[ ] RLSVerified

[ ] StorageVerified

[ ] AuthenticationVerified

[ ] RoleAuthorizationVerified

[ ] VerificationVerified

[ ] LegalLearnVerified

[ ] LegalConnectVerified

[ ] LibraryVerified

[ ] LegalEyesEntryVerified

[ ] LegalDeskVerified

[ ] GeminiVerified

[ ] RAGVerified

[ ] SampleDataVerified

[ ] ResponsiveUIVerified

[ ] SecurityTestsPassed

[ ] EdgeCaseTestsPassed

[ ] AcceptanceTestsPassed

[ ] BackupVerified

[ ] RollbackPlanVerified

##################################################
################ RELEASE RULE ####################

ReleaseApprovedOnlyWhen

BuildPasses

AND

CriticalTestsPass

AND

RLSPasses

AND

SecurityPasses

AND

RolePasses

AND

SampleDataPasses

AND

ResponsiveUIWorks

AND

CriticalIntegrationsWork

AND

NoCriticalKnownBugExists

##################################################
################ FINAL RULES #####################

NeverDeployUntestedCode=true

NeverCommitSecrets=true

NeverDisableRLSForDeployment=true

NeverUseServiceRoleFrontend=true

NeverSkipMigrations=true

NeverSkipBackupWhenRequired=true

NeverIgnoreFailedSmokeTest=true

NeverRebuildLegalEyes=true

NeverCreateDuplicateLegalEyesBackend=true

NeverMarkFailedDeploymentSuccessful=true

NeverExposeProductionDataInDevelopment=true

DeploymentSpecificationFrozen=true

##################################################
################ END FILE ########################
##################################################
