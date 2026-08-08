#27_DATA_LIFECYCLE_AND_PRIVACY

##PURPOSE

PrivacyByDesign=true
DataMinimization=true
PurposeLimitation=true
LeastPrivilege=true
UserDataProtected=true
SensitiveDataProtected=true
DeletionSupported=true
RetentionDefined=true

##################################################
################ DATA CLASSIFICATION #############
##################################################

PublicData

CourseTitles
CourseDescriptions
BookTitles
BookAuthors
PublicJobListings
PublicPosts
PublicLawyerProfileFields
PublicLawFirmProfileFields
LegalEyesHeadlines
LegalEyesSourceInformation
CertificateVerificationInformation

PrivateData

Email
Phone
DOB
Gender
Bookmarks
Notifications
Connections
Messages
JobApplications
Resume
CourseProgress
QuizAttempts
LearningHistory
AIChatHistory

SensitiveData

BarCouncilEnrollmentNumber
EnrollmentCertificates
GSTIN
CIN
LLPIN
PAN
FirmRegistrationDocuments
StudentIdentityDocuments
VerificationDocuments
PrivateLegalDocuments
UploadedAI Documents

##################################################
################ COLLECTION RULE #################
##################################################

CollectOnlyRequiredData=true

OptionalFieldsRemainOptional=true

NoUnnecessaryPersonalData=true

NoSensitiveDataForGeneralPublic=true

PurposeMustBeDefinedBeforeCollection=true

##################################################
################ ACCOUNT CREATION ################
##################################################

AtRegistration

Collect

Email
Password
SelectedRole

PasswordHandledBySupabaseAuth=true

ApplicationDoesNotStorePlaintextPassword=true

AfterAuthentication

CreateProfileRecord=true

DoNotCreateProfessionalDetailsUntilRoleRequiresThem=true

##################################################
############### PROFILE LIFECYCLE ################
##################################################

ProfileCreated

↓

ProfileCompletion

↓

RoleSpecificDetails

↓

VerificationWhenRequired

↓

ActiveProfile

ProfileUpdates

↓

Validate

↓

Authorize

↓

Save

↓

AuditWhenSensitive=true

##################################################
############ GENERAL PUBLIC DATA #################
##################################################

Stored

FullName
Email
Username
ProfilePhoto
Bio

Optional

DOB
Gender
Phone

Visibility

Public

FullName
Username
ProfilePhoto
Bio

PrivateByDefault

Email
Phone
DOB
Gender

##################################################
############ LAW STUDENT DATA ####################
##################################################

Stored

University
College
Course
Semester
GraduationYear
VerificationStatus
VerificationDocument

Private

IdentityDocument
VerificationDocument
Email
Phone

PublicProfileMayShow

University
Course
VerificationBadge

##################################################
################ LAWYER DATA #####################
##################################################

Stored

BarCouncilEnrollmentNumber
StateBarCouncil
PracticeState
ExperienceYears
Specialization
VerificationStatus
EnrollmentCertificate

Private

EnrollmentCertificate
VerificationDocument
Email
Phone
ProfessionalIdentifiersUnlessRequiredForPublicDisplay

PublicProfileMayShow

FullName
ProfilePhoto
Bio
PracticeState
Experience
Specialization
VerificationBadge

##################################################
################ LAW FIRM DATA ###################
##################################################

Stored

OrganizationName
PracticeAreas
OrganizationAddress
AuthorizedRepresentative
RepresentativeDesignation
VerificationStatus

Optional

GSTIN
CIN
LLPIN
PAN
Website

Private

RegistrationDocuments
PAN
SensitiveVerificationDocuments

PublicProfileMayShow

OrganizationName
PracticeAreas
Location
Website
VerificationBadge

##################################################
############ INSTRUCTOR DATA #####################
##################################################

Stored

ApplicationStatus
Experience
Expertise
Resume
SupportingDocuments
ApprovalDate

Private

Resume
SupportingDocuments
ApplicationDocuments

Public

ApprovedInstructorBadge
InstructorProfile
PublishedCourses

##################################################
############ VERIFICATION DATA ###################
##################################################

Lifecycle

Submitted

↓

Pending

↓

Approved

OR

Rejected

OR

ResubmissionRequired

ApprovedData

RetainedForVerification=true

RejectedDocuments

RetainedAccordingToRetentionPolicy=true

UserResubmission

ReplacesCurrentPendingSubmission=true

PreviousDecisionRetainedInAuditLog=true

##################################################
############ PROFESSIONAL IDENTIFIERS #############
##################################################

BarCouncilNumber

Purpose=ProfessionalVerification

GSTIN

Purpose=LawFirmIdentityAndVerification

CIN

Purpose=CorporateIdentityVerification

LLPIN

Purpose=LLPEntityVerification

PAN

Purpose=IdentityOrBusinessVerification

IdentifiersMustNotBeExposedUnnecessarily=true

IdentifiersMustNotAppearInPublicURLs=true

IdentifiersMustNotBeUsedAsPassword=true

IdentifiersMustNotBeReturnedToUnauthorizedUsers=true

##################################################
################ COURSE DATA #####################
##################################################

CourseData

Title
Description
Category
Thumbnail
Difficulty
Duration
Instructor
Lessons
Quiz
Resources
Status

PublicAfterPublication=true

DraftPrivateToInstructor=true

InstructorCanAccessOwnCourse=true

StudentsCanAccessEnrolledContent=true

UnauthorizedDraftAccess=false

##################################################
############### LEARNING DATA ####################
##################################################

Stored

Enrollment
Progress
CompletedLessons
QuizAttempts
Scores
Certificates

Purpose

LearningProgress
CourseCompletion
CertificateEligibility

StudentCanAccessOwnLearningData=true

InstructorAccessLimitedToCourseRelatedData=true

SuperAdminAccessAccordingToAdministrativePolicy=true

##################################################
################ LIBRARY DATA ####################
##################################################

Stored

BookMetadata
Category
Author
Cover
File
Description

PublicMetadata=true

ProtectedFilesAccordingToStoragePolicy=true

DownloadAuthorizationRequired=true

##################################################
################ LEGALCONNECT DATA ###############
##################################################

Posts

StoredUntilDeletionPolicy

Connections

StoredUntilDeletedOrRetentionPolicy

Messages

PrivateBetweenParticipants=true

JobApplications

PrivateToApplicantAndAuthorizedEmployer=true

Resume

Private=true

##################################################
################ JOB DATA ########################
##################################################

Public

JobTitle
Description
Location
SalaryWhenProvided
Deadline
EmployerPublicInformation

Private

ApplicantResume
ApplicantContactData
ApplicationStatus
ApplicationDocuments

EmployerCanAccessOnlyApplicationsForOwnJobs=true

ApplicantCanAccessOwnApplications=true

##################################################
################ BOOKMARK DATA ###################
##################################################

BookmarksPrivate=true

Stored

UserID
Module
ReferenceID
CreatedAt

UserCanDeleteOwnBookmarks=true

DeletingReferencedContent

↓

BookmarkMarkedUnavailableOrRemoved

##################################################
############### NOTIFICATION DATA ################
##################################################

NotificationsPrivate=true

Stored

UserID
Type
Title
Description
ReferenceID
ReadStatus
CreatedAt

UserCanReadOwnNotificationsOnly=true

##################################################
################ LEGALDESK DATA ##################
##################################################

ChatSessions

PrivateToOwner=true

ChatMessages

PrivateToOwner=true

UploadedDocuments

PrivateToOwner=true

AIHistory

StoredOnlyForDefinedPurpose=true

UserCanDeleteChat=true

DeletingChat

↓

DeleteMessages

↓

DeleteAssociatedUploads

↓

RemoveFromUserHistory

##################################################
############### AI DOCUMENT DATA #################
##################################################

Upload

↓

Validate

↓

StorePrivateFile

↓

Process

↓

ExtractText

↓

CreateEmbeddings

↓

AssociateWithOwner

↓

RetrieveOnlyForAuthorizedUser

UploadedDocumentCannotBecomePublicAutomatically=true

##################################################
################ RAG DATA ########################
##################################################

EmbeddingsAreUserScoped=true

MetadataContainsAuthorizationContext=true

VectorSearchAppliesAuthorizationFilter=true

DeletedDocumentExcludedFromRetrieval=true

UnauthorizedDocumentRetrievalBlocked=true

##################################################
################ LEGAL EYES DATA #################
##################################################

LegalEyesIsExistingProject=true

CurrentRSSArchitecturePreserved=true

CurrentLegalEyesStoragePreserved=true

CurrentLegalEyesDatabasePreservedUntilMigration=true

MainPlatformMustNotCopyFullExternalArticles=true

Store

Headline
Source
PublicationInformation
ShortRSSPreview
OriginalArticleURL

FullOriginalArticleContentNotRepublished=true

LegalEyesBookmarkDataMayEventuallyUseMainPlatformBookmarks=true

UntilIntegration

LegalEyesDataRemainsIsolated=true

##################################################
############### DATA SHARING #####################
##################################################

InternalSharingOnlyWhenRequired=true

ProfileDataSharedAccordingToVisibility=true

InstructorDataSharedOnlyAsRequiredForCourses=true

EmployerReceivesOnlyJobApplicationDataNeededForRecruitment=true

SuperAdminAccessLimitedToAdministrativePurpose=true

AIReceivesOnlyRequiredContext=true

ThirdPartySharing=false

##################################################
################ DATA ACCESS #####################
##################################################

AccessControl

↓

Authentication

↓

Authorization

↓

RLS

↓

OwnershipCheck

↓

ReturnData

NeverReturnUnauthorizedFields=true

SensitiveFieldsFilteredServerSide=true

##################################################
################ DATA RETENTION ##################
##################################################

RetentionPolicyRequired=true

AccountData

RetainWhileAccountActive=true

DeletedAccount

↓

DeletePersonalDataAccordingToPolicy

VerificationRecords

RetainForVerificationAndAudit=true

Certificates

RetainForVerification=true

AuditLogs

RetainAccordingToAdministrativeRetentionPolicy=true

LegalDeskChats

RetainWhileUserKeepsHistory=true

UserDeletionRequest

↓

ApplyDeletionPolicy

##################################################
################ ACCOUNT DELETION ################
##################################################

UserRequestsDeletion

↓

Confirmation

↓

ReauthenticateWhenRequired

↓

MarkDeletionPending

↓

DeleteOrAnonymizePersonalData

↓

DeletePrivateUploads

↓

DeletePrivateChats

↓

DeleteBookmarks

↓

DeleteApplicationsAccordingToPolicy

↓

RemoveProfileAccess

↓

LogoutAllSessions

SensitiveVerificationDocumentsDeletedAccordingToRetentionPolicy=true

CertificatesHandledAccordingToVerificationRetentionPolicy=true

AuditRecordsHandledAccordingToRetentionPolicy=true

##################################################
############### DATA ANONYMIZATION ###############
##################################################

WhenDeletionRequiresRetention

ReplaceDirectIdentifiers=true

RemoveEmail=true

RemovePhone=true

RemovePrivateProfileInformation=true

RetainOnlyRequiredAuditInformation=true

##################################################
################ STORAGE LIFECYCLE ###############
##################################################

Upload

↓

Validate

↓

Store

↓

AuthorizeAccess

↓

Use

↓

DeleteWhenRetentionEnds

TemporaryProcessingFiles

DeleteAfterProcessing=true

FailedUploads

Cleanup=true

OrphanedFiles

PeriodicCleanup=true

##################################################
################ BACKUP DATA #####################
##################################################

DatabaseBackupsProtected=true

StorageBackupsProtected=true

BackupsNotPublic=true

BackupAccessRestricted=true

DeletedDataMayRemainInBackupUntilBackupExpiration=true

##################################################
################ DATA BREACH #####################
##################################################

PotentialBreach

↓

RestrictAccess

↓

PreserveSecurityLogs

↓

IdentifyAffectedData

↓

ReviewAffectedUsers

↓

Remediate

↓

FollowApplicableIncidentResponseRequirements

##################################################
############### PRIVACY UI #######################
##################################################

UserCanSee

ProfileInformation
VerificationStatus
Bookmarks
Applications
Chats
Certificates
LearningProgress

UserCanControl

OptionalProfileFields
Bookmarks
ChatHistory
AccountDeletion

##################################################
################ PRIVACY RULES ###################
##################################################

NoSensitiveDataInLogs=true

NoPasswordsInLogs=true

NoAPIKeysInLogs=true

NoFullVerificationDocumentsInLogs=true

NoPrivateDocumentsInErrorMessages=true

NoSensitiveDataInURLs=true

NoSensitiveDataInFrontendSource=true

NoUnauthorizedExport=true

##################################################
################ FINAL RULES #####################

DataMinimization=true

PurposeLimitation=true

UserOwnershipRespected=true

SensitiveDataProtected=true

PrivateDataProtected=true

PublicDataExplicitlyDefined=true

RetentionDefined=true

DeletionSupported=true

RLSRequired=true

StoragePoliciesRequired=true

AuditForSensitiveAdministrativeActions=true

PrivacySpecificationFrozen=true
