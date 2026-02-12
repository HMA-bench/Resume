import abilityTest from './Ability.test';
import resumePageUITest from './ResumePage.test';
import basicalInformationPageUITest from './BasicalInformationPage.test';

export default function testsuite() {
  abilityTest();
  resumePageUITest();
  basicalInformationPageUITest();
}