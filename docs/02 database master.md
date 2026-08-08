#02_DATABASE_MASTER

##DATABASE_OVERVIEW

Database=SupabasePostgreSQL
Authentication=SupabaseAuth
PrimaryKey=UUID
ForeignKeys=Mandatory
CreatedAt=Mandatory
UpdatedAt=Mandatory
RowLevelSecurity=Enabled
SoftDelete=false
DatabaseNormalization=3NF

##GLOBAL_DATABASE_RULES

EveryTableUsesUUID=true
EveryTableHasCreatedAt=true
EveryTableHasUpdatedAt=true
EveryTableUsesForeignKeys=true
NoDuplicateInformation=true
OnePurposePerTable=true
NoRedundantColumns=true
UserOwnershipRequired=true

##################################################
################ AUTHENTICATION ##################
##################################################

##AUTH_USERS

Purpose=SupabaseManagedAuthentication

Columns
id
email
encrypted_password
created_at
updated_at

ManagedBy=Supabase

##################################################
################## PROFILES ######################
##################################################

##PROFILES

Purpose=MasterProfile

Columns

id
user_id
role
full_name
username
email
phone
bio
profile_picture
cover_picture
date_of_birth
gender
verification_status
created_at
updated_at

ForeignKey

user_id->auth.users.id

VerificationStatus

None
Pending
Approved
Rejected

##################################################
############ GENERAL PUBLIC ######################
##################################################

GeneralPublicUsesOnlyProfilesTable=true

##################################################
################ LAW STUDENTS ####################
##################################################

##LAW_STUDENT_DETAILS

Columns

id
profile_id
college_name
course
semester
college_identity_card
created_at
updated_at

ForeignKey

profile_id->profiles.id

##################################################
################## LAWYERS #######################
##################################################

##LAWYER_DETAILS

Columns

id
profile_id
bar_council_number
bar_council_state
experience_years
current_work_status
specialization
skills
cases_handled
bar_council_document
created_at
updated_at

ForeignKey

profile_id->profiles.id

##################################################
################## LAW FIRMS #####################
##################################################

##LAW_FIRM_DETAILS

Columns

id
profile_id
organization_name
website
address
contact_number
practice_areas
firm_registration_document
created_at
updated_at

ForeignKey

profile_id->profiles.id

##################################################
############ INSTRUCTOR APPLICATIONS #############
##################################################

##INSTRUCTOR_APPLICATIONS

Columns

id
profile_id
experience
expertise
resume
supporting_documents
application_status
rejection_reason
applied_at
reviewed_at

ApplicationStatus

Pending
Approved
Rejected

ForeignKey

profile_id->profiles.id

##################################################
################ COURSE CATEGORY #################
##################################################

##COURSE_CATEGORIES

Columns

id
category_name
category_image
description
created_at

##################################################
#################### COURSES #####################
##################################################

##COURSES

Columns

id
instructor_profile_id
category_id
course_title
course_description
thumbnail
difficulty
price
language
duration
rating
total_students
course_status
created_at
updated_at

CourseStatus

Draft
Published
Archived

ForeignKeys

instructor_profile_id->profiles.id
category_id->course_categories.id

##################################################
#################### LESSONS #####################
##################################################

##LESSONS

Columns

id
course_id
lesson_number
lesson_title
lesson_description
video_source
uploaded_video
embedded_video_url
lesson_duration
created_at

VideoSource

Upload
EmbeddedURL

ForeignKey

course_id->courses.id

##################################################
################ LESSON NOTES ####################
##################################################

##LESSON_NOTES

Columns

id
lesson_id
title
pdf_file
created_at

ForeignKey

lesson_id->lessons.id

##################################################
############### LESSON RESOURCES #################
##################################################

##LESSON_RESOURCES

Columns

id
lesson_id
title
resource_file
created_at

ForeignKey

lesson_id->lessons.id

##################################################
##################### QUIZZES ####################
##################################################

##QUIZZES

Columns

id
lesson_id
quiz_title
passing_percentage
created_at

ForeignKey

lesson_id->lessons.id

##################################################
################ QUIZ QUESTIONS ##################
##################################################

##QUIZ_QUESTIONS

Columns

id
quiz_id
question
option_a
option_b
option_c
option_d
correct_answer

ForeignKey

quiz_id->quizzes.id

##################################################
################ QUIZ ATTEMPTS ###################
##################################################

##QUIZ_ATTEMPTS

Columns

id
quiz_id
user_id
score
passed
attempt_number
completed_at

ForeignKeys

quiz_id->quizzes.id
user_id->auth.users.id

##################################################
################ COURSE ENROLLMENTS ##############
##################################################

##COURSE_ENROLLMENTS

Columns

id
course_id
user_id
progress_percentage
completed
enrolled_at

ForeignKeys

course_id->courses.id
user_id->auth.users.id

##################################################
################## CERTIFICATES ##################
##################################################

##CERTIFICATES

Columns

id
certificate_id
course_id
user_id
certificate_file
issued_date
verification_status

ForeignKeys

course_id->courses.id
user_id->auth.users.id

##################################################
################ LIBRARY CATEGORY ################
##################################################

##LIBRARY_CATEGORIES

Columns

id
category_name
category_image
created_at

##################################################
################ LIBRARY BOOKS ###################
##################################################

##LIBRARY_BOOKS

Columns

id
category_id
title
author
cover_image
book_file
description
created_at

ForeignKey

category_id->library_categories.id

##################################################
##################### POSTS ######################
##################################################

##POSTS

Columns

id
profile_id
content
image
created_at

ForeignKey

profile_id->profiles.id

##################################################
################## CONNECTIONS ###################
##################################################

##CONNECTIONS

Columns

id
sender_profile
receiver_profile
status
created_at

Status

Pending
Accepted

ForeignKeys

sender_profile->profiles.id
receiver_profile->profiles.id

##################################################
################### MESSAGES #####################
##################################################

##MESSAGES

Columns

id
connection_id
sender_profile
message
attachment
created_at

ForeignKeys

connection_id->connections.id
sender_profile->profiles.id

##################################################
###################### JOBS ######################
##################################################

##JOBS

Columns

id
employer_profile
job_title
job_description
location
salary
experience_required
employment_type
deadline
job_status
created_at

JobStatus

Active
Closed
Expired

ForeignKey

employer_profile->profiles.id

##################################################
################ JOB APPLICATIONS ################
##################################################

##JOB_APPLICATIONS

Columns

id
job_id
applicant_profile
resume
applied_at

ForeignKeys

job_id->jobs.id
applicant_profile->profiles.id

##################################################
################ NOTIFICATIONS ###################
##################################################

##NOTIFICATIONS

Columns

id
user_id
title
description
module
is_read
created_at

Module

LegalEyes
LegalLearn
LegalConnect
LegalDesk

ForeignKey

user_id->auth.users.id

##################################################
################### BOOKMARKS ####################
##################################################

##BOOKMARKS

Columns

id
user_id
module
reference_id
title
created_at

Module

LegalEyes
Library

ForeignKey

user_id->auth.users.id

##################################################
################ CHAT SESSIONS ###################
##################################################

##CHAT_SESSIONS

Columns

id
user_id
chat_title
created_at

ForeignKey

user_id->auth.users.id

##################################################
################ CHAT MESSAGES ###################
##################################################

##CHAT_MESSAGES

Columns

id
chat_session_id
sender
message
attachment
created_at

Sender

User
AI

ForeignKey

chat_session_id->chat_sessions.id

##################################################
#################### SETTINGS ####################
##################################################

##USER_SETTINGS

Columns

id
user_id
theme
created_at

ForeignKey

user_id->auth.users.id

##################################################
###################### INDEXES ###################
##################################################

profiles.user_id
courses.category_id
courses.instructor_profile_id
lessons.course_id
lesson_notes.lesson_id
lesson_resources.lesson_id
quiz_questions.quiz_id
quiz_attempts.user_id
course_enrollments.user_id
notifications.user_id
bookmarks.user_id
connections.sender_profile
connections.receiver_profile
messages.connection_id
jobs.employer_profile
job_applications.job_id
chat_sessions.user_id
chat_messages.chat_session_id

##################################################
###################### RLS #######################
##################################################

UsersCanAccessOwnProfileOnly=true
UsersCanAccessOwnBookmarksOnly=true
UsersCanAccessOwnCertificatesOnly=true
UsersCanAccessOwnNotificationsOnly=true
UsersCanAccessOwnChatsOnly=true
EmployersCanManageOwnJobsOnly=true
ApplicantsCanViewOwnApplicationsOnly=true
InstructorCanManageOwnCoursesOnly=true
SuperAdminFullAccess=true
##################################################
############## COURSE PROGRESS ###################
##################################################

##COURSE_PROGRESS

Purpose=TrackIndividualLessonProgress

Columns

id
enrollment_id
lesson_id
completed
completed_at
last_watched_timestamp

ForeignKeys

enrollment_id->course_enrollments.id
lesson_id->lessons.id

##################################################
################ COURSE RATINGS ##################
##################################################

##COURSE_RATINGS

Columns

id
course_id
user_id
rating
review
created_at

RatingRange

1
2
3
4
5

ForeignKeys

course_id->courses.id
user_id->auth.users.id

##################################################
################ LIBRARY BOOKMARKS ###############
##################################################

##LIBRARY_BOOKMARKS

Columns

id
user_id
book_id
created_at

ForeignKeys

user_id->auth.users.id
book_id->library_books.id

##################################################
################ JOB BOOKMARKS ###################
##################################################

##JOB_BOOKMARKS

Columns

id
user_id
job_id
created_at

ForeignKeys

user_id->auth.users.id
job_id->jobs.id

##################################################
############ CONNECTION REQUESTS #################
##################################################

##CONNECTION_REQUESTS

Columns

id
sender_profile
receiver_profile
status
sent_at
accepted_at

Status

Pending
Accepted
Rejected

ForeignKeys

sender_profile->profiles.id
receiver_profile->profiles.id

##################################################
############### LAWYER PROFILES ##################
##################################################

LawyerProfilesUse

profiles
lawyer_details

Only=true

##################################################
############### FIRM PROFILES ####################
##################################################

FirmProfilesUse

profiles
law_firm_details

Only=true

##################################################
################ JOB CATEGORIES ##################
##################################################

##JOB_CATEGORIES

Columns

id
category_name
created_at

##################################################
################ POST IMAGES #####################
##################################################

PostImageStoredInsidePostsTable=true

##################################################
############### CHAT ATTACHMENTS #################
##################################################

ChatAttachmentStoredInsideChatMessages=true

##################################################
################ LEGALDESK FILES #################
##################################################

##CHAT_UPLOADS

Columns

id
chat_session_id
user_id
file_name
file_url
uploaded_at

ForeignKeys

chat_session_id->chat_sessions.id
user_id->auth.users.id

##################################################
############## CERTIFICATE VERIFY ################
##################################################

CertificateVerificationUses

certificate_id

Only=true

VerificationRoute

verify-certificate

##################################################
############### BOOK PURCHASES ###################
##################################################

BookPurchaseSystem=false

BookSellingFuture=false

CurrentLibraryPurpose=EducationalResourceOnly

##################################################
################ LEGAL EYES ######################
##################################################

LegalEyesUsesExistingSupabase=true

LegalEyesDatabaseNotDocumented=true

LegalEyesIntegrationFields

user_id
bookmarks
profile
notifications

##################################################
############### SUPERADMIN ACCESS ################
##################################################

SuperAdminCanRead

AllTables=true

SuperAdminCanWrite

profiles
law_student_details
lawyer_details
law_firm_details
instructor_applications
course_categories
courses
lessons
lesson_notes
lesson_resources
quizzes
quiz_questions
library_categories
library_books
posts
jobs
notifications

##################################################
############## DELETE ACCOUNT ####################
##################################################

DeleteAccountRemoves

profile
student_details
lawyer_details
firm_details
bookmarks
notifications
chat_sessions
chat_messages
course_enrollments
course_progress
course_ratings
job_applications

CertificatesRemain=true

##################################################
############ DATABASE RELATION SUMMARY ###########
##################################################

users

↓

profiles

↓

role_specific_tables

↓

courses

↓

lessons

↓

lesson_notes

↓

lesson_resources

↓

quizzes

↓

quiz_questions

↓

quiz_attempts

↓

certificates

##################################################
################ DATABASE RULES ##################
##################################################

NoDuplicateProfile=true
OneProfilePerUser=true
OneRolePerProfile=true
OneEnrollmentPerCoursePerUser=true
UnlimitedQuizAttempts=true
OneCourseRatingPerUser=true
BookmarksIndependent=true
MessagesRequireConnection=true
ApplicationsRequireJob=true
LessonsRequireCourse=true
QuizzesRequireLesson=true
QuestionsRequireQuiz=true
CertificatesRequireCompletedCourse=true

##################################################
################ STORAGE MAPPING #################
##################################################

avatars->profiles.profile_picture

covers->profiles.cover_picture

verificationdocuments->role_tables.documents

coursevideos->lessons.uploaded_video

coursenotes->lesson_notes.pdf_file

courseresources->lesson_resources.resource_file

certificates->certificates.certificate_file

books->library_books.book_file

bookcovers->library_books.cover_image

resumes->job_applications.resume

chatuploads->chat_uploads.file_url

##################################################
############### FINAL DATABASE RULE ##############
##################################################

EveryFeatureMustUseExistingTables=true
NoUnusedTablesAllowed=true
NoDuplicateTablesAllowed=true
EveryTableMustSupportApprovedFeature=true
EveryApprovedFeatureMustHaveSupportingTable=true
DatabaseFrozenAfterApproval=true
