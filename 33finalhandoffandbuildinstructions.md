#33 FINAL HANDOFF AND BUILD INSTRUCTIONS

## PURPOSE

This file defines the final instructions given to the AI coding agent when beginning the actual project implementation.

The agent must treat the approved FINALLLEGALMD documentation as the source of truth.

Do not begin by improvising the application.

Do not simplify the approved architecture.

Do not replace approved requirements with generic alternatives.

##################################################
################ FIRST ACTION ####################
##################################################

BeforeWritingCode

InspectRepository

↓

LocateFINALLLEGALMD

↓

ReadAllApprovedMDs

↓

InspectExistingApplication

↓

InspectExistingSupabase

↓

InspectExistingLegalEyes

↓

CompareCurrentStateWithSpecification

↓

CreateImplementationChecklist

OnlyThenStartImplementation=true

##################################################
################ EXISTING PROJECT ################

IfWorkingCodeAlreadyExists

PreserveWorkingFunctionality=true

DoNotDeleteBlindly=true

DoNotReplaceWorkingArchitectureWithoutReason=true

DoNotCreateDuplicateFeatures=true

DoNotCreateDuplicateAuthentication=true

DoNotCreateDuplicateSupabase=true

DoNotCreateDuplicateLegalEyes=true

##################################################
################ LEGAL EYES ######################

LegalEyesIsAlreadyBuilt=true

ItsExistingSupabaseMustRemainSeparate=true

ItsExistingBackendMustRemainSeparate=true

ItsExistingRSSSystemMustRemainSeparate=true

ItsExistingDatabaseMustRemainSeparate=true

ItsExistingUIMustRemainIntact=true

MainProjectMustOnlyProvideApprovedEntryPoints

DashboardEntry=true

NavigationEntry=true

IntegrationBoundary=true

DoNotRebuildLegalEyes=true

##################################################
################ IMPLEMENTATION ##################

ImplementationMustFollowThisOrder

01 RepositoryInspection
02 DocumentationReview
03 ArchitectureVerification
04 Database
05 RLS
06 Storage
07 Authentication
08 ProfileCompletion
09 Roles
10 Verification
11 Dashboard
12 Navigation
13 LegalLearn
14 InstructorStudio
15 LegalConnect
16 Library
17 LegalDesk
18 SuperAdmin
19 Notifications
20 Bookmarks
21 LegalEyesEntry
22 SampleData
23 Testing
24 Deployment

##################################################
################ DATABASE #######################

BeforeCreatingTables

Read

02 database master.md

22 databaseschemamaster.md

29supabaseimplementationmaster.md

ThenImplement

Tables
Relationships
Constraints
Indexes
Triggers
Functions

ThenImplementRLS=true

ThenImplementDependentUI=true

##################################################
################ AUTH ###########################

AuthenticationMustUseApprovedSupabaseArchitecture=true

Flow

Register
→ Login
→ Profile
→ ProfileCompletion
→ Role
→ VerificationWhenRequired
→ Dashboard

NoProtectedFeatureMayDependOnlyOnFrontendChecks=true

##################################################
################ PROFILE ########################

EveryFirstTimeUserMustReceiveTheApprovedProfileCompletionFlow

ProfileFieldsMustFollowRoleRules=true

RequiredFieldsMustBeRequired=true

OptionalFieldsMustRemainOptional=true

DoNotInventAdditionalMandatoryFields=true

ProfessionalRolesMustSupportApprovedProfessionalCriteria=true

##################################################
################ VERIFICATION ###################

VerificationMustSupportApprovedCriteria

BarCouncilEnrollmentNumber
StateBarCouncil
GSTIN
CIN
LLPIN
PAN

VerificationMustSupport

Application
Upload
Validation
Pending
Review
Approval
Rejection
Resubmission
Revocation

VerificationDocumentsMustRemainPrivate=true

##################################################
################ UI #############################

Use12uiuxsystem.mdAsTheUIUXAuthority=true

DoNotCreateRandomColors=true

DoNotCreateRandomTypography=true

DoNotCreateRandomComponentStyles=true

AllModulesMustLookLikeOneProduct=true

ModuleDifferencesMustUseApprovedModuleStyling=true

DashboardMustBeConsistent=true

NavigationMustBeConsistent=true

##################################################
################ SAMPLE EXPERIENCE ##############

EveryMajorFeatureMustHaveAVisibleSample

ThePurposeOfSamplesIs

DemonstrateFeature
DemonstrateUI
DemonstrateInteraction
DemonstrateStates
DemonstrateNavigation

RequiredSampleAreas

Profiles
Courses
Lessons
Videos
Quizzes
Certificates
Books
Jobs
Applications
Posts
Connections
Messages
Notifications
Bookmarks
LegalDesk
Verification
SuperAdmin

SamplesMustUseActualComponents=true

SamplesMustNotBeFakeStaticScreensOnly=true

##################################################
################ LEGAL LEARN #####################

LegalLearnMustDemonstrate

Category
Course
Lesson
Video
Notes
Resource
Quiz
Progress
Certificate

SampleCourseMustBeCompleteEnoughToDemonstrateTheFullExperience=true

##################################################
################ LEGAL CONNECT ##################

LegalConnectMustDemonstrate

Profile
Feed
Post
Connection
Messaging
Job
Application
Bookmark
Notification

RoleRestrictionsMustBeVisibleInUIAndEnforcedInBackend=true

##################################################
################ LEGAL DESK #####################

LegalDeskMustDemonstrate

Chat
History
DocumentUpload
RAG
Gemini
PrivateContext
Disclaimer
DeleteChat

AIResponseMustNeverExposeAnotherUsersData=true

##################################################
################ SUPERADMIN #####################

SuperAdminMustDemonstrate

Dashboard
VerificationReview
InstructorReview
AdministrativeActions
AuditInformation

SuperAdminFunctionsMustBeProtectedByAuthenticationAuthorizationAndRLS=true

##################################################
################ DATABASE SECURITY ###############

EveryRelevantTableMustHaveRLS=true

EveryPrivateRecordMustHaveOwnershipRules=true

EveryRoleRestrictedRecordMustHaveRoleRules=true

FrontendVisibilityMustNeverBeTheOnlySecurityLayer=true

ServiceRoleKeyNeverFrontend=true

GeminiKeyNeverFrontend=true

##################################################
################ TESTING ########################

ForEveryMajorFeature

TestHappyPath=true
TestInvalidInput=true
TestUnauthorizedAccess=true
TestWrongRole=true
TestEmptyState=true
TestLoadingState=true
TestErrorState=true
TestRLS=true
TestResponsiveUI=true

ForSensitiveFeaturesAlsoTest

Privacy
Ownership
CrossUserAccess
PrivilegeEscalation

##################################################
################ FAILURE RULE ####################

IfSomethingDoesNotWork

DoNotHideIt

DoNotCreateFalseSuccess

DoNotDisableSecurity

DoNotRemoveValidation

DoNotBypassRLS

DoNotUseHardcodedFakeDataAsBackendReplacement

IdentifyCause

Fix

Retest

##################################################
################ REQUIREMENT TRACEABILITY ########

EveryImplementedFeatureMustBeTraceableToAnApprovedRequirement

Record

Feature
SourceMD
UI
Backend
Database
RLS
Storage
Test

NoUnapprovedFeature=true

NoUntrackedCriticalFeature=true

##################################################
################ FINAL REVIEW ###################

BeforeFinalCompletion

ReadAllApprovedMDsAgain=true

CompareImplementationAgainstDocumentation=true

VerifyAllMajorUserFlows=true

VerifyAllRoles=true

VerifyAllProfessionalCriteria=true

VerifyAllSamples=true

VerifyAllSecurity=true

VerifyAllRLS=true

VerifyAllStorage=true

VerifyAllAI=true

VerifyLegalEyesBoundary=true

VerifyResponsiveUI=true

VerifyDeployment=true

##################################################
################ COMPLETION CONDITION ############

TheAgentMayOnlyReportCompleteWhen

AllRequiredFeaturesImplemented

AND

AllRequiredFlowsWork

AND

AllRolesWork

AND

AllVerificationRulesWork

AND

AllProfessionalCriteriaWork

AND

AllSamplesWork

AND

AllDatabaseRulesWork

AND

AllRLSRulesWork

AND

AllStorageRulesWork

AND

AllAIAndRAGRulesWork

AND

AllSecurityTestsPass

AND

AllCriticalAcceptanceTestsPass

AND

LegalEyesRemainsIntact

AND

ProductionBuildSucceeds

##################################################
################ ABSOLUTE RULES ##################

FollowTheDocumentation=true

UseActualProjectFilenames=true

DoNotInventRequirements=true

DoNotInventRoles=true

DoNotInventVerificationCriteria=true

DoNotInventDatabaseBehavior=true

DoNotInventSecurityBehavior=true

DoNotSkipRLS=true

DoNotSkipAuthentication=true

DoNotSkipProfileCompletion=true

DoNotSkipVerification=true

DoNotSkipSamples=true

DoNotSkipErrorStates=true

DoNotSkipResponsiveUI=true

DoNotRebuildLegalEyes=true

DoNotDuplicateLegalEyes=true

DoNotExposeSecrets=true

DoNotTrustFrontendAuthorization=true

DoNotClaimCompletionWithoutTesting=true

DoNotDeployUntestedCode=true

##################################################
################ FINAL COMMAND ###################

BEGIN_IMPLEMENTATION

ReadDocumentation

InspectRepository

InspectExistingSystems

BuildAccordingToSpecification

TestContinuously

VerifySecurityContinuously

PreserveExistingLegalEyes

CompleteAllApprovedRequirements

RunFinalAcceptance

OnlyThenReportCompletion

##################################################
################ END FILE ########################
##################################################
