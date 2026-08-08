#19_DEPLOYMENT_MASTER

##PROJECT_OVERVIEW

Frontend=HTML
Frontend=CSS
Frontend=JavaScript

Backend=NodeJS
Backend=ExpressJS

Database=Supabase

Storage=SupabaseStorage

Authentication=SupabaseAuth

AI=Gemini

Hosting=VercelFrontend

Hosting=RenderBackend

##################################################
################ ENVIRONMENT #####################
##################################################

NODE_ENV

PORT

SUPABASE_URL

SUPABASE_ANON_KEY

SUPABASE_SERVICE_ROLE_KEY

GEMINI_API_KEY

##################################################
################ FRONTEND ########################
##################################################

DeployPlatform

Vercel

BuildCommand

Default

OutputDirectory

Default

##################################################
################ BACKEND #########################
##################################################

DeployPlatform

Render

NodeVersion

LatestLTS

StartCommand

npm start

##################################################
################ DATABASE ########################
##################################################

Provider

Supabase

Connection

SSLOnly

##################################################
################ STORAGE #########################
##################################################

Provider

SupabaseStorage

Buckets

avatars

covers

verificationdocuments

coursevideos

coursenotes

courseresources

books

bookcovers

certificates

resumes

chatuploads

##################################################
################ AUTH ############################
##################################################

Provider

SupabaseAuth

SessionPersistence

Enabled

JWTValidation

Enabled

##################################################
################ SECURITY ########################
##################################################

HTTPSRequired=true

CORSRestricted=true

EnvironmentVariablesHidden=true

APIKeysNeverExposed=true

ServiceRoleKeyBackendOnly=true

##################################################
################ API #############################
##################################################

RESTOnly=true

JSONOnly=true

AuthenticationMiddleware=true

RoleMiddleware=true

##################################################
################ AI ##############################
##################################################

Provider

Gemini

APIKeyStoredServerSide=true

RateLimiting=true

##################################################
################ LEGALDESK #######################
##################################################

UsesGemini=true

UsesRAG=true

UsesSupabaseVectors=true

##################################################
################ LEGAL EYES ######################
##################################################

ExistingProject=true

IntegratedIntoDashboard=true

ReuseExistingFrontend=true

ReuseExistingBackend=true

ReuseExistingRSS=true

MergeSupabaseLater=true

##################################################
################ EDGE FUNCTIONS ##################
##################################################

refresh-feeds

FutureFunctionsAllowed=true

##################################################
################ BACKUPS #########################
##################################################

SupabaseAutomaticBackups=true

StorageBackups=true

##################################################
################ LOGGING #########################
##################################################

ServerLogs=true

ErrorLogs=true

AuthenticationLogs=true

##################################################
################ MONITORING ######################
##################################################

ServerHealth=true

DatabaseHealth=true

StorageHealth=true

##################################################
################ PERFORMANCE #####################
##################################################

LazyLoading=true

ImageOptimization=true

CachingEnabled=true

CompressedResponses=true

##################################################
################ VERSION CONTROL #################
##################################################

Repository

GitHub

MainBranch

main

##################################################
################ DEPLOYMENT FLOW #################
##################################################

PushToGitHub

↓

FrontendDeploy

↓

BackendDeploy

↓

EnvironmentVariablesLoaded

↓

SupabaseConnected

↓

GeminiConnected

↓

ApplicationLive

##################################################
################ FINAL RULES #####################

SingleSupabaseProject=true

SingleBackend=true

SingleFrontend=true

ProductionEnvironmentOnlyUsesEnvVariables=true

LegalEyesIntegratedWithoutRebuild=true

DeploymentSpecificationFrozen=true
