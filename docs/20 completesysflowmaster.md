#20_COMPLETE_SYSTEM_FLOW_MASTER

##REGISTRATION_FLOW

OpenPlatform

↓

Register

↓

SelectRole

↓

CreateSupabaseAccount

↓

Login

↓

FirstProfileCompletion

↓

UploadVerificationIfRequired

↓

Dashboard

##################################################
################ PROFILE FLOW ####################
##################################################

Dashboard

↓

Profile

↓

EditProfile

↓

Save

↓

UpdatedAcrossPlatform

##################################################
############ VERIFICATION FLOW ###################
##################################################

UploadVerificationDocument

↓

Pending

↓

SuperAdminReview

↓

Approved

OR

Rejected

↓

Notification

##################################################
########### INSTRUCTOR APPLICATION ###############
##################################################

LawyerOrLawFirm

↓

ApplyInstructor

↓

UploadResume

↓

Pending

↓

SuperAdminReview

↓

Approved

↓

InstructorStudioUnlocked

OR

Rejected

↓

Notification

##################################################
############ COURSE CREATION FLOW ################
##################################################

InstructorStudio

↓

CreateCourse

↓

AddLessons

↓

UploadVideoOrURL

↓

UploadNotes

↓

UploadResources

↓

CreateQuiz

↓

PublishCourse

↓

VisibleToStudents

##################################################
############ ENROLLMENT FLOW #####################
##################################################

BrowseCourses

↓

OpenCourse

↓

Enroll

↓

EnrollmentCreated

↓

ContinueLearningUpdated

##################################################
############ LESSON FLOW #########################
##################################################

ContinueLearning

↓

OpenLesson

↓

WatchVideo

↓

ReadNotes

↓

DownloadResources

↓

MarkCompleted

↓

NextLessonUnlocked

##################################################
################ QUIZ FLOW #######################
##################################################

OpenQuiz

↓

AnswerQuestions

↓

Submit

↓

ScoreCalculated

↓

Passed

↓

EligibleForCertificate

OR

Failed

↓

Retake

##################################################
############ CERTIFICATE FLOW ####################
##################################################

CourseCompleted

↓

CertificateGenerated

↓

SavedInProfile

↓

Download

↓

VerificationPageAvailable

##################################################
############### LIBRARY FLOW #####################
##################################################

Library

↓

Category

↓

Book

↓

Read

↓

Download

↓

Bookmark(Optional)

##################################################
############ LEGAL EYES FLOW #####################
##################################################

Dashboard

↓

OpenLegalEyes

↓

ExistingLegalEyesProjectLoads

↓

BrowseNews

↓

BookmarkNews

↓

ReturnDashboard

##################################################
############ CONNECTION FLOW #####################
##################################################

OpenProfile

↓

SendConnectionRequest

↓

Pending

↓

Accepted

↓

MessagingUnlocked

OR

Rejected

##################################################
################ MESSAGE FLOW ####################
##################################################

OpenChat

↓

SendMessage

↓

UploadDocument(Optional)

↓

ReceiveReply

↓

ConversationSaved

##################################################
################ JOB FLOW ########################
##################################################

LawFirm

↓

CreateJob

↓

Publish

↓

VisibleToUsers

↓

Apply

↓

ResumeUploaded

↓

ApplicationReceived

##################################################
############ LEGALDESK FLOW ######################
##################################################

Dashboard

↓

OpenLegalDesk

↓

CreateChat

↓

AskQuestion

↓

UploadDocument(Optional)

↓

RAGRetrieval

↓

GeminiResponse

↓

CopyOrRegenerate

↓

ConversationSaved

##################################################
################ AI FLOW #########################
##################################################

UserPrompt

↓

IdentifyIntent

↓

RetrieveRelevantKnowledge

LegalEyes

LegalLearn

Library

UploadedDocuments

↓

GeminiProcessing

↓

GenerateResponse

↓

ReturnToUser

##################################################
############ LEGALLY AWARE FLOW ##################
##################################################

Prompt

SomeoneStoleMyWallet

↓

RetrieveRelevantBNSSections

↓

RetrieveRelevantArticles

↓

RetrieveProcedure

↓

RetrieveFIRGuidance

↓

RetrieveRelevantLegalEyesNews

↓

RecommendRelevantCourse

↓

RecommendRelevantBook

↓

GenerateFinalAnswer

↓

DisplayDisclaimer

##################################################
############### BOOKMARK FLOW ####################
##################################################

BookmarkCourse

BookmarkBook

BookmarkJob

BookmarkLegalEyes

↓

StoredInBookmarks

↓

ProfileBookmarksUpdated

##################################################
############ NOTIFICATION FLOW ###################
##################################################

PlatformEvent

↓

NotificationCreated

↓

Stored

↓

UnreadDot

↓

Opened

↓

MarkedRead

##################################################
############ PASSWORD RESET FLOW #################
##################################################

ForgotPassword

↓

Email

↓

ResetLink

↓

NewPassword

↓

Login

##################################################
############ DELETE CHAT FLOW ####################
##################################################

DeleteChat

↓

Confirmation

↓

DeleteMessages

↓

DeleteUploads

↓

RemoveHistory

##################################################
########### DELETE ACCOUNT FLOW ##################
##################################################

DeleteAccount

↓

Confirmation

↓

DeleteProfile

↓

DeleteBookmarks

↓

DeleteChats

↓

DeleteApplications

↓

Logout

##################################################
############### SUPERADMIN FLOW ##################
##################################################

Login

↓

SuperAdminDashboard

↓

ReviewVerifications

↓

ApproveReject

↓

ReviewInstructorApplications

↓

ApproveReject

↓

ManageCourses

↓

ManageLibrary

↓

ManageJobs

↓

ManagePosts

##################################################
############### GLOBAL FLOW ######################
##################################################

SingleAuthentication=true

SingleProfile=true

SharedNotifications=true

SharedSettings=true

SharedDashboard=true

LegalEyesIntegrated=true

LegalLearnIntegrated=true

LegalConnectIntegrated=true

LegalDeskIntegrated=true

##################################################
################ FINAL RULES #####################

EveryFeatureHasCompleteFlow=true

EveryModuleIntegrated=true

NoBrokenNavigation=true

SingleUserJourneyAcrossPlatform=true

ProjectSpecificationCompleted=true

MasterDocumentationCompleted=true
