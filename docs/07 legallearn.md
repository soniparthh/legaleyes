#07_LEGALLEARN_MODULE

##MODULE_OVERVIEW

ModuleName=LegalLearn
Purpose=LegalEducationPlatform
Access=AuthenticatedUsersOnly
SharedProfile=true
SharedNotifications=true
SharedSettings=true

##################################################
################ DASHBOARD #######################
##################################################

Sections

ContinueLearning

RecommendedCourses

CourseCategories

Library

Certificates

Bookmarks

LatestAnnouncements

##################################################
############### COURSE CATEGORIES ################
##################################################

DisplayedAs=Cards

EachCategoryContains

CategoryImage

CategoryName

Description

CourseCount

OpenButton

##################################################
################ COURSE CARD #####################
##################################################

Thumbnail

CourseTitle

InstructorName

Difficulty

Duration

StudentCount

Rating

EnrollButton

ContinueButton

##################################################
################ COURSE PAGE #####################
##################################################

Thumbnail

CourseTitle

InstructorProfile

CourseDescription

Difficulty

Language

Duration

TotalLessons

Rating

StudentsEnrolled

EnrollButton

##################################################
############ COURSE ENROLLMENT ###################
##################################################

ClickEnroll

↓

EnrollmentCreated

↓

CourseAppearsInContinueLearning

↓

ProgressTrackingStarts

##################################################
############ CONTINUE LEARNING ###################
##################################################

ShowsOnlyEnrolledCourses=true

Displays

Thumbnail

CourseName

ProgressPercentage

ContinueButton

##################################################
################ LESSON PLAYER ###################
##################################################

Displays

LessonTitle

VideoPlayer

NotesButton

ResourcesButton

PreviousLesson

NextLesson

MarkCompleted

##################################################
################ VIDEO SOURCE ####################
##################################################

InstructorChooses

VideoUpload

OR

VideoURL

IfVideoURL

AutomaticallyEmbedded=true

SupportedPlatforms

YouTube

Vimeo

##################################################
################ LESSON NOTES ####################
##################################################

DownloadPDF

ViewInsidePlatform

##################################################
############### LESSON RESOURCES #################
##################################################

DownloadFiles

OpenFiles

##################################################
################ LESSON FLOW #####################
##################################################

OpenLesson

↓

WatchVideo

↓

ReadNotes

↓

DownloadResources(Optional)

↓

MarkLessonCompleted

↓

NextLessonUnlocked

##################################################
################ QUIZ PAGE #######################
##################################################

QuizTitle

Instructions

Questions

Options

SubmitButton

##################################################
################ QUIZ RULES ######################
##################################################

UnlimitedAttempts=true

PassingPercentage=InstructorDefined

ScoreDisplayed=true

##################################################
################ QUIZ FLOW #######################
##################################################

StartQuiz

↓

AnswerQuestions

↓

SubmitQuiz

↓

CalculateScore

↓

Passed

↓

CertificateEligible

Failed

↓

RetakeAllowed

##################################################
############ COURSE COMPLETION ###################
##################################################

Requirements

AllLessonsCompleted

QuizPassed

##################################################
################ CERTIFICATE #####################
##################################################

AutomaticallyGenerated=true

DownloadPDF=true

SavedInProfile=true

VerifyCertificateButton=true

##################################################
############ CERTIFICATE CONTENT #################
##################################################

StudentName

CourseName

InstructorName

CompletionDate

CertificateID

PlatformLogo

ModuleLogo

VerificationLink

##################################################
################ LIBRARY #########################
##################################################

Displays

BookCover

BookTitle

Author

Description

ReadButton

DownloadButton

Search

Categories

##################################################
################ BOOK PAGE #######################
##################################################

CoverImage

Title

Author

Description

OpenBook

DownloadBook

BookmarkBook

##################################################
################ BOOKMARKS #######################
##################################################

UserSpecific=true

LibraryBooks

LegalEyesArticles

##################################################
############ INSTRUCTOR APPLICATION ##############
##################################################

VisibleTo

Lawyers

LawFirms

ApplicationButton

Status

Pending

Approved

Rejected

##################################################
############### INSTRUCTOR STUDIO ################
##################################################

AccessibleOnlyAfterApproval=true

Contains

Dashboard

Courses

Students

Analytics

##################################################
############ CREATE COURSE #######################
##################################################

Fields

Thumbnail

Title

Description

Difficulty

Language

Duration

Category

Price

##################################################
############ COURSE STATUS #######################
##################################################

Draft

Published

Archived

##################################################
############ CREATE LESSON #######################
##################################################

Fields

LessonTitle

LessonDescription

VideoUpload

VideoURL

NotesUpload

ResourcesUpload

##################################################
################ CREATE QUIZ #####################
##################################################

QuizTitle

PassingPercentage

Questions

Options

CorrectAnswer

##################################################
############ STUDENT MANAGEMENT ##################
##################################################

InstructorCanView

StudentsEnrolled

CourseProgress

QuizScores

##################################################
################ NOTIFICATIONS ###################
##################################################

EnrollmentSuccess

LessonCompleted

QuizPassed

CertificateGenerated

InstructorApproval

##################################################
################ SAMPLE DATA #####################
##################################################

Category

ConstitutionalLaw

Course

ConstitutionalLawFundamentals

Lesson

FundamentalRights

Quiz

FundamentalRightsQuiz

Book

ConstitutionOfIndiaBareAct

Instructor

AdvRohanMehta

Student

AnanyaGupta

##################################################
################ MODULE RULES ####################
##################################################

OneEnrollmentPerCourse=true
UnlimitedLessonAccessAfterEnrollment=true
UnlimitedQuizAttempts=true
CertificateGeneratedOnlyAfterPassing=true
LibraryManagedOnlyBySuperAdmin=true
VideosCanBeUploadOrURL=true
URLAutomaticallyEmbedded=true
EveryCourseRequiresCategory=true
EveryLessonBelongsToCourse=true
EveryQuizBelongsToLesson=true
LegalLearnSpecificationFrozen=true
