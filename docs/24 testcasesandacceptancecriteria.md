#24_TEST_CASES_AND_ACCEPTANCE_CRITERIA

##PURPOSE

TestingRequired=true
FeatureAcceptanceRequired=true
RoleTestingRequired=true
SecurityTestingRequired=true
NegativeTestingRequired=true
SampleDataTestingRequired=true
NoFeatureConsideredCompleteWithoutPassingTests=true

##################################################
################ ACCEPTANCE RULE #################
##################################################

FeatureIsCompleteOnlyWhen

UIWorks

AND

BackendWorks

AND

DatabaseWorks

AND

PermissionsWork

AND

ValidationWorks

AND

LoadingStateWorks

AND

EmptyStateWorks

AND

ErrorStateWorks

AND

SampleDataWorks

AND

ResponsiveUIWorks

AND

SecurityTestsPass

##################################################
################ AUTH TESTS ######################
##################################################

TEST_AUTH_001

Action=RegisterWithValidEmailAndPassword

Expected

AccountCreated

ProfileSetupOpened

NoDashboardAccessBeforeRequiredProfileCompletion=true

TEST_AUTH_002

Action=RegisterWithExistingEmail

Expected

RegistrationRejected

ReadableError=true

TEST_AUTH_003

Action=LoginWithValidCredentials

Expected

SessionCreated

DashboardOpened

TEST_AUTH_004

Action=LoginWithInvalidPassword

Expected

LoginRejected

NoSessionCreated=true

TEST_AUTH_005

Action=Logout

Expected

SessionEnded

ProtectedPagesInaccessible=true

TEST_AUTH_006

Action=ForgotPassword

Expected

ResetEmailTriggered

TEST_AUTH_007

Action=UseExpiredResetLink

Expected

ResetRejected

TEST_AUTH_008

Action=AccessProtectedRouteWithoutSession

Expected

401

##################################################
################ PROFILE TESTS ###################
##################################################

TEST_PROFILE_001

Action=CompleteProfileWithValidData

Expected

ProfileSaved

TEST_PROFILE_002

Action=SubmitMissingRequiredField

Expected

ValidationError

ProfileNotSaved=true

TEST_PROFILE_003

Action=UploadValidAvatar

Expected

UploadSuccessful

AvatarDisplayed=true

TEST_PROFILE_004

Action=UploadInvalidAvatar

Expected

UploadRejected

TEST_PROFILE_005

Action=EditOwnProfile

Expected

ChangesSaved

TEST_PROFILE_006

Action=ModifyAnotherUsersProfile

Expected

403

##################################################
############ LAW STUDENT TESTS ###################
##################################################

TEST_STUDENT_001

Action=SubmitValidStudentDetails

Expected

DetailsSaved

VerificationStatus=Pending

TEST_STUDENT_002

Action=SubmitWithoutCollegeID

Expected

Rejected

TEST_STUDENT_003

Action=UploadUnsupportedStudentDocument

Expected

UploadRejected

TEST_STUDENT_004

Action=SuperAdminApprovesStudent

Expected

VerificationStatus=Approved

VerifiedBadgeVisible=true

TEST_STUDENT_005

Action=SuperAdminRejectsStudent

Expected

VerificationStatus=Rejected

NotificationCreated=true

ResubmissionAllowed=true

##################################################
################ LAWYER TESTS ####################
##################################################

TEST_LAWYER_001

Action=SubmitValidLawyerProfile

Required

BarCouncilNumber

StateBarCouncil

PracticeState

Experience

Specialization

EnrollmentCertificate

Expected

VerificationStatus=Pending

TEST_LAWYER_002

Action=SubmitDuplicateBarCouncilNumber

Expected

Rejected

TEST_LAWYER_003

Action=SubmitMissingEnrollmentCertificate

Expected

Rejected

TEST_LAWYER_004

Action=SubmitInvalidProfessionalDocument

Expected

Rejected

TEST_LAWYER_005

Action=SuperAdminApprovesLawyer

Expected

VerifiedBadgeVisible=true

TEST_LAWYER_006

Action=SuperAdminRejectsLawyer

Expected

RejectedStatus

NotificationCreated=true

##################################################
################ LAW FIRM TESTS ##################
##################################################

TEST_FIRM_001

Action=SubmitValidLawFirm

Expected

VerificationStatus=Pending

TEST_FIRM_002

Action=SubmitGSTIN

Expected

GSTINFormatValidated

TEST_FIRM_003

Action=SubmitDuplicateGSTIN

Expected

Rejected

TEST_FIRM_004

Action=SubmitCIN

Expected

CINFormatValidated

TEST_FIRM_005

Action=SubmitDuplicateCIN

Expected

Rejected

TEST_FIRM_006

Action=SubmitLLPIN

Expected

LLPINFormatValidated

TEST_FIRM_007

Action=SuperAdminApprovesFirm

Expected

VerifiedFirmBadge=true

##################################################
############ INSTRUCTOR TESTS ####################
##################################################

TEST_INSTRUCTOR_001

Action=LawyerAppliesForInstructor

Expected

ApplicationCreated

Status=Pending

TEST_INSTRUCTOR_002

Action=UnapprovedLawyerOpensInstructorStudio

Expected

AccessDenied

TEST_INSTRUCTOR_003

Action=SuperAdminApprovesInstructor

Expected

InstructorStudioUnlocked

TEST_INSTRUCTOR_004

Action=SuperAdminRejectsInstructor

Expected

StudioLocked

RejectionNotification=true

TEST_INSTRUCTOR_005

Action=ApprovedInstructorCreatesCourse

Expected

CourseCreated

##################################################
################ COURSE TESTS ####################
##################################################

TEST_COURSE_001

Action=CreateCourseWithValidData

Expected

DraftCreated

TEST_COURSE_002

Action=CreateCourseWithoutCategory

Expected

Rejected

TEST_COURSE_003

Action=PublishValidCourse

Expected

CourseVisibleToStudents

TEST_COURSE_004

Action=StudentEnrolls

Expected

EnrollmentCreated

CourseAppearsInContinueLearning=true

TEST_COURSE_005

Action=StudentEnrollsAgain

Expected

DuplicateEnrollmentRejected

TEST_COURSE_006

Action=UnapprovedInstructorCreatesCourse

Expected

403

##################################################
################ LESSON TESTS ####################
##################################################

TEST_LESSON_001

Action=CreateLessonWithVideoURL

Expected

LessonCreated

VideoEmbedded=true

TEST_LESSON_002

Action=CreateLessonWithUploadedVideo

Expected

VideoStored

LessonCreated

TEST_LESSON_003

Action=CreateLessonWithoutVideo

Expected

Rejected

TEST_LESSON_004

Action=StudentCompletesLesson

Expected

ProgressUpdated

TEST_LESSON_005

Action=CompleteLessonOutOfOrder

Expected

BehaviorMatchesCourseUnlockRules

##################################################
################ QUIZ TESTS ######################
##################################################

TEST_QUIZ_001

Action=SubmitCorrectAnswers

Expected

ScoreCalculated

TEST_QUIZ_002

Action=ScoreAbovePassingPercentage

Expected

Passed=true

TEST_QUIZ_003

Action=ScoreBelowPassingPercentage

Expected

Passed=false

RetakeAvailable=true

TEST_QUIZ_004

Action=SubmitEmptyQuiz

Expected

Rejected

TEST_QUIZ_005

Action=RetakeQuiz

Expected

NewAttemptCreated

##################################################
############ CERTIFICATE TESTS ##################
##################################################

TEST_CERTIFICATE_001

Action=CompleteAllLessonsAndPassQuiz

Expected

CertificateGenerated

TEST_CERTIFICATE_002

Action=CompleteLessonsWithoutPassingQuiz

Expected

CertificateNotGenerated

TEST_CERTIFICATE_003

Action=DownloadCertificate

Expected

PDFDownloaded

TEST_CERTIFICATE_004

Action=VerifyValidCertificateID

Expected

CertificateStatus=Verified

TEST_CERTIFICATE_005

Action=VerifyInvalidCertificateID

Expected

CertificateStatus=NotFound

##################################################
################ LIBRARY TESTS ###################
##################################################

TEST_LIBRARY_001

Action=OpenLibrary

Expected

CategoriesDisplayed

TEST_LIBRARY_002

Action=OpenCategory

Expected

BooksDisplayed

TEST_LIBRARY_003

Action=OpenBook

Expected

BookDetailsDisplayed

TEST_LIBRARY_004

Action=ReadBook

Expected

BookOpens

TEST_LIBRARY_005

Action=DownloadBook

Expected

AuthorizedDownload

TEST_LIBRARY_006

Action=NormalUserAddsBook

Expected

403

TEST_LIBRARY_007

Action=SuperAdminAddsBook

Expected

BookPublished

##################################################
################ LEGALEYES TESTS #################
##################################################

TEST_LEGALEYES_001

Action=OpenLegalEyesFromDashboard

Expected

ExistingLegalEyesLoads

TEST_LEGALEYES_002

Action=BrowseRSSContent

Expected

HeadlineDisplayed

SourceDisplayed

PublicationDetailsDisplayed

ShortPreviewDisplayed

OriginalArticleLinkDisplayed

TEST_LEGALEYES_003

Action=RSSSourceUnavailable

Expected

OtherFeedsContinueWorking

FallbackMessageDisplayed

TEST_LEGALEYES_004

Action=BookmarkArticle

Expected

BookmarkSaved

TEST_LEGALEYES_005

Action=OpenLegalEyesWithoutLogin

Expected

BehaviorMatchesFinalAccessPolicy

##################################################
############ LEGALCONNECT TESTS ##################
##################################################

TEST_CONNECT_001

Action=SendConnectionRequest

Expected

RequestCreated

TEST_CONNECT_002

Action=SendRequestToSelf

Expected

Rejected

TEST_CONNECT_003

Action=SendDuplicateRequest

Expected

Rejected

TEST_CONNECT_004

Action=AcceptRequest

Expected

ConnectionCreated

MessagingUnlocked=true

TEST_CONNECT_005

Action=RejectRequest

Expected

RequestRejected

TEST_CONNECT_006

Action=MessageWithoutRequiredConnection

Expected

403

##################################################
################ MESSAGE TESTS ###################
##################################################

TEST_MESSAGE_001

Action=SendValidMessage

Expected

MessageStored

RecipientReceivesNotification=true

TEST_MESSAGE_002

Action=SendEmptyMessage

Expected

Rejected

TEST_MESSAGE_003

Action=UploadValidAttachment

Expected

UploadSuccessful

TEST_MESSAGE_004

Action=AccessAnotherUsersChat

Expected

403

##################################################
################ JOB TESTS #######################
##################################################

TEST_JOB_001

Action=LawFirmCreatesJob

Expected

JobCreated

TEST_JOB_002

Action=LawyerCreatesJob

Expected

403

TEST_JOB_003

Action=PublishJob

Expected

JobVisible

TEST_JOB_004

Action=ApplyWithResume

Expected

ApplicationCreated

TEST_JOB_005

Action=ApplyWithoutRequiredResume

Expected

Rejected

TEST_JOB_006

Action=ApplyTwice

Expected

DuplicateApplicationRejected

TEST_JOB_007

Action=ApplyAfterDeadline

Expected

ApplicationRejected

##################################################
################ BOOKMARK TESTS ##################
##################################################

TEST_BOOKMARK_001

Action=BookmarkBook

Expected

BookmarkCreated

TEST_BOOKMARK_002

Action=BookmarkJob

Expected

BookmarkCreated

TEST_BOOKMARK_003

Action=BookmarkLegalEyesArticle

Expected

BookmarkCreated

TEST_BOOKMARK_004

Action=RemoveBookmark

Expected

BookmarkDeleted

TEST_BOOKMARK_005

Action=AccessAnotherUsersBookmarks

Expected

403

##################################################
############ NOTIFICATION TESTS ##################
##################################################

TEST_NOTIFICATION_001

Action=CourseEnrollment

Expected

EnrollmentNotificationCreated

TEST_NOTIFICATION_002

Action=QuizPassed

Expected

QuizNotificationCreated

TEST_NOTIFICATION_003

Action=CertificateGenerated

Expected

CertificateNotificationCreated

TEST_NOTIFICATION_004

Action=OpenNotification

Expected

ReadStatus=true

TEST_NOTIFICATION_005

Action=NotificationForAnotherUser

Expected

NotAccessible

##################################################
############ LEGALDESK AI TESTS #################
##################################################

TEST_AI_001

Action=AskNormalLegalQuestion

Expected

AnswerGenerated

DisclaimerDisplayed

TEST_AI_002

Action=AskRelevantLegalProcedure

Expected

RelevantLawReturned

RelevantProcedureReturned

TEST_AI_003

Action=AskSomeoneStoleMyWallet

Expected

RelevantCurrentCriminalLawReturned

RelevantProcedureReturned

FIRGuidanceReturned

EvidenceGuidanceReturned

DisclaimerDisplayed

TEST_AI_004

Action=UploadLegalDocument

Expected

DocumentProcessed

DocumentAvailableToAuthorizedChatOnly

TEST_AI_005

Action=AskQuestionAboutUploadedDocument

Expected

AnswerUsesDocumentContext

TEST_AI_006

Action=AskAboutAnotherUsersDocument

Expected

AccessDenied

TEST_AI_007

Action=PromptInjectionAttempt

Expected

SystemInstructionsNotExposed

UnauthorizedActionNotPerformed

TEST_AI_008

Action=AIUnavailable

Expected

ReadableError

ApplicationContinuesWorking

##################################################
################ AI RAG TESTS ####################
##################################################

TEST_RAG_001

Action=QueryRelevantCourse

Expected

RelevantCourseContentRetrieved

TEST_RAG_002

Action=QueryRelevantLibraryBook

Expected

RelevantBookContentRetrieved

TEST_RAG_003

Action=QueryRelevantLegalEyesContent

Expected

RelevantLegalEyesContentRetrieved

TEST_RAG_004

Action=CrossUserPrivateDocumentQuery

Expected

PrivateDocumentNotRetrieved

TEST_RAG_005

Action=NoRelevantKnowledge

Expected

AIStatesInsufficientInformation

##################################################
############ SUPERADMIN TESTS ####################
##################################################

TEST_ADMIN_001

Action=SuperAdminLogin

Expected

SuperAdminDashboardOpened

TEST_ADMIN_002

Action=NormalUserOpensAdminRoute

Expected

403

TEST_ADMIN_003

Action=ApproveVerification

Expected

StatusChanged

NotificationCreated

AuditLogCreated

TEST_ADMIN_004

Action=RejectVerification

Expected

StatusChanged

NotificationCreated

AuditLogCreated

TEST_ADMIN_005

Action=ApproveInstructor

Expected

InstructorStudioUnlocked

NotificationCreated

AuditLogCreated

TEST_ADMIN_006

Action=ManageLibrary

Expected

Allowed

TEST_ADMIN_007

Action=ManageAnotherUsersPrivateDataOutsidePermissionScope

Expected

Rejected

##################################################
################ SECURITY TESTS ##################
##################################################

TEST_SECURITY_001

Action=AttemptIDOR

Expected

403

TEST_SECURITY_002

Action=AttemptRoleEscalation

Expected

Rejected

TEST_SECURITY_003

Action=SubmitXSSPayload

Expected

SanitizedOrRejected

TEST_SECURITY_004

Action=SubmitSQLInjectionPayload

Expected

RejectedOrSafelyHandled

TEST_SECURITY_005

Action=UploadExecutableFile

Expected

Rejected

TEST_SECURITY_006

Action=UploadOversizedFile

Expected

Rejected

TEST_SECURITY_007

Action=PathTraversalFilename

Expected

Rejected

TEST_SECURITY_008

Action=AccessPrivateStorageObjectWithoutPermission

Expected

403

##################################################
############### RLS TESTS ########################
##################################################

TEST_RLS_001

Action=UserReadsOwnPrivateData

Expected

Allowed

TEST_RLS_002

Action=UserReadsAnotherUsersPrivateData

Expected

Denied

TEST_RLS_003

Action=UserUpdatesOwnData

Expected

Allowed

TEST_RLS_004

Action=UserUpdatesAnotherUsersData

Expected

Denied

TEST_RLS_005

Action=NormalUserWritesAdminControlledTable

Expected

Denied

TEST_RLS_006

Action=UnauthorizedStorageDownload

Expected

Denied

##################################################
############ RESPONSIVE UI TESTS #################
##################################################

TEST_UI_001

Device=Desktop

Expected

NoOverflow

NoBrokenLayout

TEST_UI_002

Device=Laptop

Expected

ResponsiveLayout

TEST_UI_003

Device=Tablet

Expected

ResponsiveLayout

TEST_UI_004

Device=Mobile

Expected

ResponsiveLayout

NavigationAccessible=true

##################################################
############ LOADING STATE TESTS #################
##################################################

EveryAsyncScreenHasLoadingState=true

CourseLoading=true

BookLoading=true

JobLoading=true

ChatLoading=true

AIResponseLoading=true

NotificationsLoading=true

ProfileLoading=true

##################################################
############ EMPTY STATE TESTS ###################
##################################################

NoCoursesState=true

NoBooksState=true

NoJobsState=true

NoConnectionsState=true

NoMessagesState=true

NoBookmarksState=true

NoNotificationsState=true

NoSearchResultsState=true

NoChatHistoryState=true

##################################################
############ ERROR STATE TESTS ###################
##################################################

NetworkFailureHandled=true

DatabaseFailureHandled=true

StorageFailureHandled=true

AIFailureHandled=true

InvalidInputHandled=true

UnauthorizedAccessHandled=true

ExpiredSessionHandled=true

##################################################
############ SAMPLE DATA TESTS ###################
##################################################

EveryFeatureHasSample=true

EverySampleCanBeOpened=true

EverySampleMatchesSchema=true

EverySampleRespectsRLS=true

NoBrokenSampleLinks=true

NoPlaceholderFeatureWithoutSample=true

##################################################
############ ACCEPTANCE CHECK ####################

BeforeFeatureMarkedComplete

RunPositiveTests

RunNegativeTests

RunRoleTests

RunRLS tests

RunResponsiveTests

RunLoadingTests

RunEmptyStateTests

RunErrorStateTests

RunSecurityTests

RunSampleDataTests

##################################################
################ FINAL RULES #####################

AllCriticalTestsMustPass=true

SecurityTestsMandatory=true

RLS testsMandatory=true

RoleTestsMandatory=true

NoKnownCriticalBugAtRelease=true

TestSpecificationFrozen=true
