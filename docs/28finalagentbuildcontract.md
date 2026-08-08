#28_FINAL_AGENT_BUILD_CONTRACT

##PURPOSE

ThisDocumentIsTheFinalImplementationContract=true
AllPreviousMDsAreAuthoritative=true
BuildFromRequirementsNotAssumptions=true
NoFeatureDrift=true
NoUnauthorizedFeatureChanges=true

##################################################
################ SOURCE OF TRUTH #################
##################################################

ImplementationMustFollowAllApprovedMDs=true

Priority

SecurityRequirements

> RoleAndPermissionRequirements
>
> DatabaseAndRLSRequirements
>
> FunctionalRequirements
>
> UIUXRequirements
>
> SampleDataRequirements

IfDocumentsAppearToConflict

Stop

IdentifyConflict

UseMostRecentExplicitDecision

NeverInventResolution=true

##################################################
################ BUILD PRINCIPLES ################
##################################################

BuildProductionQualityApplication=true

UseRealBackend=true

UseRealDatabase=true

UseRealAuthentication=true

UseRealStorage=true

UseRealRLS=true

UseRealAPIIntegration=true

NoFakeBackend=true

NoHardcodedDatabase=true

NoFakeAuthentication=true

NoFakePermissions=true

NoMockDataAsProductionData=true

NoStaticDashboardOnly=true

##################################################
################ SUPABASE ########################
##################################################

SupabaseIsPrimaryBackend=true

UseSupabaseAuth=true

UseSupabasePostgreSQL=true

UseSupabaseStorage=true

UseSupabaseRLS=true

UseSupabaseEdgeFunctionsWhenRequired=true

MigrationsVersionControlled=true

DatabaseSchemaVersionControlled=true

RLSPoliciesVersionControlled=true

StoragePoliciesVersionControlled=true

EnvironmentVariablesRequired=true

ServiceRoleKeyServerSideOnly=true

FrontendUsesAnonKeyOnly=true

NeverDisableRLSForConvenience=true

##################################################
################ AUTHENTICATION ##################
##################################################

AuthenticationMustUseSupabase=true

Registration

↓

Authentication

↓

FirstProfileCompletion

↓

RoleSpecificDetailsWhenRequired

↓

VerificationWhenRequired

↓

Dashboard

DoNotSkipRequiredProfileCompletion=true

DoNotCreateDuplicateProfiles=true

SessionPersistedSafely=true

LogoutMustClearProtectedAccess=true

##################################################
################ ROLE MODEL ######################
##################################################

SupportedRoles

GENERAL_PUBLIC
LAW_STUDENT
LAWYER
LAW_FIRM
INSTRUCTOR
SUPERADMIN

RoleMustComeFromTrustedDatabaseState=true

FrontendRoleSelectorCannotGrantPrivileges=true

RoleChangesRequireAuthorizedBackendOperation=true

##################################################
################ VERIFICATION ####################
##################################################

ProfessionalVerificationMustFollow

21_VERIFICATION_AND_ELIGIBILITY_MASTER

RequiredIdentifiersMustBeValidated=true

BarCouncilCriteriaMustBeImplemented=true

GSTINCriteriaMustBeImplemented=true

CINCriteriaMustBeImplemented=true

LLPINCriteriaMustBeImplemented=true

PANCriteriaMustBeImplemented=true

StudentVerificationCriteriaMustBeImplemented=true

ProfessionalDocumentsProtected=true

VerificationStatusServerControlled=true

VerificationDecisionsAudited=true

##################################################
################ SUPERADMIN ######################
##################################################

SuperAdminIsNotPubliclyRegistrable=true

SuperAdminCreationIsControlled=true

SuperAdminCanManageApprovedAdministrativeAreas=true

SuperAdminCanReviewVerification=true

SuperAdminCanApproveVerification=true

SuperAdminCanRejectVerification=true

SuperAdminCanApproveInstructor=true

SuperAdminCanRejectInstructor=true

SuperAdminCanManageLibrary=true

SuperAdminCanManageRequiredAdministrativeContent=true

SuperAdminActionsAudited=true

SuperAdminCannotBeCreatedByFrontendRoleSelection=true

##################################################
############### INSTRUCTOR STUDIO ################
##################################################

InstructorStudioExists=true

InstructorStudioIsSeparateFromStudentLearningUI=true

InstructorStudioAccessRequiresApproval=true

InstructorStudioIsNotAvailableToUnapprovedUsers=true

ApprovedInstructorCan

CreateCourse
EditCourse
ManageLessons
ManageVideos
ManageNotes
ManageResources
CreateQuiz
ManageQuiz
ViewCourseAnalytics

InstructorCannot

ModifyAnotherInstructorCourse
ModifySuperAdminData
ApproveOwnInstructorApplication
GrantInstructorRole
ModifyRLS

##################################################
################ LEGALLEARN ######################
##################################################

LegalLearnMustProvide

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

EveryMajorFeatureMustHaveWorkingSample=true

SampleCourseMustContain

Course
Category
Instructor
Lessons
Video
Notes
Resources
Quiz
CertificatePath

##################################################
################ LEGALCONNECT ####################
##################################################

LegalConnectMustProvide

Profiles
Feed
Posts
Connections
Messages
Jobs
JobApplications
Bookmarks
Notifications

RoleSpecificActionsMustBeEnforced=true

LawFirmsCanCreateJobs=true

LawyersCanApplyForJobs=true

DuplicateApplicationsBlocked=true

PrivateMessagesProtected=true

##################################################
################ LIBRARY #########################
##################################################

LibraryMustProvide

Categories
Books
BookDetails
ReaderOrViewer
DownloadWhenAuthorized
Bookmarks

SuperAdminControlsBookManagement=true

EveryCategoryNeedsAtLeastOneSample=true

EveryMajorBookUIStateMustBeTestable=true

##################################################
################ LEGALEYES #######################
##################################################

LegalEyesAlreadyExists=true

DoNotRebuildLegalEyes=true

DoNotCreateSecondLegalEyesImplementation=true

DoNotReplaceExistingLegalEyesUI=true

DoNotRecreateExistingRSSBackend=true

ForCurrentMainPlatform

LegalEyesButtonMustExist=true

LegalEyesDashboardEntryMustExist=true

LegalEyesModuleMustBeVisibleInUI=true

ActualIntegrationCanBeCompletedLater=true

UntilIntegration

ExistingLegalEyesProjectRemainsSeparate=true

NoNewLegalEyesDatabaseMustBeCreated=true

NoDuplicateRSSSystemMustBeCreated=true

##################################################
################ LEGALDESK #######################
##################################################

LegalDeskMustUseGeminiIntegration=true

AIRequestAuthenticated=true

AIRequestRateLimited=true

RAGAuthorizationRequired=true

PrivateDocumentsUserScoped=true

AIOutputCannotGrantPermissions=true

AIOutputCannotModifyDatabaseDirectly=true

LegalDisclaimerDisplayed=true

AIUnavailableMustHaveFallbackErrorState=true

NoPrivateCrossUserRetrieval=true

##################################################
################ SAMPLE DATA #####################
##################################################

EveryFeatureHasSample=true

SamplesAreRealDatabaseRecords=true

SamplesMustRespectRLS=true

SamplesMustUseFinalSchema=true

SamplesMustBeVisuallyComplete=true

NoBrokenSampleLinks=true

NoPlaceholderCards=true

RequiredSamples

GeneralPublicProfile
LawStudentProfile
LawyerProfile
LawFirmProfile
InstructorProfile
Course
CourseCategory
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
LegalDeskChat
SuperAdminReview

##################################################
################ UI STATES #######################
##################################################

EveryFeatureMustHave

LoadingState
SuccessState
EmptyState
ErrorState
UnauthorizedState
DisabledStateWhenRequired

EveryFormMustHave

Validation
SubmittingState
SuccessFeedback
FailureFeedback

EveryListMustHave

Loading
Empty
Error
PaginationOrAppropriateLoading

##################################################
################ RESPONSIVE #####################
##################################################

DesktopSupported=true

LaptopSupported=true

TabletSupported=true

MobileSupported=true

NoHorizontalOverflow=true

NoBrokenNavigation=true

NoUnreadableText=true

NoOverlappingControls=true

##################################################
################ SECURITY ########################
##################################################

Follow

23_SECURITY_AND_THREAT_MODEL

NoFrontendOnlySecurity=true

NoRLSBypass=true

NoServiceRoleFrontend=true

NoIDOR=true

NoPrivilegeEscalation=true

NoSensitiveDataLeak=true

NoUnsafeFileUpload=true

NoUnprotectedAdminRoute=true

NoPromptInjectionPrivilege=true

##################################################
################ EDGE CASES #####################
##################################################

Follow

26_EDGE_CASES_AND_FAILURE_HANDLING

AllCriticalWorkflowsMustHandle

DuplicateRequests
NetworkFailure
DatabaseFailure
StorageFailure
AIFailure
InvalidInput
UnauthorizedAccess
ConcurrentActions
ExpiredSessions
InvalidStateTransitions

##################################################
################ DATA PRIVACY ####################
##################################################

Follow

27_DATA_LIFECYCLE_AND_PRIVACY

PrivateDataMustRemainPrivate=true

SensitiveIdentifiersProtected=true

VerificationDocumentsPrivate=true

UserDeletionSupported=true

RetentionRulesFollowApprovedSpecification=true

##################################################
################ TESTING #########################
##################################################

Follow

24_TEST_CASES_AND_ACCEPTANCE_CRITERIA

NoFeatureIsCompleteUntil

PositiveTestsPass
NegativeTestsPass
RoleTestsPass
RLS testsPass
SecurityTestsPass
ResponsiveTestsPass
EdgeCasesPass
SampleDataPass

##################################################
################ TRACEABILITY ####################
##################################################

Follow

25_REQUIREMENTS_TRACEABILITY_MATRIX

EveryFeatureMustMapTo

Requirement
UI
API
Database
RLS
Role
Test

NoOrphanRequirement=true

NoOrphanFeature=true

NoOrphanTest=true

##################################################
################ DATABASE ########################
##################################################

Follow

22_DATABASE_SCHEMA_MASTER

NeverInventDuplicateTables=true

NeverCreateDuplicateRoleSystems=true

NeverCreateDuplicateAuthenticationSystems=true

ForeignKeysRequired=true

UniqueConstraintsRequired=true

IndexesRequiredWhereNeeded=true

TransactionsRequiredForCriticalStateChanges=true

##################################################
################ API RULES #######################
##################################################

EveryProtectedAPIRequiresAuthentication=true

EveryProtectedAPIRequiresAuthorization=true

EveryInputValidated=true

EveryCriticalMutationServerValidated=true

EveryMutationReturnsClearResult=true

ErrorsUseConsistentFormat=true

NoSensitiveInformationInErrors=true

##################################################
################ STORAGE #########################
##################################################

EveryStorageBucketMustHaveDefinedPurpose=true

SensitiveBucketsPrivate=true

StoragePoliciesRequired=true

SignedURLsUsedWhenAppropriate=true

UploadedFilesValidated=true

OrphanFilesCleaned=true

##################################################
################ CODE QUALITY ####################
##################################################

ReusableComponents=true

ReusableValidation=true

ReusableAPIHelpers=true

ReusableDatabaseHelpers=true

NoRepeatedSecurityLogic=true

NoDeadCode=true

NoUnusedSecrets=true

NoHardcodedProductionCredentials=true

NoHardcodedUserPermissions=true

NoDuplicatedBusinessRules=true

##################################################
################ ERROR HANDLING ##################
##################################################

GlobalErrorHandling=true

ReadableUserErrors=true

InternalErrorsLogged=true

NoStackTraceToUsers=true

NoSilentFailure=true

NoFalseSuccess=true

##################################################
################ DEPLOYMENT ######################
##################################################

ProductionEnvironmentVariablesConfigured=true

ProductionSupabaseProjectConfigured=true

ProductionRLSVerified=true

ProductionStoragePoliciesVerified=true

ProductionAuthenticationVerified=true

ProductionCORSVerified=true

ProductionHTTPS=true

DatabaseMigrationsAppliedInOrder=true

EdgeFunctionsDeployedWhenRequired=true

##################################################
################ AI AGENT WORKFLOW ###############
##################################################

BeforeCoding

ReadAllRelevantMDs

↓

IdentifyDependencies

↓

CheckDatabaseRequirements

↓

CheckRoleRequirements

↓

CheckRLSRequirements

↓

CheckSecurityRequirements

↓

CheckUIRequirements

↓

CheckTests

↓

Implement

AfterImplementation

RunMigrations

↓

VerifyRLS

↓

VerifyStorage

↓

VerifyAPI

↓

VerifyUI

↓

InsertSampleData

↓

RunTests

↓

FixFailures

↓

RecheckTraceability

##################################################
################ CHANGE CONTROL ##################
##################################################

DoNotChangeApprovedRequirementsWithoutExplicitInstruction=true

DoNotRemoveExistingFeatureWithoutExplicitInstruction=true

DoNotReplaceExistingArchitectureForConvenience=true

DoNotIntroduceNewTechnologyWithoutApproval=true

DoNotCreateDuplicateModules=true

DoNotCreateDuplicateAuthentication=true

DoNotCreateDuplicateSupabaseProjectsUnlessExplicitlyRequired=true

DoNotRebuildLegalEyes=true

##################################################
################ UI CONSISTENCY ##################
##################################################

UseApprovedDesignSystem=true

PreserveModuleSpecificVisualIdentity=true

MaintainConsistent

Typography
Spacing
Buttons
Forms
Cards
Navigation
Modals
LoadingStates
EmptyStates
ErrorStates

DoNotIntroduceRandomColors=true

DoNotIntroduceRandomFonts=true

DoNotIntroduceUnapprovedLayouts=true

##################################################
################ FINAL BUILD CHECK ###############
##################################################

BeforeReleaseVerify

Authentication

ProfileCompletion

Roles

Verification

BarCouncilCriteria

GSTINCriteria

CINCriteria

LLPINCriteria

PANCriteria

SuperAdmin

InstructorStudio

LegalLearn

LegalConnect

LegalEyesEntry

Library

LegalDesk

AI

RAG

Courses

Videos

Quizzes

Certificates

Books

LawyerProfiles

Jobs

Applications

Messages

Connections

Bookmarks

Notifications

Supabase

Database

Storage

RLS

Security

Privacy

SampleData

ResponsiveUI

ErrorHandling

Testing

Traceability

##################################################
################ ABSOLUTE RULES ##################

DoNotFakeFeatures=true

DoNotSkipBackend=true

DoNotSkipRLS=true

DoNotSkipValidation=true

DoNotSkipSecurity=true

DoNotSkipSampleData=true

DoNotSkipErrorStates=true

DoNotSkipMobileUI=true

DoNotExposeSensitiveData=true

DoNotInventRoles=true

DoNotInventProfessionalCriteria=true

DoNotBypassSuperAdminApproval=true

DoNotAllowSelfApproval=true

DoNotRebuildLegalEyes=true

DoNotCreateDuplicateSystems=true

DoNotMarkIncompleteFeatureAsComplete=true

##################################################
################ FINAL ACCEPTANCE ################

TheProjectIsCompleteOnlyWhen

AllApprovedRequirementsImplemented

AND

AllRequiredDatabaseObjectsImplemented

AND

AllRLSPoliciesImplemented

AND

AllRolesCorrect

AND

AllVerificationRulesCorrect

AND

AllCriticalWorkflowsTested

AND

AllSecurityTestsPass

AND

AllSamplesWork

AND

AllMajorUIStatesWork

AND

LegalEyesEntryExists

AND

NoCriticalKnownBugRemains

AND

TraceabilityIsComplete

##################################################
################ END CONTRACT ####################
##################################################
