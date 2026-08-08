#29_SUPABASE_IMPLEMENTATION_MASTER

##PURPOSE

SupabaseIsPrimaryBackend=true
SupabaseMustBeProductionReady=true
SupabaseAuthRequired=true
SupabasePostgreSQLRequired=true
SupabaseRLSRequired=true
SupabaseStorageRequired=true
SupabaseMigrationsRequired=true
SupabaseEdgeFunctionsUsedWhenRequired=true
NoSupabaseSecurityBypass=true

##################################################
################ PROJECT STRUCTURE ################
##################################################

supabase/

migrations/
functions/
seed/
config.toml

AllDatabaseChangesViaMigrations=true
NoManualProductionSchemaChanges=true
MigrationOrderPreserved=true
MigrationFilesDescriptive=true

##################################################
################ ENVIRONMENT #####################
##################################################

RequiredEnvironmentVariables

SUPABASE_URL
SUPABASE_ANON_KEY
SUPABASE_SERVICE_ROLE_KEY
GEMINI_API_KEY

FrontendMayUse

SUPABASE_URL
SUPABASE_ANON_KEY

FrontendMustNeverReceive

SUPABASE_SERVICE_ROLE_KEY
GEMINI_API_KEY

SecretsServerSideOnly=true

##################################################
################ AUTHENTICATION ##################
##################################################

SupabaseAuth=true

AuthenticationMethods

EmailPassword

FutureMethodsRequireExplicitApproval=true

Registration

↓

SupabaseAuthUserCreated

↓

profilesRecordCreated

↓

roleAssigned

↓

profileCompletionChecked

↓

RequiredRoleDetailsChecked

↓

VerificationCheckedWhenRequired

↓

DashboardAccess

NoProtectedFeatureBeforeAuthentication=true

##################################################
################ AUTH PROFILE ###################
##################################################

auth.users=AuthenticationSource

profiles=ApplicationProfileSource

profiles.id=auth.users.id

ForeignKeyRequired=true

OneProfilePerAuthUser=true

DeleteBehavior=DefinedExplicitly

ProfileCreationMustNotDependOnClientProvidedUserID=true

DatabaseUserID=auth.uid()

##################################################
################ ROLE STORAGE ####################
##################################################

RoleStoredInProfilesOrDedicatedRoleTable=true

RoleMustBeServerTrusted=true

SupportedRoles

GENERAL_PUBLIC
LAW_STUDENT
LAWYER
LAW_FIRM
INSTRUCTOR
SUPERADMIN

FrontendRoleValueNeverTrustedForAuthorization=true

AuthorizationUsesDatabaseRole=true

##################################################
################ PROFILE COMPLETION ##############
##################################################

profile_completion_status

RequiredFieldsDefinedByRole=true

GENERAL_PUBLIC

Required

FullName

LAW_STUDENT

Required

FullName
University
College
Course

LAWYER

Required

FullName
BarCouncilEnrollmentNumber
StateBarCouncil
PracticeState
Specialization
Experience

LAW_FIRM

Required

OrganizationName
PracticeAreas
AuthorizedRepresentative

OptionalProfessionalIdentifiers

GSTIN
CIN
LLPIN
PAN

Instructor

RequiresApprovedInstructorStatus=true

SUPERADMIN

RequiresControlledAdministrativeCreation=true

##################################################
############### VERIFICATION TABLES ##############
##################################################

law_student_details

lawyer_details

law_firm_details

instructor_profiles

verification_applications

verification_documents

verification_status

verification_reviews

audit_logs

AllSensitiveVerificationTablesPrivate=true

##################################################
############ PROFESSIONAL IDENTIFIERS #############
##################################################

BarCouncilEnrollmentNumber

UniqueWhenPresent=true

NormalizedBeforeStorage=true

FormatValidation=true

DuplicateDetection=true

StateBarCouncilRequired=true

EnrollmentCertificateRequired=true

GSTIN

FormatValidation=true

UniqueWhenPresent=true

CIN

FormatValidation=true

UniqueWhenPresent=true

LLPIN

FormatValidation=true

UniqueWhenPresent=true

PAN

FormatValidation=true

UniqueWhenPresent=true

ValidationMustNotBeFrontendOnly=true

FinalApprovalRequiresAuthorizedReview=true

##################################################
################ VERIFICATION STATES #############
##################################################

AllowedStates

DRAFT
PENDING
UNDER_REVIEW
APPROVED
REJECTED
RESUBMISSION_REQUIRED
REVOKED

StateTransitionsServerValidated=true

InvalidTransitionRejected=true

ClientCannotSetApproved=true

ClientCannotSetVerified=true

ClientCannotApproveOwnApplication=true

##################################################
################ SUPERADMIN ######################
##################################################

SuperAdminAuthorizationMustBeServerSide=true

SuperAdminRLSRequired=true

AdminActionsAudited=true

AdminApprovalTransactionRequired=true

ApprovalMustUpdate

VerificationStatus
ReviewedBy
ReviewedAt
AuditLog
NotificationWhenRequired

DoubleApprovalMustNotCreateDuplicateState=true

##################################################
################ RLS FOUNDATION ##################
##################################################

RLSMustBeEnabledOnEveryApplicationTable=true

DefaultPolicy=DENY

PublicReadMustBeExplicit=true

AuthenticatedReadMustBeExplicit=true

OwnerReadMustBeExplicit=true

OwnerWriteMustBeExplicit=true

RoleWriteMustBeExplicit=true

SuperAdminAccessMustBeExplicit=true

NoUniversalAuthenticatedWrite=true

NoUniversalPublicWrite=true

##################################################
################ OWNERSHIP #######################
##################################################

OwnershipColumnsRequiredWhereApplicable

user_id
owner_id
created_by
instructor_id
employer_id
applicant_id

OwnershipMustBeComparedWith

auth.uid()

NeverTrustClientOwnershipID=true

##################################################
################ COURSE DATABASE #################
##################################################

courses

Owner=instructor_id

PublicPublishedRead=true

DraftOwnerOnly=true

SuperAdminAccess=true

lessons

OwnerThroughCourse=true

resources

OwnerThroughCourse=true

quizzes

OwnerThroughCourse=true

quiz_questions

OwnerThroughQuiz=true

course_enrollments

StudentOwner=true

CourseInstructorRead=true

SuperAdminAccess=true

course_progress

StudentOwner=true

CourseInstructorLimitedRead=true

##################################################
################ QUIZ SECURITY ###################
##################################################

quiz_answersSubmittedServerSide=true

CorrectAnswersNeverExposedBeforeSubmission=true

ScoreCalculatedServerSide=true

PassStatusCalculatedServerSide=true

AttemptOwnerOnly=true

InstructorCannotModifyStudentAttempt=true

StudentCannotModifyScore=true

DuplicateAttemptRulesServerSide=true

##################################################
################ CERTIFICATES ####################
##################################################

CertificateIDUnique=true

CertificateGenerationServerSide=true

CertificateEligibilityServerSide=true

CertificateOwnerProtected=true

PublicVerificationEndpointLimitedToVerificationData=true

PrivateCertificateFileProtected=true

CertificateCannotBeForgedByClient=true

##################################################
################ LIBRARY #########################
##################################################

book_categories

PublicRead=true
SuperAdminWrite=true

books

PublicMetadataRead=true
SuperAdminWrite=true

book_files

PrivateOrAuthorized=true

bookmarks

OwnerOnly=true

##################################################
################ LEGALCONNECT ####################
##################################################

posts

AuthenticatedReadAccordingToVisibility=true

OwnerWrite=true

comments

AuthenticatedWriteAccordingToRules=true

likes

OneLikePerUserPerPost=true

connections

ParticipantOnly=true

messages

SenderOrRecipientOnly=true

jobs

LawFirmOwnerWrite=true

PublicReadWhenPublished=true

job_applications

ApplicantReadOwn=true

EmployerReadOwnJobApplications=true

ApplicantCannotReadOtherApplicants=true

##################################################
################ LEGALDESK #######################
##################################################

chat_sessions

user_id=auth.uid()

OwnerOnly=true

chat_messages

SessionOwnerOnly=true

documents

OwnerOnly=true

document_embeddings

OwnerOnlyThroughDocument=true

AIContextMustRespectRLS=true

RAGQueriesMustFilterByUserAuthorization=true

##################################################
################ STORAGE #########################
##################################################

StorageBucketsMustHaveDefinedPurpose=true

RecommendedBuckets

avatars
verification-documents
course-videos
course-resources
book-files
book-covers
resumes
job-documents
chat-documents
certificates

##################################################
############ STORAGE SECURITY ####################
##################################################

PrivateBuckets

verification-documents
resumes
job-documents
chat-documents
certificates
book-files

PublicOrControlledBuckets

avatars
book-covers

AccessThroughStoragePolicies=true

SignedURLsForPrivateFiles=true

SignedURLExpirationDefined=true

NoPermanentPrivateFileURLs=true

##################################################
################ FILE VALIDATION #################
##################################################

Validate

MIMEType
Extension
FileSize
Ownership
StoragePath
UploadPermission

Reject

ExecutableFiles
UnexpectedFormats
OversizedFiles
PathTraversal
InvalidOwnership

ClientValidationNotSufficient=true

##################################################
################ STORAGE OWNERSHIP ###############
##################################################

StoragePathMustContainAuthorizedOwnerReference=true

Example

avatars/{user_id}/avatar

verification-documents/{user_id}/...

resumes/{user_id}/...

chat-documents/{user_id}/...

PolicyMustVerifyAuthenticatedUser=true

ServiceRoleUsedOnlyServerSide=true

##################################################
################ DATABASE CONSTRAINTS ############
##################################################

Use

PRIMARYKEY
FOREIGNKEY
UNIQUE
NOTNULL
CHECK
INDEX

WhereApplicable

CriticalBusinessRulesEnforcedAtDatabaseLevel=true

Examples

UniqueBarCouncilEnrollment=true

UniqueGSTIN=true

UniqueCIN=true

UniqueLLPIN=true

UniquePANWhenRequired=true

UniqueEnrollmentPerStudentPerCourse=true

UniqueApplicationPerUserPerJob=true

UniqueBookmarkPerUserPerReference=true

UniqueConnectionPair=true

##################################################
################ TIMESTAMPS ######################
##################################################

created_at=Required

updated_at=Required

reviewed_at=RequiredWhenReviewed

published_at=RequiredWhenPublished

completed_at=RequiredWhenCompleted

UseUTC=true

ServerGeneratedTimestamps=true

##################################################
################ DATABASE FUNCTIONS ##############
##################################################

UseDatabaseFunctionsWhenNeededFor

Authorization
Counters
AtomicUpdates
StateTransitions
Verification
CertificateGeneration
AuditOperations

CriticalFunctionsMustValidateCaller=true

SecurityDefinerFunctionsMustBeReviewed=true

SearchPathExplicitlyControlled=true

NoUnsafeDynamicSQL=true

##################################################
################ TRANSACTIONS ####################
##################################################

TransactionRequiredFor

EnrollmentCreation
QuizSubmission
CertificateGeneration
VerificationApproval
VerificationRejection
ConnectionAcceptance
JobApplication
CriticalAdminStateChange

TransactionFailure=ROLLBACK

NoPartialCriticalState=true

##################################################
################ RPC SECURITY ####################
##################################################

RPCFunctionsMustValidate

Authentication
Authorization
Ownership
Input
State

NoPublicRPCForSensitiveOperation=true

SensitiveRPCMustCheckAuthUID=true

##################################################
################ EDGE FUNCTIONS ##################
##################################################

UseEdgeFunctionsFor

GeminiRequests
ProtectedServerOperations
RSSRefreshWhenIntegrated
CertificateGenerationWhenRequired
SignedProcessing
AdministrativeServerOperationsWhenRequired

EdgeFunctionsMustValidateAuth=true

EdgeFunctionsMustNotExposeSecrets=true

ErrorsMustNotExposeSecrets=true

##################################################
################ GEMINI SECURITY #################
##################################################

GEMINI_API_KEY=ServerOnly

UserPromptValidated=true

UserAuthorizationCheckedBeforeDocumentContext=true

RAGContextFilteredBeforeGemini=true

PrivateDocumentContextNeverCrossUser=true

AIOutputNeverTrustedAsAuthorization=true

AIOutputNeverDirectlyExecutesDatabaseMutation=true

##################################################
################ NOTIFICATIONS ###################
##################################################

notifications

user_id=Recipient

OwnerReadOnly=true

ServerCreatedForSystemEvents=true

ClientCannotCreatePrivilegedNotification=true

##################################################
################ AUDIT LOG #######################
##################################################

audit_logs

RequiredFor

SuperAdminActions
VerificationDecisions
RoleChanges
SensitiveAdministrativeChanges
SecurityEvents

Store

actor_id
action
target_type
target_id
metadata
created_at

NoPasswords=true

NoSecrets=true

NoFullDocuments=true

##################################################
################ INDEXES #########################
##################################################

IndexWhereNeededFor

user_id
created_at
status
category_id
instructor_id
course_id
job_id
application_id
verification_status
searchableFields

IndexesMustFollowActualQueryPatterns=true

NoUnnecessaryIndexes=true

##################################################
################ SEARCH ##########################
##################################################

SearchMustRespectRLS=true

SearchResultsCannotBypassAuthorization=true

PrivateDocumentsExcludedFromUnauthorizedSearch=true

PublicSearchOnlyReturnsPublicFields=true

##################################################
################ REALTIME ########################

RealtimeOnlyForApprovedUseCases=true

PrivateChannelsAuthorizationRequired=true

MessagesPrivate=true

NotificationsPrivate=true

NoPrivateDataBroadcastToUnauthorizedClients=true

##################################################
################ SEED DATA #######################
##################################################

SeedDataMustUseFinalSchema=true

SeedDataMustRespectConstraints=true

SeedDataMustRespectRLS=true

RequiredSamples

OneGeneralPublic
OneLawStudent
OneLawyer
OneLawFirm
OneApprovedInstructor
OneCourse
OneCategory
OneLesson
OneVideo
OneQuiz
OneCertificate
OneBook
OneJob
OneJobApplication
OnePost
OneConnection
OneMessage
OneBookmark
OneNotification

SamplesMustBeClearlyMarkedAsSampleData=true

##################################################
################ LEGAL EYES ######################
##################################################

LegalEyesExistingSupabaseMustRemainSeparateForNow=true

DoNotMergeLegalEyesDatabaseYet=true

DoNotCopyLegalEyesTablesIntoMainDatabase=true

DoNotCopyLegalEyesRSSFunctionsIntoMainProject=true

MainPlatformLegalEyesEntryOnly=true

FutureMigrationRequiresExplicitApproval=true

##################################################
################ MIGRATIONS #####################
##################################################

MigrationSequenceMustBeOrdered=true

NeverEditAlreadyAppliedMigration=true

NewChange=NewMigration

EveryMigrationTestedBeforeProduction=true

RollbackStrategyDefinedForCriticalMigration=true

ProductionBackupBeforeMajorMigration=true

##################################################
################ LOCAL DEVELOPMENT ###############
##################################################

UseSupabaseLocalWhenPractical=true

ApplyMigrationsLocallyFirst=true

TestRLSLocally=true

TestStoragePoliciesLocally=true

SeedDevelopmentData=true

ProductionSecretsNeverCommitted=true

##################################################
################ PRODUCTION CHECK ################
##################################################

BeforeDeploymentVerify

Auth
Database
Migrations
RLS
Storage
StoragePolicies
Functions
Secrets
Indexes
Constraints
Triggers
RPC
Realtime
SeedData
Backups

##################################################
################ FAILURE RULES ###################
##################################################

SupabaseUnavailable

↓

ShowErrorState

↓

RetryWhenSafe

↓

DoNotFakeSuccess

DatabaseFailure

↓

RollbackCriticalTransaction

StorageFailure

↓

NoDatabaseRecordClaimingSuccessfulUpload

AuthFailure

↓

ProtectedAccessDenied

EdgeFunctionFailure

↓

SafeError

NoSecretExposure

##################################################
################ ABSOLUTE RULES ##################

RLSNeverDisabledForFeatureDevelopment=true

ServiceRoleNeverUsedInFrontend=true

PasswordsNeverStoredManually=true

SecretsNeverCommitted=true

PrivateBucketsNeverPublic=true

ClientNeverSetsTrustedRole=true

ClientNeverSetsApprovalStatus=true

ClientNeverSetsCertificateEligibility=true

ClientNeverSetsOwnership=true

ClientNeverBypassesRLS=true

SensitiveIdentifiersNeverPublicByDefault=true

NoDuplicateSupabaseArchitecture=true

NoDuplicateAuthSystem=true

NoDuplicateRoleSystem=true

NoDuplicateDatabaseSource=true

##################################################
################ FINAL ACCEPTANCE ################

SupabaseImplementationAcceptedOnlyWhen

AuthenticationWorks

AND

DatabaseSchemaWorks

AND

MigrationsWork

AND

RLSWorks

AND

StorageWorks

AND

StoragePoliciesWork

AND

RoleAuthorizationWorks

AND

VerificationWorks

AND

AdminControlsWork

AND

AIAuthorizationWorks

AND

SampleDataWorks

AND

CriticalTransactionsAreAtomic

AND

SecurityTestsPass

AND

PrivacyTestsPass

AND

NoServiceRoleLeakExists

AND

LegalEyesRemainsSeparate

##################################################
################ END FILE ########################
##################################################
