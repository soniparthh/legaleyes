#09_LEGALDESK_MODULE

##MODULE_OVERVIEW

ModuleName=LegalDesk
Purpose=AIPoweredLegalAssistant
Access=AuthenticatedUsersOnly
SharedProfile=true
SharedNotifications=true
SharedSettings=true

##################################################
################ DASHBOARD #######################
##################################################

Sections

NewChat

RecentChats

PinnedChats

SuggestedPrompts

RecentUploads

##################################################
################ NEW CHAT ########################
##################################################

ClickNewChat

↓

CreateChatSession

↓

OpenEmptyConversation

##################################################
################ CHAT INTERFACE ##################
##################################################

ChatTitle

ConversationArea

PromptInput

SendButton

UploadButton

CopyButton

RegenerateButton

RenameChat

DeleteChat

##################################################
################ CHAT FEATURES ###################
##################################################

UnlimitedChats=true

UnlimitedMessages=true

RenameChat=true

DeleteChat=true

CopyResponse=true

RegenerateResponse=true

ChatHistory=true

PinnedChats=false

##################################################
################ FILE UPLOAD #####################
##################################################

Purpose

ProvideContextToAI

AllowedFormats

pdf

doc

docx

jpg

jpeg

png

##################################################
################ AI CAPABILITIES #################
##################################################

LegalQuestionAnswering

ConstitutionArticles

RelevantActs

RelevantSections

RelevantRules

RelevantProcedures

RelevantDocuments

RelevantForms

RelevantFIRInformation

RelevantCourtProcess

LegalResearchGuidance

DocumentExplanation

CaseExplanation

##################################################
################ LEGAL AWARENESS #################
##################################################

Example

UserPrompt

SomeoneStoleMyWallet

AIShouldProvide

RelevantIPCOrBNSSections

RelevantConstitutionArticlesIfApplicable

FIRProcedure

PoliceComplaintProcess

DocumentsRequired

EvidenceSuggestions

RelevantGovernmentProcedure

NearestLegalNextSteps

ImportantDisclaimer

##################################################
################ DOCUMENT HELP ###################
##################################################

AICan

ExplainUploadedDocument

SummarizeUploadedDocument

AnswerQuestionsFromUploadedDocument

##################################################
################ RESPONSE ACTIONS ################
##################################################

Copy

Regenerate

ContinueConversation

##################################################
################ CHAT HISTORY ####################
##################################################

Displays

ChatTitle

LastMessage

LastUpdated

OpenChat

RenameChat

DeleteChat

##################################################
################ DELETE CHAT #####################
##################################################

Workflow

DeleteButton

↓

ConfirmationPopup

↓

DeleteChat

↓

DeleteMessages

↓

DeleteUploads

##################################################
################ RENAME CHAT #####################
##################################################

Editable=true

UserDefinedTitle=true

##################################################
################ SAMPLE PROMPTS ##################
##################################################

ExplainArticle21

DifferenceBetweenCivilAndCriminalCase

ConsumerCourtProcedure

PropertyDisputeProcess

CyberCrimeComplaint

DomesticViolenceProcedure

SomeoneStoleMyWallet

ChequeBounceProcedure

##################################################
################ AI LIMITATIONS ##################
##################################################

DoesNotProvideLegalRepresentation=true

DoesNotReplaceLawyer=true

EducationalPurpose=true

ShowsLegalDisclaimer=true

##################################################
################ NOTIFICATIONS ###################
##################################################

SystemNotificationsOnly=true

##################################################
################ SAMPLE DATA #####################
##################################################

Chat

PropertyDisputeHelp

Prompt

SomeoneStoleMyWallet

Upload

FIR_Draft.pdf

##################################################
################ MODULE RULES ####################
##################################################

EveryConversationBelongsToOneChat=true

EveryUploadBelongsToOneChat=true

CopyAlwaysAvailable=true

RegenerateAlwaysAvailable=true

DeleteChatDeletesUploads=true

ChatHistoryAlwaysVisible=true

LegalDeskSpecificationFrozen=true
