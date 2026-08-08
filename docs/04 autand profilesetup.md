#04_AUTHENTICATION_AND_PROFILE_SYSTEM

##AUTHENTICATION_PROVIDER

Provider=SupabaseAuth
AuthenticationType=EmailPassword
GuestAccess=false
SingleAccountPerEmail=true
SessionPersistent=true
ForgotPassword=true
EmailVerification=false
GoogleLogin=false
OTPLogin=false

##################################################
################ REGISTRATION ####################
##################################################

RegistrationFlow

Register

↓

CreateSupabaseUser

↓

Login

↓

RedirectToProfileCompletion

RegistrationFields

FullName

Email

Password

ConfirmPassword

RoleSelection

AvailableRoles

GeneralPublic

LawStudent

Lawyer

LawFirm

UnavailableRoles

Instructor

SuperAdmin

##################################################
################ LOGIN ###########################
##################################################

LoginFields

Email

Password

ForgotPassword

SuccessfulLogin

↓

CheckProfileCompletion

Completed

↓

Dashboard

Incomplete

↓

ProfileCompletion

##################################################
########## FIRST PROFILE COMPLETION ##############
##################################################

Mandatory=true
OccursOnlyFirstLogin=true

CommonFields

ProfilePicture(Optional)

FullName

Username(Optional)

Bio(Optional)

DateOfBirth(Optional)

Gender(Optional)

Phone(Optional)

Role

##################################################
############ ROLE SPECIFIC FIELDS ################
##################################################

GeneralPublic

NoAdditionalVerification

LawStudent

CollegeName

Course

Semester

CollegeIdentityCard

Lawyer

BarCouncilNumber

BarCouncilState

YearsExperience

Specialization

CurrentWorkStatus

Skills

CasesHandled

BarCouncilEnrollmentCertificateOrBarCouncilID

LawFirm

OrganizationName

Website

Address

ContactNumber

PracticeAreas

FirmRegistrationDocument

##################################################
############ PROFILE COMPLETION ##################
##################################################

SaveProfile

↓

UploadVerificationDocumentIfRequired

↓

StoreDatabase

↓

Dashboard

##################################################
############ PROFILE DASHBOARD ###################
##################################################

VisibleFields

ProfilePicture

CoverPicture

FullName

Username

Role

VerificationStatus

Bio

Skills

CurrentWorkStatus

Certificates

Bookmarks

##################################################
############ PROFILE EDIT ########################
##################################################

Editable

ProfilePicture

CoverPicture

Username

Bio

Phone

Skills

CurrentWorkStatus

PracticeAreas

Website

Address

NonEditable

Email

Role

##################################################
############ PROFILE PICTURE #####################
##################################################

Upload=true
Remove=true
Replace=true

##################################################
############ COVER PICTURE #######################
##################################################

Upload=true
Remove=true
Replace=true

##################################################
############ VERIFICATION STATUS #################
##################################################

PossibleStatus

None

Pending

Approved

Rejected

VisibleToUser=true

VisibleToPublic=false

##################################################
########### INSTRUCTOR APPLICATION ###############
##################################################

EligibleRoles

Lawyer

LawFirm

ApplicationButtonVisible=true

ApplicationFields

Experience

Expertise

Resume

SupportingDocuments

Workflow

Submit

↓

Pending

↓

SuperAdminReview

↓

Approved

OR

Rejected

Approved

↓

InstructorStudioVisible

Rejected

↓

ReapplyAllowed

##################################################
################ SETTINGS ########################
##################################################

Sections

EditProfile

ChangePassword

DeleteAccount

Logout

##################################################
############ CHANGE PASSWORD #####################
##################################################

CurrentPassword

NewPassword

ConfirmPassword

##################################################
############ DELETE ACCOUNT ######################
##################################################

ConfirmationRequired=true

Deletes

Profile

Bookmarks

Chats

Notifications

Connections

Messages

Applications

CertificatesRemain=true

##################################################
################ LOGOUT ##########################
##################################################

LogoutEveryDevice=false

LogoutCurrentDevice=true

##################################################
################ ROLE PERMISSIONS ################
##################################################

GeneralPublic

ViewCourses

EnrollCourses

ReadLegalEyes

UseLegalDesk

UseLegalConnect

Bookmark

LawStudent

GeneralPublicPermissions

Lawyer

GeneralPublicPermissions

ApplyInstructor

CreateProfessionalProfile

ConnectWithOthers

LawFirm

GeneralPublicPermissions

PostJobs

ManageApplications

Instructor

InstructorStudio

CreateCourses

ManageCourses

ManageLessons

ManageQuizzes

ViewOwnStudents

SuperAdmin

FullPlatformAccess

##################################################
################ SECURITY ########################
##################################################

OneProfilePerUser=true
OneRolePerProfile=true
VerificationDocumentsPrivate=true
PasswordsManagedBySupabase=true
ProfileOwnerCanEditOwnProfileOnly=true
SuperAdminCanViewAllProfiles=true

##################################################
################ SAMPLE USERS ####################
##################################################

GeneralPublic

Name=RahulSharma

LawStudent

Name=AnanyaGupta
College=NationalLawUniversity

Lawyer

Name=AdvRohanMehta
BarCouncil=MH12345

LawFirm

Name=LexAssociates

Instructor

Name=AdvRohanMehta
Status=Approved

SuperAdmin

CreatedManually=true

##################################################
################ FINAL RULES #####################
##################################################

ProfileCompletionMandatory=true
ProfileSharedAcrossModules=true
AuthenticationSharedAcrossModules=true
SettingsSharedAcrossModules=true
RoleImmutableAfterRegistration=true
AuthenticationSpecificationFrozen=true
