#18_FOLDER_STRUCTURE_MASTER

##PROJECT_STRUCTURE

```
project-root/

backend/
frontend/
supabase/
public/
docs/
```

##################################################
################ FRONTEND ########################
##################################################

frontend/

index.html

login.html

dashboard.html

profile.html

settings.html

notifications.html

##################################################
################ FRONTEND SRC ####################
##################################################

frontend/src/

assets/

components/

layouts/

pages/

services/

hooks/

utils/

config/

styles/

##################################################
################ COMPONENTS ######################
##################################################

Navbar

Sidebar

Footer

CourseCard

BookCard

JobCard

PostCard

ProfileCard

NotificationCard

MessageCard

CertificateCard

QuizCard

LessonCard

##################################################
################ PAGES ###########################
##################################################

Dashboard

LegalEyes

LegalLearn

LegalConnect

LegalDesk

Profile

Settings

Notifications

##################################################
################ LEGALLEARN ######################
##################################################

pages/legallearn/

Dashboard

Categories

Courses

CourseDetails

LessonPlayer

Quiz

Certificate

Library

InstructorStudio

##################################################
################ LEGALCONNECT ####################
##################################################

pages/legalconnect/

Feed

Connections

Messages

Jobs

Applications

LawyerProfile

LawFirmProfile

##################################################
################ LEGALDESK #######################
##################################################

pages/legaldesk/

Dashboard

Chat

History

##################################################
################ LEGALEYES ########################
##################################################

pages/legaleyes/

Landing

Feeds

Bookmarks

UsesExistingProject=true

NoRebuild=true

##################################################
################ SERVICES ########################
##################################################

auth.service.js

profile.service.js

course.service.js

lesson.service.js

quiz.service.js

certificate.service.js

library.service.js

post.service.js

connection.service.js

message.service.js

job.service.js

notification.service.js

chat.service.js

ai.service.js

##################################################
################ CONFIG ##########################
##################################################

supabase.js

routes.js

constants.js

##################################################
################ STYLES ##########################
##################################################

globals.css

variables.css

typography.css

animations.css

##################################################
################ BACKEND #########################
##################################################

backend/

server.js

package.json

.env

##################################################
################ BACKEND SRC #####################
##################################################

backend/src/

controllers/

routes/

middlewares/

services/

models/

utils/

config/

##################################################
################ CONTROLLERS #####################
##################################################

auth.controller

profile.controller

course.controller

lesson.controller

quiz.controller

certificate.controller

library.controller

post.controller

connection.controller

message.controller

job.controller

notification.controller

chat.controller

ai.controller

admin.controller

##################################################
################ ROUTES ##########################
##################################################

auth.routes

profile.routes

course.routes

lesson.routes

quiz.routes

certificate.routes

library.routes

post.routes

connection.routes

message.routes

job.routes

notification.routes

chat.routes

ai.routes

admin.routes

##################################################
############### MIDDLEWARES ######################
##################################################

auth.middleware

role.middleware

upload.middleware

error.middleware

validation.middleware

##################################################
################ SERVICES ########################
##################################################

gemini.service

supabase.service

storage.service

notification.service

certificate.service

rag.service

##################################################
################ SUPABASE ########################
##################################################

supabase/

migrations/

functions/

seed/

##################################################
############ EDGE FUNCTIONS ######################
##################################################

refresh-feeds

future-ai-processing

##################################################
################ PUBLIC ##########################
##################################################

public/

images/

icons/

logos/

thumbnails/

bookcovers/

##################################################
################ DOCUMENTATION ###################
##################################################

docs/

01_DATABASE_MASTER.md

02_STORAGE_MASTER.md

03_AUTHENTICATION_AND_PROFILE_SYSTEM.md

...

20_COMPLETE_FLOW_MASTER.md

##################################################
############ LEGALEYES INTEGRATION ###############
##################################################

ExistingLegalEyesProject=true

ReuseCurrentFrontend=true

ReuseCurrentBackend=true

ReuseCurrentRSSSystem=true

ReuseCurrentEdgeFunctions=true

IntegrateIntoDashboardOnly=true

SharedSupabaseLater=true

##################################################
################ ENV VARIABLES ###################
##################################################

SUPABASE_URL

SUPABASE_ANON_KEY

SUPABASE_SERVICE_KEY

GEMINI_API_KEY

##################################################
################ FINAL RULES #####################

ModularArchitecture=true

SharedAuthentication=true

SharedSupabase=true

LegalEyesIntegratedWithoutRebuild=true

FolderStructureFrozen=true
