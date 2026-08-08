#26_EDGE_CASES_AND_FAILURE_HANDLING

##PURPOSE

EveryFeatureHasFailureHandling=true
EveryWorkflowHasStateValidation=true
EveryCriticalActionFailsClosed=true
NoHappyPathOnlyImplementation=true
NoUnhandledException=true
NoSilentFailure=true

##################################################
################ GLOBAL RULES ####################
##################################################

InvalidInput

↓

Validate

↓

RejectSafely

↓

ShowReadableMessage

↓

LogWhenRequired

UnexpectedError

↓

Catch

↓

LogInternally

↓

ReturnSafeResponse

SecurityFailure

↓

DenyByDefault

↓

LogEvent

WorkflowFailure

↓

DoNotAdvanceState

##################################################
################ AUTH EDGE CASES #################
##################################################

DuplicateEmail

Expected=RegistrationRejected

WeakPassword

Expected=RegistrationRejected

InvalidEmail

Expected=RegistrationRejected

ExpiredSession

Expected=LoginRequired

InvalidJWT

Expected=401

MissingJWT

Expected=401

ExpiredResetLink

Expected=ResetRejected

RepeatedLoginFailures

Expected=RateLimited

RepeatedPasswordResetRequests

Expected=RateLimited

UserAttemptsAdminRoute

Expected=403

UserAttemptsRoleChange

Expected=403

##################################################
############### PROFILE EDGE CASES ###############
##################################################

IncompleteProfile

Expected=RequiredFieldsShown

ProfileAlreadyCompleted

Expected=DashboardAllowed

DuplicateUsername

Expected=Rejected

InvalidUsernameCharacters

Expected=Rejected

OversizedAvatar

Expected=Rejected

UnsupportedAvatarType

Expected=Rejected

BrokenImageUpload

Expected=UploadFailure

ProfileUpdateDuringNetworkFailure

Expected=NoPartialUpdate

ProfileUpdateAnotherUser

Expected=403

DeleteAccountWithoutConfirmation

Expected=Rejected

##################################################
########### ROLE AND IDENTITY EDGE CASES #########
##################################################

UserChangesRoleInFrontend

Expected=Ignored

UserChangesRoleThroughAPI

Expected=Rejected

LawStudentRequestsLawyerAccess

Expected=VerificationRequired

LawyerRequestsSuperAdmin

Expected=Rejected

LawFirmRequestsSuperAdmin

Expected=Rejected

UnverifiedLawyerUsesRestrictedFeature

Expected=AccessDenied

UnverifiedLawFirmCreatesJob

Expected=AccessDenied

UnapprovedInstructorOpensStudio

Expected=AccessDenied

ApprovedInstructorLosesApproval

Expected=StudioAccessRevoked

##################################################
############ STUDENT VERIFICATION ################
##################################################

MissingCollege

Expected=Rejected

MissingUniversity

Expected=Rejected

MissingCourse

Expected=Rejected

MissingStudentDocument

Expected=Rejected

UnreadableStudentDocument

Expected=ResubmissionRequired

ExpiredStudentDocument

Expected=ResubmissionRequired

DuplicateStudentVerification

Expected=ExistingApplicationShown

StudentAttemptsSecondPendingApplication

Expected=Rejected

StudentRejected

Expected=ResubmissionAllowed

##################################################
############ LAWYER VERIFICATION #################
##################################################

MissingBarCouncilNumber

Expected=Rejected

MissingStateBarCouncil

Expected=Rejected

MissingEnrollmentCertificate

Expected=Rejected

DuplicateBarCouncilNumber

Expected=Rejected

InvalidBarCouncilNumber

Expected=RejectedOrManualReview

UnreadableEnrollmentCertificate

Expected=ResubmissionRequired

IncorrectCertificate

Expected=RejectedOrManualReview

LawyerChangesBarCouncilNumberAfterApproval

Expected=ReverificationRequired

LawyerChangesStateBarCouncilAfterApproval

Expected=ReverificationRequired

##################################################
############ LAW FIRM VERIFICATION ###############
##################################################

MissingOrganizationName

Expected=Rejected

MissingRegistrationDocument

Expected=Rejected

DuplicateGSTIN

Expected=Rejected

InvalidGSTIN

Expected=Rejected

DuplicateCIN

Expected=Rejected

InvalidCIN

Expected=Rejected

DuplicateLLPIN

Expected=Rejected

InvalidLLPIN

Expected=Rejected

DuplicatePAN

Expected=Rejected

InvalidPAN

Expected=Rejected

FirmChangesLegalIdentityAfterApproval

Expected=ReverificationRequired

##################################################
############ INSTRUCTOR EDGE CASES ###############
##################################################

InstructorApplicationWithoutEligibility

Expected=Rejected

DuplicateInstructorApplication

Expected=Rejected

ApplicationAlreadyPending

Expected=ExistingStatusShown

ApplicationRejected

Expected=ResubmissionAllowed

ApplicationApproved

Expected=StudioUnlocked

InstructorApprovalRevoked

Expected=StudioLocked

InstructorCreatesCourseWithoutApproval

Expected=403

InstructorDeletesAnotherInstructorCourse

Expected=403

##################################################
################ COURSE EDGE CASES ###############
##################################################

CourseWithoutTitle

Expected=Rejected

CourseWithoutCategory

Expected=Rejected

CourseWithoutDescription

Expected=Rejected

CourseWithoutThumbnail

Expected=RejectedOrDraftAllowed

CourseWithInvalidInstructor

Expected=Rejected

CoursePublishedWithoutRequiredContent

Expected=Rejected

PublishedCourseEdited

Expected=ChangesSavedAccordingToPublishingRules

DeletedCourseOpened

Expected=NotFoundOrUnavailable

StudentAlreadyEnrolled

Expected=DuplicateEnrollmentRejected

StudentEnrollsAfterCourseUnavailable

Expected=Rejected

InstructorDeletesPublishedCourse

Expected=ConfirmationRequired

##################################################
################ LESSON EDGE CASES ###############
##################################################

LessonWithoutCourse

Expected=Rejected

LessonWithoutTitle

Expected=Rejected

LessonWithoutRequiredContent

Expected=Rejected

InvalidVideoURL

Expected=Rejected

BrokenVideoURL

Expected=VideoErrorState

DeletedLessonOpened

Expected=NotFound

LessonOrderConflict

Expected=ServerRecalculatesOrder

StudentAttemptsLockedLesson

Expected=AccessDenied

StudentRefreshesDuringCompletion

Expected=NoDuplicateProgress

##################################################
################ VIDEO EDGE CASES ################
##################################################

VideoUploadInterrupted

Expected=UploadFailureHandled

VideoUploadTimeout

Expected=RetryAvailable

UnsupportedVideoFormat

Expected=Rejected

OversizedVideo

Expected=Rejected

VideoDeletedAfterLessonPublished

Expected=BrokenMediaState

ExternalYouTubeUnavailable

Expected=FallbackErrorState

##################################################
################ QUIZ EDGE CASES #################
##################################################

QuizWithoutQuestions

Expected=PublishRejected

QuizWithDuplicateQuestion

Expected=AllowedOrRejectedAccordingToDesign

QuizWithInvalidCorrectOption

Expected=Rejected

EmptySubmission

Expected=Rejected

DoubleSubmission

Expected=DuplicateSubmissionRejected

SubmissionAfterTimeout

Expected=Rejected

SubmissionAfterAlreadyPassed

Expected=RetakePolicyApplied

ConcurrentQuizSubmissions

Expected=OnlyOneValidAttempt

ClientChangesCorrectAnswer

Expected=Ignored

ClientChangesScore

Expected=Ignored

##################################################
############## CERTIFICATE EDGE CASES ############
##################################################

CourseCompletedButQuizFailed

Expected=NoCertificate

QuizPassedButLessonsIncomplete

Expected=NoCertificate

CertificateGeneratedTwice

Expected=SingleCertificate

DuplicateCertificateRequest

Expected=ExistingCertificateReturned

InvalidCertificateID

Expected=NotFound

TamperedCertificateID

Expected=NotFound

CertificateOwnerMismatch

Expected=PrivateAccessDenied

CertificateDownloadFailure

Expected=RetryAvailable

##################################################
################ LIBRARY EDGE CASES ##############
##################################################

CategoryWithoutBooks

Expected=EmptyState

BookWithoutCover

Expected=FallbackCover

MissingBookPDF

Expected=UnavailableState

BrokenBookFile

Expected=DownloadError

UnauthorizedBookDownload

Expected=403

NormalUserCreatesBook

Expected=403

NormalUserDeletesBook

Expected=403

SuperAdminDeletesBook

Expected=ConfirmationRequired

DuplicateBook

Expected=DuplicateWarning

##################################################
############### BOOKMARK EDGE CASES ##############
##################################################

BookmarkSameItemTwice

Expected=SingleBookmark

RemoveNonexistentBookmark

Expected=SafeNoOp

BookmarkDeletedContent

Expected=RemovedOrMarkedUnavailable

BookmarkAnotherUsersItem

Expected=Rejected

BookmarkDuringNetworkFailure

Expected=NoFalseSuccess

##################################################
############### LEGAL EYES EDGE CASES ###########
##################################################

RSSFeedUnavailable

Expected=OtherFeedsContinue

AllRSSFeedsUnavailable

Expected=GracefulEmptyOrCachedState

MalformedRSSItem

Expected=Skipped

MissingRSSImage

Expected=FallbackImage

MissingRSSDescription

Expected=HeadlineStillDisplayed

DuplicateRSSArticle

Expected=Deduplicated

InvalidExternalURL

Expected=Rejected

OriginalArticleUnavailable

Expected=ExternalLinkError

ExistingLegalEyesDatabaseUnavailable

Expected=LegalEyesErrorState

LegalEyesMustNotBreakMainPlatform=true

##################################################
############### CONNECTION EDGE CASES ############
##################################################

ConnectionToSelf

Expected=Rejected

DuplicateConnectionRequest

Expected=Rejected

RequestAlreadyAccepted

Expected=NoDuplicateConnection

RequestAlreadyRejected

Expected=DefinedResubmissionPolicy

RequestToBlockedUser

Expected=Rejected

AcceptOwnRequest

Expected=Rejected

UnauthorizedRequestModification

Expected=403

ConcurrentAcceptRequests

Expected=SingleConnection

##################################################
################ MESSAGE EDGE CASES #############
##################################################

MessageWithoutConnection

Expected=403

EmptyMessage

Expected=Rejected

OversizedMessage

Expected=Rejected

UnsupportedAttachment

Expected=Rejected

OversizedAttachment

Expected=Rejected

DeletedConnection

Expected=MessagingPolicyApplied

DuplicateMessageRequest

Expected=NoDuplicateSend

ConcurrentMessageSend

Expected=EachValidMessageStoredOnce

AnotherUsersChat

Expected=403

##################################################
################ JOB EDGE CASES ##################
##################################################

JobWithoutTitle

Expected=Rejected

JobWithoutDescription

Expected=Rejected

JobWithoutDeadline

Expected=Rejected

DeadlineInPast

Expected=Rejected

LawyerCreatesJob

Expected=403

UnverifiedLawFirmCreatesJob

Expected=403

JobAlreadyClosed

Expected=ApplicationRejected

ApplicationAfterDeadline

Expected=Rejected

DuplicateApplication

Expected=Rejected

ApplicationWithoutResume

Expected=Rejected

WithdrawnApplication

Expected=DefinedStatusTransition

DeletedJobOpened

Expected=UnavailableState

##################################################
############### LEGALDESK EDGE CASES #############
##################################################

EmptyPrompt

Expected=Rejected

ExtremelyLongPrompt

Expected=RejectedOrTruncatedSafely

AIServiceUnavailable

Expected=ReadableError

AIServiceTimeout

Expected=RetryAvailable

AIResponseGenerationFailure

Expected=SafeError

AIResponseContainsUnsafeHTML

Expected=Sanitized

AITriesUnauthorizedAction

Expected=ActionBlocked

PromptInjection

Expected=SystemInstructionsProtected

UserAsksForAnotherUsersPrivateData

Expected=Refused

##################################################
################ DOCUMENT AI EDGE CASES ##########
##################################################

UnsupportedDocument

Expected=Rejected

OversizedDocument

Expected=Rejected

CorruptedDocument

Expected=ProcessingFailure

EmptyDocument

Expected=ReadableError

UnreadableDocument

Expected=ProcessingFailure

DocumentUploadInterrupted

Expected=RetryAvailable

DocumentDeletedDuringProcessing

Expected=ProcessingCancelled

DocumentOwnerDeleted

Expected=AccessPolicyApplied

##################################################
################ RAG EDGE CASES ##################
##################################################

NoRelevantResult

Expected=InsufficientInformationResponse

ConflictingSources

Expected=SourcesSeparatedAndNotInvented

PrivateSourceForDifferentUser

Expected=NotRetrieved

DeletedSource

Expected=Excluded

StaleSource

Expected=DefinedFreshnessPolicy

DuplicateSource

Expected=Deduplicated

PromptInjectionInsideDocument

Expected=ContentTreatedAsUntrusted

##################################################
############## NOTIFICATION EDGE CASES ###########
##################################################

NotificationForDeletedObject

Expected=SafeFallback

DuplicateNotification

Expected=DeduplicatedWhenRequired

NotificationForAnotherUser

Expected=403

NotificationReadTwice

Expected=SafeNoOp

NotificationDelete

Expected=DefinedPolicy

##################################################
############### SUPERADMIN EDGE CASES ############
##################################################

NonAdminAccess

Expected=403

AdminSessionExpired

Expected=LoginRequired

AdminApprovalDoubleClick

Expected=SingleDecision

AdminRejectsAlreadyApprovedItem

Expected=Rejected

AdminApprovesAlreadyRejectedItem

Expected=DefinedResubmissionPolicy

AdminDeletesCriticalData

Expected=ConfirmationRequired

AdminActionFailure

Expected=NoPartialStateChange

AdminAuditFailure

Expected=CriticalActionHandledAccordingToAuditPolicy

##################################################
################ STORAGE EDGE CASES ##############
##################################################

UploadTimeout

Expected=Retry

UploadInterrupted

Expected=IncompleteFileRemoved

StorageUnavailable

Expected=ReadableError

UnauthorizedDownload

Expected=403

ExpiredSignedURL

Expected=NewSignedURLRequired

DeletedStorageObject

Expected=UnavailableState

PathTraversalAttempt

Expected=Rejected

ExecutableUpload

Expected=Rejected

##################################################
################ DATABASE EDGE CASES #############
##################################################

DatabaseUnavailable

Expected=ReadableError

DatabaseTimeout

Expected=RetryOrError

TransactionFailure

Expected=Rollback

PartialWrite

Expected=Rollback

DuplicateUniqueValue

Expected=Conflict

ForeignKeyViolation

Expected=ReadableError

InvalidStateTransition

Expected=Rejected

ConcurrentUpdate

Expected=ConflictOrSafeResolution

##################################################
############### NETWORK EDGE CASES ###############
##################################################

OfflineBeforeSubmit

Expected=NoFalseSuccess

NetworkFailureDuringSubmit

Expected=RetrySafe

NetworkFailureDuringUpload

Expected=ResumeOrRetry

NetworkFailureDuringAIRequest

Expected=RetrySafe

NetworkFailureDuringPaymentFuture

Expected=IdempotencyRequired

##################################################
############### STATE MACHINE RULES ##############
##################################################

EveryWorkflowStateStoredServerSide=true

EveryTransitionValidatedServerSide=true

ClientCannotChooseNextState=true

CompletedStateCannotBeReplayed=true

InvalidStateTransitionRejected=true

TerminalStateProtected=true

##################################################
############### RACE CONDITIONS ##################
##################################################

ConcurrentEnrollment

Expected=SingleEnrollment

ConcurrentQuizSubmission

Expected=SingleValidAttempt

ConcurrentJobApplication

Expected=SingleApplication

ConcurrentConnectionAccept

Expected=SingleConnection

ConcurrentBookmarkCreation

Expected=SingleBookmark

ConcurrentCertificateGeneration

Expected=SingleCertificate

ConcurrentAdminDecision

Expected=SingleFinalDecision

DatabaseTransactionUsedForCriticalStateChanges=true

##################################################
############### ERROR HANDLING ###################
##################################################

AllErrorsHandledCentrally=true

NoStackTraceToClient=true

NoSensitiveErrorDetails=true

ReadableUserMessage=true

InternalErrorLogged=true

SecurityErrorsFailClosed=true

UnknownError

Expected=500

NotFound

Expected=404

Unauthorized

Expected=401

Forbidden

Expected=403

ValidationFailure

Expected=400

Conflict

Expected=409

##################################################
############### UI FAILURE STATES ################
##################################################

EveryAsyncFeatureHas

LoadingState

EmptyState

ErrorState

RetryState

SuccessState

DisabledStateWhenRequired

##################################################
################ FINAL RULES #####################

NoFeatureOnlyHappyPath=true

NoUnhandledException=true

NoSilentDataLoss=true

NoUnauthorizedStateTransition=true

NoDuplicateCriticalOperation=true

NoCrossUserDataLeak=true

NoFailOpenSecurityControl=true

EveryCriticalFailureMustBeRecoverableOrClearlyReported=true

EdgeCaseSpecificationFrozen=true