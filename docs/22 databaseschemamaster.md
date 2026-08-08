#22_DATABASE_SCHEMA_MASTER

##PURPOSE

SingleSourceOfTruth=true

DefinesEveryTable=true

DefinesEveryRelationship=true

DefinesEveryForeignKey=true

DefinesIndexes=true

DefinesCascadeRules=true

##################################################
################ AUTH ############################
##################################################

SupabaseAuthUsers

PK

id

##################################################
################ PROFILES ########################
##################################################

Table

profiles

PK

id

FK

auth.users.id

Fields

fullname

username

email

role

bio

avatar_url

cover_url

dob

gender

created_at

updated_at

##################################################
############ LAW STUDENT #########################
##################################################

Table

law_student_details

PK

id

FK

profile_id

Fields

university

college

course

semester

graduation_year

verification_status

verification_document

##################################################
################ LAWYER ##########################
##################################################

Table

lawyer_details

PK

id

FK

profile_id

Fields

bar_council_number

bar_council_state

practice_state

experience_years

specialization

verification_status

certificate_url

##################################################
################ LAW FIRM ########################
##################################################

Table

lawfirm_details

PK

id

FK

profile_id

Fields

organization_name

gstin

cin

llpin

pan

website

practice_areas

authorized_person

verification_status

registration_document

##################################################
############ INSTRUCTOR ##########################
##################################################

Table

instructor_profiles

PK

id

FK

profile_id

Fields

approval_status

experience

resume_url

expertise

approved_at

##################################################
################ COURSES #########################
##################################################

Table

courses

PK

id

FK

instructor_id

Fields

title

description

category

thumbnail

difficulty

duration

status

rating

students

created_at

##################################################
################ LESSONS #########################
##################################################

Table

lessons

PK

id

FK

course_id

Fields

title

description

video_type

video_url

notes_url

resources_url

lesson_order

##################################################
################ QUIZZES #########################
##################################################

Table

quizzes

PK

id

FK

lesson_id

Fields

title

passing_percentage

##################################################
############ QUIZ QUESTIONS #####################
##################################################

Table

quiz_questions

PK

id

FK

quiz_id

Fields

question

option_a

option_b

option_c

option_d

correct_option

##################################################
############ QUIZ ATTEMPTS #######################
##################################################

Table

quiz_attempts

PK

id

FK

quiz_id

FK

user_id

Fields

score

passed

submitted_at

##################################################
############ ENROLLMENTS #########################
##################################################

Table

course_enrollments

PK

id

FK

course_id

FK

user_id

Fields

progress

completed

##################################################
############ CERTIFICATES ########################
##################################################

Table

certificates

PK

id

FK

course_id

FK

user_id

Fields

certificate_id

verification_url

issued_at

##################################################
################ LIBRARY #########################
##################################################

Table

book_categories

PK

id

Fields

name

image

Table

books

PK

id

FK

category_id

Fields

title

author

cover

pdf

description

##################################################
################ POSTS ###########################
##################################################

Table

posts

PK

id

FK

user_id

Fields

content

image

created_at

##################################################
################ COMMENTS ########################
##################################################

Table

comments

PK

id

FK

post_id

FK

user_id

Fields

comment

##################################################
################ LIKES ###########################
##################################################

Table

likes

PK

id

FK

post_id

FK

user_id

##################################################
############ CONNECTIONS #########################
##################################################

Table

connections

PK

id

FK

sender_id

FK

receiver_id

Fields

status

##################################################
################ MESSAGES ########################
##################################################

Table

messages

PK

id

FK

connection_id

FK

sender_id

Fields

message

attachment

created_at

##################################################
################ JOBS ############################
##################################################

Table

jobs

PK

id

FK

lawfirm_id

Fields

title

description

salary

location

deadline

##################################################
############ APPLICATIONS ########################
##################################################

Table

job_applications

PK

id

FK

job_id

FK

user_id

Fields

resume

status

##################################################
################ BOOKMARKS #######################
##################################################

Table

bookmarks

PK

id

FK

user_id

Fields

module

reference_id

##################################################
############ NOTIFICATIONS #######################
##################################################

Table

notifications

PK

id

FK

user_id

Fields

module

title

description

read

##################################################
################ CHATS ###########################
##################################################

Table

chat_sessions

PK

id

FK

user_id

Fields

title

updated_at

##################################################
############ CHAT MESSAGES #######################
##################################################

Table

chat_messages

PK

id

FK

chat_id

Fields

role

message

attachment

##################################################
############ LEGAL EYES ##########################
##################################################

ExistingProject=true

SeparateDatabaseTemporarily=true

FutureMergeSupported=true

##################################################
############ FOREIGN KEY RULES ###################
##################################################

OneProfileOneRole

OneCourseManyLessons

OneLessonOneQuiz

OneQuizManyQuestions

OneCourseManyEnrollments

OneCourseManyCertificates

OneBookOneCategory

OnePostManyComments

OneConnectionManyMessages

OneJobManyApplications

##################################################
############ DELETE CASCADE ######################
##################################################

DeleteCourse

↓

DeleteLessons

↓

DeleteQuiz

↓

DeleteQuestions

DeleteChat

↓

DeleteMessages

DeletePost

↓

DeleteComments

↓

DeleteLikes

##################################################
################ INDEXES #########################
##################################################

Email

Username

BarCouncilNumber

GSTIN

CourseCategory

BookCategory

JobLocation

NotificationUser

##################################################
################ FINAL RULES #####################

NormalizedDatabase=true

NoDuplicateProfessionalIDs=true

ForeignKeysMandatory=true

DatabaseSchemaFrozen=true
