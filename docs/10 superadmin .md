#10_SUPERADMIN_MODULE

##MODULE_OVERVIEW

ModuleName=SuperAdmin
Access=ManualAccountOnly
Registration=false
VisibleToNormalUsers=false
SeparateDashboard=true
CanUsePlatformAsNormalUser=true
FullPlatformControl=true

##################################################
################ DASHBOARD #######################
##################################################

Sections

PlatformAnalytics

UserManagement

VerificationManagement

InstructorManagement

CourseManagement

LibraryManagement

JobManagement

PostManagement

Notifications

PlatformSettings

##################################################
################ ANALYTICS #######################
##################################################

Displays

TotalUsers

GeneralPublicCount

LawStudentCount

LawyerCount

LawFirmCount

InstructorCount

PendingVerifications

PendingInstructorApplications

PublishedCourses

TotalLessons

TotalCertificates

LibraryBooks

JobsPosted

PostsCreated

##################################################
################ USER MANAGEMENT #################
##################################################

Displays

ProfilePicture

FullName

Role

VerificationStatus

RegistrationDate

Actions

ViewProfile

ApproveVerification

RejectVerification

##################################################
############ VERIFICATION MANAGEMENT #############
##################################################

Displays

VerificationDocument

Role

SubmittedDate

ApplicantProfile

Actions

Approve

Reject

##################################################
############ INSTRUCTOR MANAGEMENT ###############
##################################################

Displays

Applicant

Experience

Expertise

Resume

SupportingDocuments

Status

Actions

Approve

Reject

##################################################
############## COURSE MANAGEMENT #################
##################################################

Displays

CourseTitle

Instructor

Category

Students

Status

Actions

View

Archive

Delete

##################################################
############### LIBRARY MANAGEMENT ###############
##################################################

VisibleOnlyToSuperAdmin=true

Sections

Categories

Books

##################################################
############ CREATE BOOK CATEGORY ################
##################################################

Fields

CategoryName

CategoryImage

SaveButton

##################################################
################ ADD BOOK ########################
##################################################

Fields

BookTitle

Author

Description

Category

CoverImage

PDFUpload

PublishButton

##################################################
################ EDIT BOOK #######################
##################################################

Editable

Title

Author

Description

Category

Cover

BookFile

##################################################
############### DELETE BOOK ######################
##################################################

ConfirmationRequired=true

##################################################
################ JOB MANAGEMENT ##################
##################################################

Displays

JobTitle

Organization

Status

Actions

View

Delete

##################################################
################ POST MANAGEMENT #################
##################################################

Displays

PostAuthor

Role

CreatedDate

Actions

View

Delete

##################################################
################ PLATFORM SETTINGS ###############
##################################################

Sections

GeneralSettings

PlatformInformation

##################################################
################ PERMISSIONS #####################
##################################################

CanViewEveryUser=true

CanApproveVerification=true

CanRejectVerification=true

CanApproveInstructor=true

CanRejectInstructor=true

CanManageCourses=true

CanManageLibrary=true

CanManageJobs=true

CanManagePosts=true

CannotRegisterAsSuperAdmin=true

##################################################
################ SAMPLE DATA #####################
##################################################

PendingVerification

AdvRohanMehta

PendingInstructor

LexAssociates

Book

ConstitutionOfIndia

Course

ConstitutionalLawFundamentals

##################################################
################ MODULE RULES ####################
##################################################

LibraryControlledOnlyBySuperAdmin=true
InstructorApprovalOnlyBySuperAdmin=true
VerificationApprovalOnlyBySuperAdmin=true
PlatformAnalyticsReadOnly=true
SuperAdminSpecificationFrozen=true
