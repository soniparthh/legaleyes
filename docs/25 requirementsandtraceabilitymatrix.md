#25_REQUIREMENTS_TRACEABILITY_MATRIX

##PURPOSE

SingleRequirementSource=true
EveryRequirementTraceable=true
UIToDatabaseTraceable=true
APIToRLS=true
FeatureToTest=true
RoleToPermission=true

##################################################
################ TRACEABILITY FORMAT #############
##################################################

Requirement

↓

Feature

↓

UI

↓

API

↓

Database

↓

Storage

↓

RLS

↓

Role

↓

Test

##################################################
################ AUTHENTICATION ##################
##################################################

AUTH

UI=LoginRegister

API=/auth/register
API=/auth/login
API=/auth/logout
API=/auth/session

Database=SupabaseAuth

RLS=AuthenticatedOnly

Roles=All

Tests=TEST_AUTH_001-008

##################################################
################ PROFILE #########################
##################################################

PROFILE

UI=Profile

API=/profile

Database=profiles

Storage=avatars,covers

RLS=OwnerOrSuperAdmin

Roles=All

Tests=TEST_PROFILE_001-006

##################################################
############ LAW STUDENT VERIFICATION ############
##################################################

STUDENT_VERIFICATION

UI=StudentProfileVerification

API=/student/details

Database=law_student_details

Storage=verificationdocuments

RLS=OwnerOrSuperAdmin

Roles=LawStudent,SuperAdmin

Tests=TEST_STUDENT_001-005

##################################################
################ LAWYER VERIFICATION ############
##################################################

LAWYER_VERIFICATION

UI=LawyerVerification

API=/lawyer/details

Database=lawyer_details

Storage=verificationdocuments

RLS=OwnerOrSuperAdmin

Roles=Lawyer,SuperAdmin

Tests=TEST_LAWYER_001-006

ProfessionalIDs

BarCouncilEnrollmentNumber

StateBarCouncil

Certificate

TraceTo=21_VERIFICATION_AND_ELIGIBILITY_MASTER

##################################################
################ LAW FIRM VERIFICATION ###########
##################################################

LAW_FIRM_VERIFICATION

UI=LawFirmVerification

API=/lawfirm/details

Database=lawfirm_details

Storage=verificationdocuments

RLS=OwnerOrSuperAdmin

Roles=LawFirm,SuperAdmin

Tests=TEST_FIRM_001-007

ProfessionalIDs

GSTIN

CIN

LLPIN

PAN

TraceTo=21_VERIFICATION_AND_ELIGIBILITY_MASTER

##################################################
############ INSTRUCTOR APPLICATION ##############
##################################################

INSTRUCTOR_APPLICATION

UI=InstructorApplication

API=/instructor/apply

Database=instructor_profiles

Storage=resumes,verificationdocuments

RLS=OwnerOrSuperAdmin

Roles=Lawyer,LawFirm,SuperAdmin

Tests=TEST_INSTRUCTOR_001-005

Approval=SuperAdmin

##################################################
################ INSTRUCTOR STUDIO ##############
##################################################

INSTRUCTOR_STUDIO

UI=InstructorStudio

API=/course/create
API=/course/update
API=/course/delete
API=/lesson/create
API=/quiz/create

Database=courses,lessons,quizzes,quiz_questions

Storage=coursevideos,coursenotes,courseresources

RLS=ApprovedInstructorOrOwnerOrSuperAdmin

Roles=ApprovedInstructor,SuperAdmin

Tests=TEST_INSTRUCTOR_003-005
Tests=TEST_COURSE_001-006
Tests=TEST_LESSON_001-005
Tests=TEST_QUIZ_001-005

##################################################
################ COURSE LEARNING #################
##################################################

COURSE_LEARNING

UI=Courses,CourseDetails,LessonPlayer

API=/courses
API=/course/:id
API=/lesson/:id

Database=courses,lessons

RLS=AuthenticatedRead

Roles=AuthenticatedUsers

Tests=TEST_COURSE_001-006
Tests=TEST_LESSON_001-005

##################################################
################ ENROLLMENT ######################
##################################################

ENROLLMENT

UI=CourseDetails,ContinueLearning

API=course-enrollment

Database=course_enrollments

RLS=OwnerOrInstructorOrSuperAdmin

Roles=AuthenticatedUser,Instructor,SuperAdmin

Tests=TEST_COURSE_004-005

##################################################
################ PROGRESS ########################
##################################################

COURSE_PROGRESS

UI=LessonPlayer,Dashboard

API=lesson-completion

Database=course_progress

RLS=OwnerOrInstructorOrSuperAdmin

Roles=Student,Instructor,SuperAdmin

Tests=TEST_LESSON_004-005

##################################################
################ QUIZ ############################
##################################################

QUIZ

UI=Quiz

API=/quiz/:id
API=/quiz/submit

Database=quizzes,quiz_questions,quiz_attempts

RLS=StudentOwnerOrCourseOwnerOrSuperAdmin

Roles=Student,Instructor,SuperAdmin

Tests=TEST_QUIZ_001-005

##################################################
################ CERTIFICATE #####################
##################################################

CERTIFICATE

UI=Certificate

API=/certificate/:id
API=/certificate/download/:id
API=/certificate/verify/:certificateid

Database=certificates

Storage=certificates

RLS=OwnerOrSuperAdminOrPublicVerification

Roles=Student,SuperAdmin

Tests=TEST_CERTIFICATE_001-005

##################################################
################ LIBRARY #########################
##################################################

LIBRARY

UI=Library,BookDetails,Reader

API=/library/categories
API=/library/books
API=/library/book/:id

Database=book_categories,books

Storage=books,bookcovers

RLS=AuthenticatedReadOrSuperAdminWrite

Roles=AuthenticatedUser,SuperAdmin

Tests=TEST_LIBRARY_001-007

##################################################
################ LEGAL EYES ######################
##################################################

LEGALEYES

UI=LegalEyes

API=/legaleyes/open
API=/legaleyes/bookmarks
API=/legaleyes/bookmark

ExistingProject=true

ExistingRSS=true

ExistingRSSBackend=true

Database=ExistingLegalEyesDatabase

Storage=ExistingLegalEyesStorage

RLS=ExistingLegalEyesPoliciesUntilMigration

Roles=AccordingToExistingLegalEyesPolicy

Tests=TEST_LEGALEYES_001-005

DoNotRebuild=true

##################################################
################ LEGALCONNECT ####################
##################################################

LEGALCONNECT

UI=Feed,Connections,Messages,Jobs,Profiles

API=/posts
API=/connection/send
API=/connection/accept
API=/messages
API=/jobs
API=/job/apply

Database=posts,comments,likes,connections,messages,jobs,job_applications

Storage=resumes,chatuploads

RLS=OwnerOrParticipantOrAuthorizedRole

Roles=AuthenticatedUsers,LawFirm,SuperAdmin

Tests=TEST_CONNECT_001-006
Tests=TEST_MESSAGE_001-004
Tests=TEST_JOB_001-007

##################################################
################ BOOKMARKS #######################
##################################################

BOOKMARKS

UI=Bookmarks

API=/bookmark/add
API=/bookmark/remove
API=/bookmarks

Database=bookmarks

RLS=OwnerOnly

Roles=AuthenticatedUsers

Tests=TEST_BOOKMARK_001-005

Modules

LegalLearn

LegalConnect

LegalEyes

Library

Jobs

##################################################
################ NOTIFICATIONS ###################
##################################################

NOTIFICATIONS

UI=NotificationCenter

API=/notifications
API=/notification/read

Database=notifications

RLS=OwnerOnly

Roles=AuthenticatedUsers

Tests=TEST_NOTIFICATION_001-005

##################################################
################ LEGALDESK #######################
##################################################

LEGALDESK

UI=Chat,History,Dashboard

API=/chat/create
API=/chat/history
API=/chat/send
API=/chat/upload
API=/chat/regenerate

Database=chat_sessions,chat_messages

Storage=chatuploads

RLS=ChatOwner

Roles=AuthenticatedUsers

Tests=TEST_AI_001-008

##################################################
################ AI + RAG ########################
##################################################

AI_RAG

UI=LegalDesk

API=/ai/legal-query
API=/ai/document-summary
API=/ai/document-explain

Services=Gemini,RAG

Database=KnowledgeSources,Embeddings

Storage=AuthorizedDocuments

RLS=UserPermissionFilter

Roles=AuthenticatedUsers

Tests=TEST_RAG_001-005

Security=TEST_AI_007

##################################################
################ SUPERADMIN ######################
##################################################

SUPERADMIN

UI=SuperAdminDashboard

API=/admin/\*

Database=AllAdministrativeTables

Storage=AllAuthorizedAdministrativeBuckets

RLS=SuperAdmin

Role=SuperAdminOnly

Tests=TEST_ADMIN_001-007

##################################################
################ SECURITY ########################
##################################################

SECURITY

Requirements

Authentication

Authorization

RLS

IDORProtection

XSSProtection

SQLInjectionProtection

CSRFProtection

FileUploadSecurity

RateLimiting

AIInjectionProtection

RAGIsolation

TraceTo=23_SECURITY_AND_THREAT_MODEL

Tests=TEST_SECURITY_001-008
Tests=TEST_RLS_001-006

##################################################
################ DATA PRIVACY ####################
##################################################

PRIVACY

Requirements

PrivateProfiles

PrivateDocuments

PrivateChats

PrivateBookmarks

PrivateApplications

ProfessionalIdentifiers

AccountDeletion

Retention

TraceTo=23_SECURITY_AND_THREAT_MODEL

TraceTo=FutureDataLifecycleMaster

##################################################
################ UI ACCEPTANCE ###################
##################################################

EveryFeature

↓

Desktop

↓

Laptop

↓

Tablet

↓

Mobile

↓

Loading

↓

Empty

↓

Error

↓

Success

TraceTo=24_TEST_CASES_AND_ACCEPTANCE_CRITERIA

##################################################
################ SAMPLE DATA #####################
##################################################

EveryFeatureHasSample=true

Samples

GeneralPublic

LawStudent

Lawyer

LawFirm

Instructor

Course

Lesson

Video

Notes

Resource

Quiz

Certificate

Book

BookCategory

LawyerProfile

LawFirmProfile

Job

JobApplication

Post

Connection

Message

LegalEyesArticle

LegalDeskChat

Notification

Bookmark

SuperAdminReview

TraceTo=SampleDataMaster

##################################################
################ ROLE TRACEABILITY ###############
##################################################

GENERAL_PUBLIC

Profile

LegalEyes

Library

PublicContent

LimitedConnectFeatures

LAW_STUDENT

Profile

LegalLearn

Library

LegalConnect

Jobs

LegalEyes

LAWYER

Profile

Verification

LegalLearn

LegalConnect

Jobs

InstructorApplication

LegalEyes

LEGAL_FIRM

Profile

Verification

LegalConnect

Jobs

InstructorApplication

LegalEyes

INSTRUCTOR

ApprovedLawyerOrLawFirm

InstructorStudio

Courses

Lessons

Quizzes

CourseAnalytics

SUPERADMIN

FullAdministrativeAccess

VerificationManagement

InstructorManagement

CourseManagement

LibraryManagement

JobManagement

PostManagement

AuditManagement

##################################################
############ REQUIREMENT STATUS ##################
##################################################

EachRequirementMustHave

Defined

Implemented

Tested

Accepted

NoUnmappedRequirement=true

NoUntestedFeature=true

NoFeatureWithoutPermission=true

NoPrivateDataWithoutRLS=true

NoRoleWithoutDefinedCapabilities=true

##################################################
################ CHANGE CONTROL ##################
##################################################

AnyNewFeatureMustUpdate

RequirementDocument

DatabaseSchema

API

RLS

UI

Security

TestCases

TraceabilityMatrix

AnyChangedFeatureMustUpdateAllAffectedDocuments=true

##################################################
################ FINAL RULES #####################

TraceabilityMandatory=true

EveryFeatureMapped=true

EveryRoleMapped=true

EveryAPI mapped=true

EveryTableMapped=true

EveryRLSRuleMapped=true

EveryCriticalRequirementTested=true

NoOrphanRequirement=true

NoOrphanFeature=true

NoOrphanTest=true

TraceabilitySpecificationFrozen=true
