#05_NOTIFICATION_EMAIL_CERTIFICATE_SYSTEM

##NOTIFICATION_SYSTEM

NotificationCenter=Shared
SharedAcrossModules=true
AccessibleFromNavbar=true
BellIconVisible=true
UnreadDotVisible=true
UnreadDotRemovedWhenOpened=true
NotificationHistory=true
NotificationDelete=false
NotificationArchive=false

##################################################
################ NOTIFICATION TYPES ##############
##################################################

System

CourseEnrollment

LessonCompleted

QuizPassed

CertificateGenerated

InstructorApplicationSubmitted

InstructorApplicationApproved

InstructorApplicationRejected

ConnectionRequestReceived

ConnectionRequestAccepted

NewMessage

JobPosted

JobApplicationSubmitted

VerificationApproved

VerificationRejected

LibraryBookAdded

PlatformAnnouncement

##################################################
################ NOTIFICATION FIELDS #############
##################################################

NotificationID

UserID

Module

Title

Description

ReferenceID

ReadStatus

CreatedAt

##################################################
################ MODULE MAPPING ##################
##################################################

LegalLearn

CourseEnrollment

LessonCompleted

QuizPassed

CertificateGenerated

LegalConnect

ConnectionRequest

ConnectionAccepted

NewMessage

JobPosted

JobApplication

LegalDesk

SystemNotificationsOnly

LegalEyes

PlatformAnnouncements

BookmarkReminder(Optional)

##################################################
############ NOTIFICATION WORKFLOW ###############
##################################################

EventOccurs

↓

NotificationGenerated

↓

StoredInDatabase

↓

UnreadDotVisible

↓

UserOpensNotification

↓

UnreadDotRemoved

##################################################
################ EMAIL_SYSTEM ####################
##################################################

Provider=SupabaseSMTPOrConfiguredSMTP
OfficialEmailOnly=true
NoMarketingEmails=true

##################################################
################ EMAIL TYPES #####################
##################################################

InstructorApplicationSubmitted

InstructorApplicationApproved

InstructorApplicationRejected

PasswordReset

VerificationApproved

VerificationRejected

##################################################
############ PASSWORD RESET EMAIL ################
##################################################

Trigger

ForgotPassword

↓

ResetLink

↓

PasswordChanged

##################################################
########### INSTRUCTOR EMAIL FLOW ################
##################################################

ApplicationSubmitted

↓

ConfirmationEmail

ApplicationApproved

↓

ApprovalEmail

ApplicationRejected

↓

RejectionEmail

##################################################
############ VERIFICATION EMAIL FLOW #############
##################################################

VerificationApproved

↓

ApprovalEmail

VerificationRejected

↓

RejectionEmail

##################################################
############ EMAIL TEMPLATE RULES ################
##################################################

OfficialLogo=true

DarkTheme=true

ConsistentBranding=true

PersonalizedGreeting=true

ProfessionalTone=true

##################################################
################ CERTIFICATE #####################
##################################################

CertificateGeneratedAutomatically=true

CertificateEditable=false

CertificateDownloadPDF=true

CertificateVisibleInProfile=true

CertificateVerificationAvailable=true

##################################################
############ CERTIFICATE REQUIREMENTS ############
##################################################

CourseCompleted=true

QuizPassed=true

##################################################
############ CERTIFICATE CONTENT #################
##################################################

CertificateID

StudentName

CourseName

InstructorName

CompletionDate

IssueDate

PlatformLogo

ModuleLogo

AuthorizedSignature

QRCode(Optional)

VerificationURL

##################################################
########### CERTIFICATE DESIGN RULES #############
##################################################

Theme=Premium

MatchesPlatformDesign=true

UsesFrauncesHeading=true

UsesManropeBody=true

PrimaryColor=CharcoalBlack

AccentColor=Teal

Landscape=true

##################################################
######## CERTIFICATE VERIFICATION ################
##################################################

PublicVerification=true

VerificationMethod

CertificateID

VerificationPage

Displays

StudentName

CourseName

IssueDate

Status

##################################################
############ PROFILE CERTIFICATES ################
##################################################

VisibleInProfile=true

DownloadButton=true

VerificationButton=true

##################################################
################ SAMPLE CERTIFICATE ##############
##################################################

Student

Ananya Gupta

Course

Constitutional Law Fundamentals

Instructor

Adv. Rohan Mehta

CertificateID

LL-2026-000001

Status

Verified

##################################################
################ FINAL RULES #####################
##################################################

NotificationsSharedAcrossModules=true

EmailsOfficialOnly=true

CertificatesAutomaticallyGenerated=true

CertificateVerificationPermanent=true

NotificationSpecificationFrozen=true
