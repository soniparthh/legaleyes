#08_LEGALCONNECT_MODULE

##MODULE_OVERVIEW

ModuleName=LegalConnect
Purpose=ProfessionalLegalNetworking
Access=AuthenticatedUsersOnly
SharedProfile=true
SharedNotifications=true
SharedSettings=true

##################################################
################ DASHBOARD #######################
##################################################

Sections

Feed

SuggestedConnections

RecentMessages

Jobs

Applications

Bookmarks

RecentNotifications

##################################################
##################### FEED #######################
##################################################

Displays

ProfilePicture

Name

RoleBadge

PostTime

PostContent

PostImage(Optional)

LikeButton

CommentButton

ShareButton

##################################################
################ CREATE POST #####################
##################################################

Fields

TextContent

Image(Optional)

PostButton

##################################################
################ POST ACTIONS ####################
##################################################

Like

Comment

Share

DeleteOwnPost

##################################################
################ CONNECTIONS #####################
##################################################

Displays

ProfilePicture

FullName

Role

CurrentStatus

ConnectButton

MessageButton

##################################################
############ CONNECTION REQUEST ##################
##################################################

Workflow

SendRequest

↓

Pending

↓

Accepted

OR

Rejected

##################################################
################ CONNECTION LIST #################
##################################################

Displays

AcceptedConnectionsOnly

ProfilePicture

Name

Role

MessageButton

##################################################
################## MESSAGING #####################
##################################################

OneToOneChat=true

ChatContains

Messages

DocumentUpload

ImageUpload

Timestamp

##################################################
################ CHAT FEATURES ###################
##################################################

SendMessage

UploadDocument

UploadImage

DeleteOwnMessage=false

EditMessage=false

##################################################
################ LAWYER PROFILE ##################
##################################################

Displays

ProfilePicture

CoverPicture

FullName

Role

Bio

Experience

Specialization

Skills

CasesHandled

CurrentWorkStatus

ConnectButton

##################################################
############### LAW FIRM PROFILE #################
##################################################

Displays

OrganizationLogo

CoverPicture

OrganizationName

Website

Address

PracticeAreas

ContactDetails

OpenPositions

ConnectButton

##################################################
##################### JOBS #######################
##################################################

Displays

JobTitle

Organization

Location

Salary

ExperienceRequired

EmploymentType

Deadline

ApplyButton

BookmarkButton

##################################################
################ CREATE JOB ######################
##################################################

VisibleTo

LawFirmsOnly

Fields

JobTitle

Description

Location

Salary

ExperienceRequired

EmploymentType

Deadline

PublishButton

##################################################
############### JOB APPLICATION ##################
##################################################

ApplicantFields

ResumeUpload

ApplyButton

Workflow

Apply

↓

ApplicationSubmitted

↓

EmployerReceivesNotification

##################################################
############ EMPLOYER APPLICATION VIEW ###########
##################################################

VisibleTo

LawFirmOnly

Displays

ApplicantProfile

Resume

AppliedDate

##################################################
################ BOOKMARKS #######################
##################################################

JobBookmarks

##################################################
################ NOTIFICATIONS ###################
##################################################

ConnectionRequestReceived

ConnectionAccepted

NewMessage

JobPosted

JobApplicationSubmitted

##################################################
################ SAMPLE DATA #####################
##################################################

Lawyer

AdvRohanMehta

LawFirm

LexAssociates

Job

JuniorAssociate

Post

ConstitutionWorkshopThisWeekend

##################################################
################ MODULE RULES ####################
##################################################

ConnectionsRequireAcceptance=true
MessagesRequireAcceptedConnection=true
LawFirmOnlyCanPostJobs=true
ResumeRequiredForApplication=true
OnlyOwnPostsCanBeDeleted=true
ProfessionalProfilesSharedFromMainProfile=true
LegalConnectSpecificationFrozen=true
