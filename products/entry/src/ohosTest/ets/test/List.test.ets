import abilityTest from './Ability.test';
import resumePageUITest from './ResumePage.test';
import basicalInformationPageUITest from './BasicalInformationPage.test';
import careerObjectivePageUITest from './CareerObjectivePage.test';
import workExperiencePageUITest from './WorkExperiencePage.test';
import projectExperiencePageUITest from './ProjectExperiencePage.test';
import educationalBackgroundPageUITest from './EducationalBackgroundPage.test';
import qualificationCertificatePageUITest from './QualificationCertificatePage.test';
import descriptionEditingPageUITest from './DescriptionEditingPage.test';
import templatePageUITest from './TemplatePage.test';
import templateDetailPageUITest from './TemplateDetailPage.test';
import searchPageUITest from './SearchPage.test';
import minePageUITest from './MinePage.test';
import myResumePageUITest from './MyResumePage.test';
import myFavoritesPageUITest from './MyFavoritesPage.test';
import setupPageUITest from './SetupPage.test';
import editPersonalCenterUITest from './EditPersonalCenterPage.test';

export default function testsuite() {
  abilityTest();
  resumePageUITest();
  basicalInformationPageUITest();
  careerObjectivePageUITest();
  workExperiencePageUITest();
  projectExperiencePageUITest();
  educationalBackgroundPageUITest();
  qualificationCertificatePageUITest();
  descriptionEditingPageUITest();
  templatePageUITest();
  templateDetailPageUITest();
  searchPageUITest();
  minePageUITest();
  myResumePageUITest();
  myFavoritesPageUITest();
  setupPageUITest();
  editPersonalCenterUITest();
}