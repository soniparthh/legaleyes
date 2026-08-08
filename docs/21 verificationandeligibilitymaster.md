#21_VERIFICATION_AND_ELIGIBILITY_MASTER

##PURPOSE

RoleVerificationRequired=true

PreventFakeProfiles=true

ProfessionalTrust=true

InstructorQuality=true

PlatformCredibility=true

##################################################
################ ROLE ELIGIBILITY ################
##################################################

GeneralPublic

VerificationRequired=false

LawStudent

VerificationRequired=true

Lawyer

VerificationRequired=true

LawFirm

VerificationRequired=true

Instructor

ApplicationRequired=true

ApprovalRequired=true

SuperAdmin

ManualCreationOnly=true

##################################################
############ GENERAL PUBLIC ######################
##################################################

Required

FullName

Email

Password

ProfileCompletion

Optional

ProfilePicture

Username

Bio

DOB

Gender

##################################################
############ LAW STUDENT #########################
##################################################

Required

FullName

Email

University

College

Course

Semester

GraduationYear

StudentIdentityCard

VerificationDocument

Optional

LinkedIn

Skills

Bio

##################################################
######## LAW STUDENT DOCUMENT RULES ##############
##################################################

AcceptedDocuments

CollegeIdentityCard

BonafideCertificate

UniversityEnrollmentLetter

Formats

PDF

JPG

JPEG

PNG

MaximumSize

10MB

##################################################
################ LAWYER ##########################
##################################################

Required

FullName

Email

BarCouncilEnrollmentNumber

StateBarCouncil

PracticeState

ExperienceYears

PrimarySpecialization

EnrollmentCertificate

VerificationDocument

Optional

LinkedIn

Website

OfficeAddress

LanguagesKnown

Bio

##################################################
########### BAR COUNCIL VALIDATION ###############
##################################################

EnrollmentNumber

Required=true

Unique=true

StateRequired=true

CertificateRequired=true

DuplicateNotAllowed=true

##################################################
############ SPECIALIZATION OPTIONS ##############
##################################################

ConstitutionalLaw

CriminalLaw

CivilLaw

CorporateLaw

FamilyLaw

CyberLaw

TaxationLaw

LabourLaw

ConsumerLaw

IntellectualPropertyLaw

EnvironmentalLaw

InternationalLaw

Arbitration

PropertyLaw

##################################################
################ LAW FIRM ########################
##################################################

Required

OrganizationName

PracticeAreas

OrganizationAddress

AuthorizedRepresentative

RepresentativeDesignation

FirmRegistrationDocument

VerificationDocument

Optional

GSTIN

CIN

LLPIN

PAN

Website

LinkedIn

##################################################
############ LAW FIRM DOCUMENTS ##################
##################################################

AcceptedDocuments

FirmRegistrationCertificate

CertificateOfIncorporation

GSTCertificate

LLPRegistration

PANCard

##################################################
############ GST VALIDATION ######################
##################################################

GSTIN

Optional=true

Unique=true

IfProvided

ValidateFormat=true

##################################################
############ CIN VALIDATION ######################
##################################################

CIN

Optional=true

Unique=true

##################################################
########### LLP VALIDATION #######################
##################################################

LLPIN

Optional=true

Unique=true

##################################################
############ INSTRUCTOR ELIGIBILITY ##############
##################################################

EligibleRoles

Lawyer

LawFirmRepresentative

##################################################
########### INSTRUCTOR REQUIREMENTS ##############
##################################################

Required

Resume

TeachingExperience

LegalExperience

AreaOfExpertise

SampleCourseOutline

SupportingDocuments

Optional

TeachingCertificates

VideoIntroduction

LinkedIn

##################################################
############ INSTRUCTOR REVIEW ###################
##################################################

ReviewedBy

SuperAdmin

Decision

Approve

Reject

##################################################
############ REJECTION REASONS ###################
##################################################

IncompleteDocuments

UnreadableDocuments

DuplicateSubmission

InvalidEnrollmentNumber

InvalidRegistration

InsufficientExperience

IncorrectInformation

##################################################
############ REAPPLICATION #######################
##################################################

RejectedUser

↓

CanEditInformation

↓

CanUploadNewDocuments

↓

Resubmit

##################################################
############ DOCUMENT VALIDATION #################
##################################################

AcceptedFormats

PDF

JPG

JPEG

PNG

MaximumSize

10MB

VirusScan=true

##################################################
############ PROFILE BADGES ######################
##################################################

VerifiedLawStudent

VerifiedLawyer

VerifiedLawFirm

ApprovedInstructor

##################################################
############ PROFILE VISIBILITY ##################
##################################################

GeneralPublic

BasicProfileOnly

LawStudent

VerificationBadge

Lawyer

VerificationBadge

PracticeAreas

Experience

LawFirm

VerificationBadge

PracticeAreas

Organization

##################################################
############ SUPERADMIN ACTIONS ##################
##################################################

ViewDocuments

ApproveVerification

RejectVerification

RequestResubmission

ApproveInstructor

RejectInstructor

##################################################
############ AUDIT LOG ###########################
##################################################

Store

SubmissionDate

Reviewer

Decision

Reason

UpdatedAt

##################################################
################ SAMPLE DATA #####################
##################################################

LawStudent

University=NationalLawUniversityDelhi

Course=BALLB(Hons)

Semester=7

Document=CollegeID.pdf

Lawyer

EnrollmentNumber=MH12345

StateBarCouncil=Maharashtra

Certificate=EnrollmentCertificate.pdf

LawFirm

Organization=LexAssociates

GSTIN=27ABCDE1234F1Z5

CIN=L12345MH2022PLC123456

Document=FirmRegistration.pdf

Instructor

Resume=Resume.pdf

Experience=8Years

Status=Approved

##################################################
################ FINAL RULES #####################

VerificationBadgeOnlyAfterApproval=true

DuplicateProfessionalIDsForbidden=true

InstructorApprovalMandatory=true

SuperAdminOnlyCanApprove=true

EligibilitySpecificationFrozen=true
