#15_VALIDATIONS_AND_BUSINESS_RULES

##GLOBAL_VALIDATIONS

AuthenticationRequired=true

ProfileCompletionRequired=true

RoleMandatory=true

OneAccountPerEmail=true

OneProfilePerUser=true

##################################################
################ PROFILE #########################
##################################################

FullName

Required=true

MinimumCharacters=3

MaximumCharacters=100

Username

Optional=true

Unique=true

Bio

MaximumCharacters=500

ProfilePicture

Optional=true

CoverPicture

Optional=true

##################################################
############ LAW STUDENT VALIDATION ##############
##################################################

CollegeName

Required=true

Course

Required=true

Semester

Required=true

CollegeIdentityCard

Required=true

##################################################
############### LAWYER VALIDATION ################
##################################################

BarCouncilNumber

Required=true

Unique=true

BarCouncilState

Required=true

Experience

Required=true

Specialization

Required=true

BarCouncilDocument

Required=true

##################################################
############ LAW FIRM VALIDATION #################
##################################################

OrganizationName

Required=true

PracticeAreas

Required=true

FirmRegistrationDocument

Required=true

##################################################
########### INSTRUCTOR VALIDATION ################
##################################################

ApplicationRequired=true

ResumeRequired=true

ExperienceRequired=true

SupportingDocumentsRequired=true

ApprovalRequired=true

##################################################
############ COURSE VALIDATION ###################
##################################################

CourseTitle

Required=true

UniquePerInstructor=true

Description

Required=true

Thumbnail

Required=true

Category

Required=true

Instructor

ApprovedOnly=true

##################################################
############ LESSON VALIDATION ###################
##################################################

LessonTitle

Required=true

VideoRequired=true

OnlyOneVideoSourceAllowed=true

VideoUpload

OR

VideoURL

##################################################
############## QUIZ VALIDATION ###################
##################################################

QuizTitle

Required=true

MinimumQuestionCount=1

CorrectAnswerRequired=true

PassingPercentageRequired=true

##################################################
############ ENROLLMENT VALIDATION ###############
##################################################

UserCannotEnrollTwice=true

##################################################
############ CERTIFICATE VALIDATION ##############
##################################################

AllLessonsCompleted=true

QuizPassed=true

CertificateGeneratedAutomatically=true

##################################################
############ LIBRARY VALIDATION ##################
##################################################

OnlySuperAdminCanAddBooks=true

BookPDFRequired=true

CoverImageRequired=true

CategoryRequired=true

##################################################
############## CONNECTION VALIDATION #############
##################################################

CannotConnectYourself=true

DuplicateRequestsForbidden=true

##################################################
############### CHAT VALIDATION ##################
##################################################

ConnectionRequired=true

EmptyMessageForbidden=true

##################################################
################ JOB VALIDATION ##################
##################################################

OnlyLawFirmCanPostJobs=true

JobTitleRequired=true

DescriptionRequired=true

DeadlineRequired=true

##################################################
############ APPLICATION VALIDATION ##############
##################################################

ResumeRequired=true

DuplicateApplicationsForbidden=true

##################################################
################ POST VALIDATION #################
##################################################

EmptyPostForbidden=true

##################################################
############ LEGALDESK VALIDATION ################
##################################################

PromptRequired=true

EmptyPromptForbidden=true

UploadedDocumentOptional=true

##################################################
############ FILE VALIDATION #####################
##################################################

UnsupportedFormatsRejected=true

FileSizeChecked=true

##################################################
############ DELETE VALIDATION ###################
##################################################

DeleteAccountRequiresConfirmation=true

DeleteChatRequiresConfirmation=true

DeleteBookRequiresConfirmation=true

DeleteCourseRequiresConfirmation=true

##################################################
############ SUPERADMIN VALIDATION ###############
##################################################

OnlySuperAdminCanApproveVerification=true

OnlySuperAdminCanApproveInstructor=true

OnlySuperAdminCanManageLibrary=true

##################################################
################ FINAL RULES #####################
##################################################

EveryInputValidated=true

EveryUploadValidated=true

EveryPermissionValidated=true

BusinessRulesFrozen=true
