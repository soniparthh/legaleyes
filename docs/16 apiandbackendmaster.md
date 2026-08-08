#16_API_AND_BACKEND_MASTER

##BACKEND_OVERVIEW

Backend=NodeJS
Framework=ExpressJS
Database=SupabasePostgreSQL
Authentication=SupabaseAuth
Storage=SupabaseStorage
AIProvider=Gemini
Architecture=RESTAPI
ResponseFormat=JSON

##################################################
################ API STRUCTURE ###################
##################################################

BaseURL

/api

Version

v1

##################################################
################ AUTH ROUTES #####################
##################################################

POST

/auth/register

POST

/auth/login

POST

/auth/logout

POST

/auth/forgot-password

POST

/auth/reset-password

GET

/auth/session

##################################################
################ PROFILE ROUTES ##################
##################################################

GET

/profile

PUT

/profile/update

POST

/profile/upload-avatar

POST

/profile/upload-cover

DELETE

/profile/delete-account

##################################################
############ ROLE DETAILS ROUTES #################
##################################################

POST

/student/details

POST

/lawyer/details

POST

/lawfirm/details

##################################################
########## INSTRUCTOR APPLICATION ################
##################################################

POST

/instructor/apply

GET

/instructor/application-status

##################################################
################ COURSE ROUTES ###################
##################################################

GET

/courses

GET

/course/:id

POST

/course/create

PUT

/course/update

DELETE

/course/delete

##################################################
################ LESSON ROUTES ###################
##################################################

POST

/lesson/create

PUT

/lesson/update

DELETE

/lesson/delete

GET

/lesson/:id

##################################################
################ QUIZ ROUTES #####################
##################################################

GET

/quiz/:id

POST

/quiz/submit

POST

/quiz/create

PUT

/quiz/update

DELETE

/quiz/delete

##################################################
############ CERTIFICATE ROUTES ##################
##################################################

GET

/certificate/:id

GET

/certificate/download/:id

GET

/certificate/verify/:certificateid

##################################################
############ LIBRARY ROUTES ######################
##################################################

GET

/library/categories

GET

/library/books

GET

/library/book/:id

POST

/library/book/create

PUT

/library/book/update

DELETE

/library/book/delete

##################################################
################ FEED ROUTES #####################
##################################################

GET

/posts

POST

/post/create

PUT

/post/update

DELETE

/post/delete

##################################################
############ CONNECTION ROUTES ###################
##################################################

GET

/connections

POST

/connection/send

POST

/connection/accept

POST

/connection/reject

##################################################
############ MESSAGE ROUTES ######################
##################################################

GET

/messages/:connectionid

POST

/message/send

POST

/message/upload

##################################################
################ JOB ROUTES ######################
##################################################

GET

/jobs

GET

/job/:id

POST

/job/create

PUT

/job/update

DELETE

/job/delete

POST

/job/apply

GET

/job/applications

##################################################
############ BOOKMARK ROUTES #####################
##################################################

POST

/bookmark/add

DELETE

/bookmark/remove

GET

/bookmarks

##################################################
########### NOTIFICATION ROUTES ##################
##################################################

GET

/notifications

POST

/notification/read

##################################################
############ LEGALDESK ROUTES ####################
##################################################

POST

/chat/create

GET

/chat/history

POST

/chat/send

POST

/chat/regenerate

PUT

/chat/rename

DELETE

/chat/delete

POST

/chat/upload

##################################################
################ AI ROUTES #######################
##################################################

POST

/ai/legal-query

POST

/ai/document-summary

POST

/ai/document-explain

POST

/ai/course-recommendation

POST

/ai/book-recommendation

POST

/ai/legaleyes-search

##################################################
############ LEGALEYES ROUTES ####################
##################################################

GET

/legaleyes/open

GET

/legaleyes/bookmarks

POST

/legaleyes/bookmark

##################################################
############ SUPERADMIN ROUTES ###################
##################################################

GET

/admin/dashboard

GET

/admin/users

GET

/admin/verifications

POST

/admin/approve-verification

POST

/admin/reject-verification

GET

/admin/instructor-applications

POST

/admin/approve-instructor

POST

/admin/reject-instructor

GET

/admin/library

GET

/admin/jobs

GET

/admin/posts

##################################################
############ API RESPONSE FORMAT #################
##################################################

Success

status

message

data

Failure

status

message

error

##################################################
############ HTTP STATUS CODES ###################
##################################################

200

Success

201

Created

400

BadRequest

401

Unauthorized

403

Forbidden

404

NotFound

409

Conflict

500

ServerError

##################################################
############ AUTH MIDDLEWARE #####################
##################################################

VerifySupabaseJWT

VerifyLoggedInUser

VerifyCompletedProfile

##################################################
############ ROLE MIDDLEWARE #####################
##################################################

RequireGeneralPublic

RequireLawStudent

RequireLawyer

RequireLawFirm

RequireInstructor

RequireSuperAdmin

##################################################
############ FILE UPLOAD RULES ###################
##################################################

UploadsGoToSupabaseStorage=true

FileValidationBeforeUpload=true

SignedURLWhenNeeded=true

##################################################
################ ERROR RULES #####################
##################################################

NeverExposeStackTrace=true

ReturnReadableErrors=true

LogServerErrors=true

##################################################
################ FINAL RULES #####################

RESTArchitectureOnly=true

JSONOnly=true

AuthenticationRequired=true

RoleAuthorizationRequired=true

BackendSpecificationFrozen=true
