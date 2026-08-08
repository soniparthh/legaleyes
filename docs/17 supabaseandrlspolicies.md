#17_SUPABASE_RLS_POLICIES

##OVERVIEW

RLS=Enabled

EnabledOnAllTables=true

DefaultPolicy=DenyAll

AuthenticationRequired=true

##################################################
################ GLOBAL RULES ####################
##################################################

AuthenticatedUsersOnly=true

AnonymousUsers=false

SuperAdminBypassesNormalPolicies=true

UsersCanOnlyModifyOwnData=true

##################################################
################ PROFILES ########################
##################################################

SELECT

Owner

SuperAdmin

UPDATE

Owner

SuperAdmin

INSERT

AuthenticatedUser

DELETE

Owner

SuperAdmin

##################################################
############ ROLE DETAIL TABLES ##################
##################################################

LawStudentDetails

Owner

SuperAdmin

LawyerDetails

Owner

SuperAdmin

LawFirmDetails

Owner

SuperAdmin

##################################################
############ VERIFICATION DOCUMENTS ##############
##################################################

SELECT

Owner

SuperAdmin

INSERT

Owner

UPDATE

SuperAdmin

DELETE

SuperAdmin

##################################################
########## INSTRUCTOR APPLICATIONS ###############
##################################################

SELECT

Owner

SuperAdmin

INSERT

Lawyer

LawFirm

UPDATE

SuperAdmin

DELETE

SuperAdmin

##################################################
################ COURSES #########################
##################################################

SELECT

EveryoneAuthenticated

INSERT

ApprovedInstructor

UPDATE

CourseOwner

SuperAdmin

DELETE

CourseOwner

SuperAdmin

##################################################
################ LESSONS #########################
##################################################

SELECT

AuthenticatedUsers

INSERT

CourseOwner

SuperAdmin

UPDATE

CourseOwner

SuperAdmin

DELETE

CourseOwner

SuperAdmin

##################################################
################ QUIZZES #########################
##################################################

SELECT

AuthenticatedUsers

INSERT

CourseOwner

SuperAdmin

UPDATE

CourseOwner

SuperAdmin

DELETE

CourseOwner

SuperAdmin

##################################################
############ QUIZ ATTEMPTS #######################
##################################################

SELECT

AttemptOwner

CourseOwner

SuperAdmin

INSERT

EnrolledStudent

UPDATE

Never

DELETE

SuperAdmin

##################################################
############ COURSE ENROLLMENTS ##################
##################################################

SELECT

EnrollmentOwner

Instructor

SuperAdmin

INSERT

AuthenticatedUsers

UPDATE

Never

DELETE

EnrollmentOwner

SuperAdmin

##################################################
############ COURSE PROGRESS #####################
##################################################

SELECT

Owner

Instructor

SuperAdmin

INSERT

Owner

UPDATE

Owner

DELETE

SuperAdmin

##################################################
############ CERTIFICATES ########################
##################################################

SELECT

Owner

SuperAdmin

PublicVerificationEndpoint

INSERT

SystemOnly

UPDATE

Never

DELETE

SuperAdmin

##################################################
################ LIBRARY #########################
##################################################

LibraryCategories

SELECT

AuthenticatedUsers

INSERT

SuperAdmin

UPDATE

SuperAdmin

DELETE

SuperAdmin

LibraryBooks

SELECT

AuthenticatedUsers

INSERT

SuperAdmin

UPDATE

SuperAdmin

DELETE

SuperAdmin

##################################################
################ POSTS ###########################
##################################################

SELECT

AuthenticatedUsers

INSERT

AuthenticatedUsers

UPDATE

Owner

DELETE

Owner

SuperAdmin

##################################################
############ CONNECTION REQUESTS #################
##################################################

SELECT

Sender

Receiver

SuperAdmin

INSERT

AuthenticatedUsers

UPDATE

Receiver

SuperAdmin

DELETE

Sender

Receiver

SuperAdmin

##################################################
################ MESSAGES ########################
##################################################

SELECT

ConnectionParticipants

SuperAdmin

INSERT

ConnectionParticipants

UPDATE

Never

DELETE

SuperAdmin

##################################################
################ JOBS ############################
##################################################

SELECT

AuthenticatedUsers

INSERT

LawFirm

SuperAdmin

UPDATE

JobOwner

SuperAdmin

DELETE

JobOwner

SuperAdmin

##################################################
############ JOB APPLICATIONS ####################
##################################################

SELECT

Applicant

JobOwner

SuperAdmin

INSERT

AuthenticatedUsers

UPDATE

Never

DELETE

Applicant

SuperAdmin

##################################################
################ BOOKMARKS #######################
##################################################

SELECT

Owner

INSERT

Owner

UPDATE

Never

DELETE

Owner

##################################################
############ NOTIFICATIONS #######################
##################################################

SELECT

Owner

SuperAdmin

INSERT

SystemOnly

UPDATE

Owner

DELETE

Never

##################################################
############ CHAT SESSIONS #######################
##################################################

SELECT

Owner

INSERT

Owner

UPDATE

Owner

DELETE

Owner

##################################################
############ CHAT MESSAGES #######################
##################################################

SELECT

Owner

INSERT

Owner

UPDATE

Never

DELETE

Owner

##################################################
############ CHAT UPLOADS ########################
##################################################

SELECT

Owner

INSERT

Owner

DELETE

Owner

##################################################
################ STORAGE #########################
##################################################

avatars

Read

Everyone

Write

Owner

covers

Read

Everyone

Write

Owner

verificationdocuments

Read

Owner

SuperAdmin

Write

Owner

coursevideos

Read

AuthenticatedUsers

Write

InstructorOwner

coursenotes

Read

EnrolledStudents

Write

InstructorOwner

courseresources

Read

EnrolledStudents

Write

InstructorOwner

books

Read

AuthenticatedUsers

Write

SuperAdmin

bookcovers

Read

AuthenticatedUsers

Write

SuperAdmin

certificates

Read

Owner

SuperAdmin

resumes

Read

Applicant

Employer

SuperAdmin

Write

Applicant

chatuploads

Read

Owner

Write

Owner

##################################################
############ SUPERADMIN ##########################
##################################################

FullReadAccess=true

FullWriteAccess=true

CanManageEveryTable=true

##################################################
################ FINAL RULES #####################

RLSOnEveryTable=true

LeastPrivilegeModel=true

OwnerBasedAccess=true

RoleBasedAccess=true

StorageProtected=true

RLSSpecificationFrozen=true
