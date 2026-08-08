#31 DEVELOPER EXECUTION WORKFLOW

## PURPOSE

This file defines how the AI coding agent must execute the approved project specification.

All existing MD files inside FINALLLEGALMD are authoritative project documentation.

Read the relevant MD files before making implementation decisions.

Do not invent missing requirements.
Do not create a different version of the project.
Do not rebuild an existing module when it already exists.
Do not silently remove approved functionality.
Do not silently replace approved technology.
Do not mark incomplete functionality as complete.

##################################################
################ DOCUMENT SOURCE #################
##################################################

00 productrules .md
01 projectstruct
02 database master.md
03 storagemaster
04 autand profilesetup.md
05 notifndemailcerti.md
06 dashboardandnav sys.md
07 legallearn.md
08 legalconnect.md
09 legaldesk.md
10 superadmin .md
11 sampledataanddemocontent.md
12 uiuxsystem.md
13 aisystemandrag.md
14 samplecontentmaster.md
15 validationsandbusinessrules.md
16 apiandbackendmaster.md
17 supabaseandrlspolicies.md
18 folderstructurmaster.md
19 deploymentmaster.md
20 completesysflowmaster.md
21 verificationandeligibilitymaster.md
22 databaseschemamaster.md
23 securityvandthreatmodel.md
24 testcasesandacceptancecriteria.md
25 requirementsandtraceabilitymatrix.md
26edgecasespecification.md
27datalifecycleandprivacy.md
28finalagentbuildcontract.md
29supabaseimplementationmaster.md
30deploymentand releasemaster.md

These are the actual project documentation filenames.

Use these filenames exactly when referring to the project documentation.

##################################################
################ DOCUMENT READING ################
##################################################

BeforeImplementation

ReadAllRelevantMDs=true
ReadProjectStructure=true
ReadDatabaseRequirements=true
ReadStorageRequirements=true
ReadAuthenticationRequirements=true
ReadProfileRequirements=true
ReadDashboardRequirements=true
ReadLegalLearnRequirements=true
ReadLegalConnectRequirements=true
ReadLegalDeskRequirements=true
ReadSuperAdminRequirements=true
ReadSampleDataRequirements=true
ReadUIUXRequirements=true
ReadAISystemRequirements=true
ReadValidationRequirements=true
ReadAPIRequirements=true
ReadSupabaseRequirements=true
ReadFolderStructureRequirements=true
ReadDeploymentRequirements=true
ReadCompleteSystemFlow=true
ReadVerificationRequirements=true
ReadDatabaseSchema=true
ReadSecurityRequirements=true
ReadTestRequirements=true
ReadTraceabilityRequirements=true
ReadEdgeCaseRequirements=true
ReadPrivacyRequirements=true
ReadFinalBuildContract=true
ReadSupabaseImplementation=true
ReadDeploymentReleaseRequirements=true

DoNotImplementFromOnlyOneMD=true

##################################################
################ DOCUMENT PRIORITY ################
##################################################

IfTwoRequirementsAppearToConflict

FirstCheckTheMostSpecificRelevantMD

ThenCheck

00 productrules .md
28finalagentbuildcontract.md
29supabaseimplementationmaster.md
30deploymentand releasemaster.md

ThenCheckTheMDSpecificToTheFeature.

NeverResolveConflictsByGuessing=true
IfConflictCannotBeResolved=StopAndIdentifyConflict

##################################################
################ PROJECT INSPECTION ##############
##################################################

BeforeChangingCode

InspectCurrentRepository=true
InspectExistingFolders=true
InspectExistingFiles=true
InspectPackageConfiguration=true
InspectEnvironmentConfiguration=true
InspectSupabaseConfiguration=true
InspectExistingRoutes=true
InspectExistingComponents=true
InspectExistingDatabase=true
InspectExistingStorage=true
InspectExistingLegalEyes=true
InspectExistingAuthentication=true
InspectExistingDesign=true

DoNotDeleteExistingWorkingCodeWithoutRequirement=true

##################################################
################ LEGAL EYES ######################
##################################################

LegalEyesAlreadyExists=true
LegalEyesMustNotBeRebuilt=true
LegalEyesMustNotBeDuplicated=true
LegalEyesExistingSupabaseRemainsSeparate=true
DoNotCreateSecondLegalEyesRSSSystem=true
DoNotCreateSecondLegalEyesDatabase=true
DoNotCreateSecondLegalEyesSupabase=true
DoNotCopyLegalEyesBackendIntoMainProject=true

MainProjectMustContainLegalEyesUIEntry=true
MainProjectMustContainLegalEyesDashboardEntry=true
MainProjectMustContainLegalEyesNavigationEntry=true

ActualBackendMergeCanRemainFutureWork=true

##################################################
################ BUILD ORDER #####################
##################################################

PHASE_01=ProjectInspection
PHASE_02=FolderAndArchitectureSetup
PHASE_03=SupabaseConfiguration
PHASE_04=DatabaseMigrations
PHASE_05=RLSAndStoragePolicies
PHASE_06=Authentication
PHASE_07=ProfileCompletion
PHASE_08=RoleSystem
PHASE_09=Verification
PHASE_10=DashboardAndNavigation
PHASE_11=LegalLearn
PHASE_12=InstructorStudio
PHASE_13=LegalConnect
PHASE_14=Library
PHASE_15=LegalDesk
PHASE_16=SuperAdmin
PHASE_17=Notifications
PHASE_18=Bookmarks
PHASE_19=LegalEyesEntry
PHASE_20=SampleData
PHASE_21=Testing
PHASE_22=Deployment

##################################################
################ DATABASE FIRST #################
##################################################

BeforeBuildingDatabaseDependentUI

Determine

Tables
Relationships
PrimaryKeys
ForeignKeys
Constraints
Indexes
Triggers
Functions
RLS
Storage
StoragePolicies
Ownership
RoleAccess

DatabaseMustSupportUI=true
UIMustNotInventDatabaseBehavior=true

##################################################
################ SUPABASE #######################
##################################################

SupabaseIsPrimaryBackend=true
UseSupabaseAuth=true
UseSupabasePostgreSQL=true
UseSupabaseStorage=true
UseSupabaseRLS=true
UseSupabaseFunctionsWhenRequired=true

EveryApplicationTableRequiresRLS=true
EveryPrivateStorageBucketRequiresPolicy=true
ServiceRoleKeyNeverFrontend=true
GeminiAPIKeyNeverFrontend=true
NoSecurityBypassForDevelopment=true

##################################################
################ AUTHENTICATION #################
##################################################

AuthenticationFlow

Register
→ SupabaseAuth
→ ProfileCreated
→ ProfileCompletionChecked
→ RoleChecked
→ VerificationCheckedWhenRequired
→ Dashboard

ProtectedRoutesRequireAuthentication=true
ProtectedAPIsRequireAuthentication=true
ProtectedDatabaseOperationsRequireRLS=true
LogoutMustTerminateProtectedSessionAccess=true

##################################################
################ PROFILE COMPLETION #############
##################################################

FirstTimeUser

→ ProfileCompletion
→ RoleSpecificInformation
→ VerificationWhenRequired
→ Dashboard

ProfileCompletionCannotBeSkippedWhenRequired=true
ProfileCompletionCannotBeBypassedThroughURL=true
ProfileCompletionCannotBeBypassedThroughAPI=true
RequiredFieldsMustFollowRoleRules=true
OptionalFieldsRemainOptional=true

##################################################
################ ROLE SYSTEM ####################
##################################################

SupportedRoles

GENERAL_PUBLIC
LAW_STUDENT
LAWYER
LAW_FIRM
INSTRUCTOR
SUPERADMIN

RoleMustBeTrustedFromBackend=true
FrontendRoleSelectorCannotGrantPermissions=true
RolePermissionsMustBeEnforcedAtBackend=true
RolePermissionsMustBeEnforcedByRLS=true

##################################################
################ VERIFICATION ###################
##################################################

VerificationFlow

Application
→ Documents
→ Validation
→ Pending
→ SuperAdminReview
→ Approved / Rejected / ResubmissionRequired / Revoked

ProfessionalVerificationMustIncludeRequiredCriteria=true
RequiredProfessionalIdentifiers

BarCouncilEnrollmentNumber
StateBarCouncil
GSTIN
CIN
LLPIN
PAN

ValidationMustBeServerSide=true
SensitiveDocumentsPrivate=true
ApprovalMustBeAuthorized=true
SelfApprovalBlocked=true

##################################################
################ LEGAL LEARN ####################
##################################################

LegalLearnMustInclude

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

EveryMajorFeatureRequiresSample=true
SampleCourseMustBeFullyNavigable=true
SampleCourseMustDemonstrateFinalUI=true

##################################################
################ INSTRUCTOR STUDIO ##############
##################################################

InstructorApplication
→ SuperAdminReview
→ Approval
→ InstructorStudio
→ CreateCourse
→ CreateLessons
→ AddVideos
→ AddNotes
→ AddResources
→ CreateQuiz
→ PublishCourse

InstructorApprovalRequired=true
InstructorCannotApproveSelf=true
InstructorCannotModifyAnotherInstructorCourse=true
InstructorCannotModifySuperAdminData=true

##################################################
################ LEGAL CONNECT ##################
##################################################

LegalConnectMustInclude

Profiles
Feed
Posts
Connections
Messages
Jobs
JobApplications
Bookmarks
Notifications

LawFirmCanCreateJobs=true
LawyerCanApplyForJobs=true
DuplicateApplicationsBlocked=true
PrivateMessagesProtected=true
UnauthorizedConnectionActionsBlocked=true

##################################################
################ LIBRARY ########################

LibraryMustInclude

Categories
Books
BookDetails
ReaderOrViewer
DownloadsWhenAuthorized
Bookmarks

BookManagementControlledBySuperAdmin=true
UnauthorizedPrivateFileAccessBlocked=true

##################################################
################ LEGAL DESK #####################

LegalDeskMustInclude

Chat
ChatHistory
DocumentUpload
DocumentProcessing
Gemini
RAG
PrivateDocumentContext
Disclaimer
ChatDeletion

EveryAIRequestMustRespectAuthorization=true
PrivateDocumentsMustRemainUserScoped=true
GeminiSecretsServerSide=true
AIOutputCannotGrantPermissions=true

##################################################
################ SUPERADMIN #####################

SuperAdminMustBeControlled=true
SuperAdminCannotBeCreatedByNormalRegistration=true
SuperAdminCanPerformApprovedAdministrativeOperations=true
SuperAdminActionsMustBeAudited=true
SuperAdminCanReviewVerification=true
SuperAdminCanReviewInstructorApplications=true
SuperAdminCanManageApprovedAdministrativeContent=true
SuperAdminCannotBypassSecurityPolicies=true

##################################################
################ DASHBOARD ######################

DashboardMustReflectAuthenticatedUserRole=true
NavigationMustReflectRolePermissions=true
HiddenUIIsNotSecurity=true
BackendAuthorizationStillRequired=true

RequiredModuleEntries

LegalLearn
LegalConnect
LegalDesk
Library
LegalEyes
Notifications
Bookmarks

RoleSpecificFeaturesMustAppearOnlyWhenAuthorized=true

##################################################
################ SAMPLE DATA ####################

EveryMajorFeatureMustHaveSample=true
SamplesMustUseActualDatabaseSchema=true
SamplesMustRespectRLS=true
SamplesMustBeVisibleOnlyWhereAuthorized=true
SamplesMustDemonstrateActualUI=true

RequiredSamples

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
SuperAdminReview

##################################################
################ UI IMPLEMENTATION ##############

EveryMajorPageMustHave

LoadingState
SuccessState
EmptyState
ErrorState
UnauthorizedState

EveryFormMustHave

ValidationState
SubmittingState
SuccessState
FailureState

EveryListMustHave

LoadingState
EmptyState
ErrorState
PaginationOrLoadMoreWhenRequired

ResponsiveSupportRequired=true
Desktop=true
Laptop=true
Tablet=true
Mobile=true
NoHorizontalOverflow=true

##################################################
################ API WORKFLOW ###################

EveryProtectedMutation

Authenticate
→ Authorize
→ ValidateInput
→ ValidateOwnership
→ ValidateState
→ PerformOperation
→ ReturnSafeResponse

ClientCannotDefineTrustedOwnership=true
ClientCannotDefineTrustedRole=true
ClientCannotDefineVerificationApproval=true
ClientCannotDefineCertificateEligibility=true

##################################################
################ STORAGE WORKFLOW ###############

EveryUpload

Authenticate
→ Authorize
→ ValidateFileType
→ ValidateFileSize
→ ValidateOwnership
→ CreateSafePath
→ Upload
→ StoreMetadata
→ ReturnSafeResult

FailedUploadMustNotCreateFalseDatabaseSuccess=true
PrivateFilesRequireAuthorizedAccess=true
SignedURLsUsedWhenRequired=true

##################################################
################ AI WORKFLOW ####################

EveryAIRequest

Authenticate
→ ValidateRequest
→ AuthorizeUser
→ RetrieveAuthorizedContext
→ FilterContext
→ Gemini
→ ValidateResponse
→ ReturnResponse

RAGMustRespectRLS=true
NoCrossUserDocumentRetrieval=true
NoAPIKeyFrontend=true
NoAIControlledAuthorization=true

##################################################
################ SECURITY #######################

SecurityMustBeImplementedBeforeFeatureIsComplete=true

Check

Authentication
Authorization
RLS
IDOR
PrivilegeEscalation
FileUpload
PathTraversal
XSS
SQLInjection
RateLimiting
PromptInjection
RAGIsolation
SecretExposure
SensitiveDataExposure

NoCriticalSecurityFailureAllowedAtRelease=true

##################################################
################ TESTING ########################

AfterEveryMajorFeature

RunFunctionalTests=true
RunRoleTests=true
RunNegativeTests=true
RunRLSTests=true
RunSecurityTests=true
RunEdgeCaseTests=true
RunResponsiveTests=true
RunSampleDataTests=true

DoNotWaitUntilFinalStageToTestSecurity=true
DoNotWaitUntilFinalStageToTestRLS=true

##################################################
################ TRACEABILITY ###################

EveryFeatureMustMapTo

Requirement
UI
Database
API
RLS
Role
StorageWhenApplicable
Test

EverySecurityRequirementMustHaveTest=true
EveryRoleRequirementMustHaveTest=true
EveryVerificationRequirementMustHaveTest=true

##################################################
################ FAILURE HANDLING ###############

DatabaseFailure=NoFalseSuccess
StorageFailure=NoFalseUploadSuccess
AuthenticationFailure=NoProtectedAccess
GeminiFailure=SafeAIError
RLSFailure=UnauthorizedOrForbiddenState
NetworkFailure=RetryableErrorWhenSafe
MigrationFailure=StopDeployment
CriticalTestFailure=DoNotMarkComplete

##################################################
################ CHANGE CONTROL #################

IfARequirementNeedsChanging

DoNotChangeSilently=true
IdentifyRequirement=true
IdentifyAffectedFiles=true
ApplyApprovedChange=true
RetestAffectedFeatures=true
RetestSecurity=true
RetestRLS=true

DoNotCreateUnapprovedFeatures=true
DoNotRemoveApprovedFeatures=true

##################################################
################ CODE DISCIPLINE ################

DoNotCreateDuplicateComponents=true
DoNotCreateDuplicateAPIs=true
DoNotCreateDuplicateTables=true
DoNotCreateDuplicateRLSPolicies=true
DoNotCreateDuplicateStorageBuckets=true
DoNotCreateDuplicateAuthentication=true
DoNotCreateDuplicateRoleSystems=true
DoNotCreateDuplicateLegalEyes=true

ReuseExistingApprovedArchitecture=true
KeepCodeMaintainable=true
KeepBusinessRulesCentralized=true

##################################################
################ COMPLETION CHECK ################

BeforeCallingProjectComplete

ReadAllProjectMDsAgain=true

Verify

Authentication
ProfileCompletion
Roles
Dashboard
Navigation
Verification
BarCouncilCriteria
GSTINCriteria
CINCriteria
LLPINCriteria
PANCriteria
LegalLearn
InstructorStudio
LegalConnect
Library
LegalDesk
SuperAdmin
Notifications
Bookmarks
LegalEyesEntry
SampleData
Database
Supabase
RLS
Storage
AI
RAG
Security
Privacy
EdgeCases
Testing
Deployment

##################################################
################ LEGAL EYES CHECK ################

ExistingLegalEyesProjectIsPreserved=true
ExistingLegalEyesSupabaseIsPreserved=true
ExistingLegalEyesBackendIsPreserved=true
ExistingLegalEyesUIIsPreserved=true
MainApplicationContainsEntry=true
NoDuplicateLegalEyesImplementation=true

##################################################
################ FINAL BUILD RULE ################

TheAIBuilderMustNotSayImplemented

UntilTheFeatureHasBeen

Built
Connected
Authorized
Tested
Verified

AFeatureIsCompleteOnlyWhen

UIWorks
AND
BackendWorks
AND
DatabaseWorks
AND
RLSWorks
AND
AuthorizationWorks
AND
ValidationWorks
AND
ErrorStatesWork
AND
SampleDataWorks
AND
RelevantTestsPass

##################################################
################ ABSOLUTE RULES #################

ReadTheMDsBeforeCoding=true
UseActualFilenames=true
DoNotInventDocumentation=true
DoNotInventArchitecture=true
DoNotInventFeatures=true
DoNotInventRoles=true
DoNotInventProfessionalCriteria=true
DoNotSkipRLS=true
DoNotSkipValidation=true
DoNotSkipSecurity=true
DoNotSkipSampleData=true
DoNotSkipErrorStates=true
DoNotSkipResponsiveUI=true
DoNotRebuildLegalEyes=true
DoNotCreateDuplicateLegalEyes=true
DoNotExposeSecrets=true
DoNotUseServiceRoleInFrontend=true
DoNotTrustFrontendAuthorization=true
DoNotMarkIncompleteFeaturesComplete=true
DoNotClaimDeploymentSuccessWithoutVerification=true

##################################################
################ END FILE ########################
##################################################
