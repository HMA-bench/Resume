import abilityTest from './Ability.test';
import resumePageUITest from './ResumePage.test';
import basicalInformationPageUITest from './BasicalInformationPage.test';
import careerObjectivePageUITest from './CareerObjectivePage.test';
import workExperiencePageUITest from './WorkExperiencePage.test';

export default function testsuite() {
  abilityTest();
  resumePageUITest();
  basicalInformationPageUITest();
  careerObjectivePageUITest();
  workExperiencePageUITest();
}