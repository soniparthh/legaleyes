#00_PROJECT_RULES

##DOCUMENT_INFORMATION

ProjectName=LegalLens
Version=1.0
Status=Final
DocumentationType=DeveloperBible
Purpose=SingleAuthoritativeProjectSpecification
Audience=Developers,AIAgents,Maintainers
Priority=Highest
Reference=LatestApprovedConversation
UploadedMarkdowns=ReferenceOnly
IfConflictOccurs=LatestApprovedConversationWins

##PROJECT_OVERVIEW

LegalLensIsSinglePlatform=true
PlatformType=WebApplication
Architecture=Modular
Frontend=HTML,CSS,JavaScript
Backend=Supabase
Database=SupabasePostgreSQL
Authentication=SupabaseAuth
Storage=SupabaseStorage
Theme=DarkOnly
Responsive=true
DesktopFirst=true
MobileResponsive=true

##PROJECT_GOALS

ProvideOneUnifiedLegalPlatform=true
MaintainSharedUserExperience=true
KeepModulesIndependent=true
MaintainSingleAuthentication=true
MaintainSingleProfile=true
MaintainSingleNotificationCenter=true
MaintainSingleSettingsPage=true
MaintainSharedDesignLanguage=true
AllowFutureScalability=true
MinimizeDuplicateCode=true

##MODULES

Module01=LegalEyes
Module02=LegalLearn
Module03=LegalConnect
Module04=LegalDesk

##MODULE_STATUS

LegalEyes
Status=Completed
ExistingModule=true
Rebuild=false
ReuseCode=true
ReuseSupabase=true
ReuseEdgeFunctions=true
ReuseRSS=true
DashboardVisible=true
AuthenticationIntegrated=true
ProfileIntegrated=true
NotificationIntegrated=true
SettingsIntegrated=true
DocumentationDeferred=true

LegalLearn
Status=ToBuild

LegalConnect
Status=ToBuild

LegalDesk
Status=ToBuild

##CORE_PLATFORM_RULES

OnePlatform=true
OneAuthentication=true
OneProfile=true
OneNotificationCenter=true
OneSettingsPage=true
OneNavigationSystem=true
OneSession=true
OneSupabaseProjectForNewModules=true
OneSharedDesignSystem=true

##SHARED_FEATURES

Authentication
Profile
Notifications
Settings
Navbar
Sidebar
Footer
Theme
ProfilePicture
Bookmarks

##PROJECT_PHILOSOPHY

ReuseInsteadOfRewrite=true
ConsistencyAboveComplexity=true
UserExperienceAboveFeatureCount=true
SingleSourceOfTruth=true
DocumentationDrivenDevelopment=true
EveryApprovedDecisionIsFinal=true

##AI_AGENT_RULES

NeverGuessFeatures=true
NeverInventWorkflow=true
NeverRemoveApprovedFeature=true
NeverRenameApprovedFeature=true
NeverChangeApprovedFlow=true
ReuseExistingModuleWhenPossible=true
FollowDocumentationExactly=true
NoPlaceholderLogic=true
NoMockBehaviour=true

##DEVELOPMENT_RULES

ReadableCode=true
ReusableCode=true
ModularCode=true
ScalableCode=true
EnvironmentVariablesOnly=true
NoHardcodedSecrets=true
ConsistentNaming=true
SingleResponsibility=true

##AUTHENTICATION_RULES

GuestAccess=false
AuthenticationRequired=true
SupabaseAuthOnly=true
SessionPersistent=true
ForgotPasswordSupported=true
EmailVerification=false
GoogleLogin=false
OTPLogin=false

##PROFILE_RULES

ProfileSharedAcrossModules=true
ProfileCompletionRequired=true
ProfileCompletionOccursAfterFirstLogin=true
ProfileEditable=true
ProfilePictureSupported=true
CoverPictureSupported=true
UsernameOptional=true
DateOfBirthOptional=true
GenderOptional=true
PhoneOptional=true

##USER_ROLES

GeneralPublic
LawStudent
Lawyer
LawFirm
Instructor
SuperAdmin

##REGISTRATION_RULES

GeneralPublicCanRegister=true
LawStudentCanRegister=true
LawyerCanRegister=true
LawFirmCanRegister=true
InstructorCannotRegisterDirectly=true
SuperAdminCannotRegister=true

##IDENTITY_VERIFICATION

GeneralPublic
Verification=None

LawStudent
Verification=CollegeIdentityCard

Lawyer
Verification=BarCouncilEnrollmentCertificateOrBarCouncilIdentity

LawFirm
Verification=FirmRegistrationDocument

Instructor
Verification=ApprovedApplicationOnly

SuperAdmin
Verification=ManualCreation

##INSTRUCTOR_RULES

InstructorApplicationRequired=true
InstructorApprovalRequired=true
InstructorStatus=Pending,Approved,Rejected
PendingCannotAccessInstructorStudio=true
ApprovedCanAccessInstructorStudio=true
RejectedCanReapply=true
InstructorBadgeVisible=true

##SUPERADMIN_RULES

CreatedManually=true
SeparateCredentials=true
SeparateDashboard=true
CanAccessPlatformAsNormalUser=true
CanModerateEntirePlatform=true

##NOTIFICATION_RULES

SharedAcrossModules=true
UnreadDotVisible=true
UnreadDotRemovedWhenOpened=true
NotificationDelete=false
NotificationHistory=true

##BOOKMARK_RULES

BookmarksUserSpecific=true
LegalEyesBookmarks=true
LibraryBookmarks=true

##EMAIL_RULES

OfficialEmailOnly=true
InstructorApplicationEmail=true
InstructorApprovalEmail=true
InstructorRejectionEmail=true
CertificateEmail=false
JobApplicationEmail=false

##UI_RULES

DarkModeOnly=true
PrimaryFont=Fraunces
SecondaryFont=Manrope
PrimaryBackground=CharcoalBlack
SecondaryBackground=DeepForestGreen
AccentColor=Teal
RoundedCards=true
SharedButtons=true
SharedInputs=true
SharedCards=true
PremiumEditorialLook=true

##MODULE_UI_STYLE

LegalEyes=EditorialNews
LegalLearn=AcademicLearning
LegalConnect=ProfessionalNetworking
LegalDesk=MinimalAI
SuperAdmin=AnalyticsDashboard

##PERFORMANCE_RULES

LazyLoadingPreferred=true
ReusableComponentsPreferred=true
OptimizedImages=true
MinimalDuplicateRequests=true

##SECURITY_RULES

PasswordsManagedBySupabase=true
VerificationDocumentsPrivate=true
UserCanAccessOwnPrivateDataOnly=true
EnvironmentVariablesMandatory=true
RowLevelSecurityEnabled=true

##SUPABASE_RULES

SupabaseAuthOnly=true
SupabaseStorageOnly=true
SupabaseDatabaseOnly=true
SeparateBuckets=true
UUIDPrimaryKeys=true
ForeignKeysMandatory=true
CreatedAtMandatory=true
UpdatedAtMandatory=true

##DOCUMENTATION_RULES

EveryFeatureMustContainPurpose=true
EveryFeatureMustContainActors=true
EveryFeatureMustContainWorkflow=true
EveryFeatureMustContainUIBlueprint=true
EveryFeatureMustContainValidation=true
EveryFeatureMustContainDatabaseReference=true
EveryFeatureMustContainStorageReference=true
EveryFeatureMustContainPermissions=true
EveryFeatureMustContainEdgeCases=true
EveryFeatureMustContainSampleData=true

##NAMING_RULES

PascalCaseForPages=true
camelCaseForVariables=true
snake_caseForDatabaseColumns=true
PluralNamesForTables=true
MeaningfulNamesOnly=true

##FILE_STRUCTURE_RULES

SharedComponentsSingleCopy=true
SharedSupabaseConfigSingleCopy=true
NoDuplicateAssets=true
NoDuplicateUtilities=true
ExistingModulesReuse=true

##CHANGE_MANAGEMENT

EveryApprovedDecisionIsFrozen=true
ChangesRequireDiscussion=true
NoSilentModification=true
DocumentationUpdatedBeforeDevelopment=true

##PROJECT_COMPLETION_RULE

NoNextDocumentationFileUntilCurrentFileCompleted=true
EveryDocumentationFileMustBeReviewed=true
EveryDocumentationFileMustBeApproved=true
DeveloperBibleIsFinalAuthority=true
