#13_AI_SYSTEM_AND_RAG

##MODULE_OVERVIEW

ModuleOwner=LegalDesk

AIEnabled=true

PlatformAware=true

ConversationMemory=true

UsesRAG=true

##################################################
################ AI_PROVIDER #####################
##################################################

PrimaryModel=Gemini

FallbackModel=Configurable

APIKeyStoredIn=EnvironmentVariables

##################################################
################ KNOWLEDGE BASE ##################
##################################################

KnowledgeSource

BareActs

Constitution

UploadedCourseNotes

LibraryBooks

LegalEyesNews

UploadedDocuments

##################################################
################ RAG SOURCES #####################
##################################################

LegalEyes

RetrieveRelevantNews

LegalLearn

RetrieveCourseContent

Library

RetrieveBooks

UploadedDocuments

RetrieveUserDocuments

##################################################
################ AI CAPABILITIES #################
##################################################

AnswerLegalQuestions

SummarizeDocuments

ExplainActs

ExplainArticles

ExplainSections

SuggestRelevantActs

SuggestRelevantArticles

SuggestRelevantDocuments

SuggestRelevantProcedures

GuideLegalResearch

GenerateStudyNotes

GenerateQuizExplanation

##################################################
############### PLATFORM AWARENESS ###############
##################################################

IfQuestionReferencesLegalEyes

↓

SearchIndexedLegalEyesNews

↓

RetrieveRelevantArticles

↓

GenerateAnswerUsingRetrievedNews

IfQuestionReferencesCourse

↓

SearchCourseLessons

↓

RetrieveNotes

↓

GenerateAnswer

IfQuestionReferencesLibrary

↓

RetrieveBooks

↓

GenerateAnswer

##################################################
############### LEGAL AWARENESS ##################
##################################################

Example

User

SomeoneStoleMyWallet

AIShouldReturn

RelevantBNSOrIPCSections

RelevantConstitutionArticlesIfApplicable

RelevantProcedure

FIRGuidance

DocumentsRequired

EvidenceSuggestions

RelatedLegalEyesNewsIfAvailable

RelevantCourseIfAvailable

RelevantLibraryBookIfAvailable

Disclaimer

##################################################
############## DOCUMENT UPLOAD ###################
##################################################

UserCanUpload=true

Purpose

ContextForCurrentConversation

SupportedFormats

pdf

doc

docx

jpg

jpeg

png

##################################################
############ DOCUMENT PROCESSING #################
##################################################

Upload

↓

ExtractText

↓

ChunkContent

↓

CreateEmbeddings

↓

StoreVectors

↓

RetrieveDuringConversation

##################################################
################ VECTOR DATABASE #################
##################################################

Provider=SupabaseVector

EmbeddingRequired=true

SemanticSearch=true

##################################################
################ AI MEMORY #######################
##################################################

ConversationMemory=true

MemoryScope

CurrentChatOnly

CrossChatMemory=false

##################################################
################ RESPONSE STYLE ##################
##################################################

Professional=true

SimpleLanguage=true

CitationsWhenAvailable=true

HallucinationReduction=true

##################################################
################ COPY FEATURE ####################
##################################################

Visible=true

CopiesEntireResponse=true

##################################################
############### REGENERATE #######################
##################################################

Visible=true

GeneratesAlternativeResponse=true

##################################################
################ CHAT HISTORY ####################
##################################################

Stored=true

RenameAllowed=true

DeleteAllowed=true

##################################################
################ PROMPT EXAMPLES #################
##################################################

ExplainArticle21

ExplainFundamentalRights

SummarizeUploadedJudgment

ExplainBareActSection

TellRelevantLegalEyesNews

RecommendCourseForConsumerLaw

RecommendBookForCriminalLaw

SomeoneStoleMyWallet

##################################################
################ AI LIMITATIONS ##################
##################################################

EducationalPurposeOnly=true

DoesNotReplaceLawyer=true

NoLegalRepresentation=true

AlwaysDisplayDisclaimer=true

##################################################
################ FUTURE API ######################
##################################################

ModelConfigurable=true

EmbeddingModelConfigurable=true

##################################################
################ FINAL RULES #####################
##################################################

PlatformAwareResponses=true

RAGMandatory=true

LegalEyesIntegrated=true

LegalLearnIntegrated=true

LibraryIntegrated=true

UploadedDocumentsIntegrated=true

AISpecificationFrozen=true
