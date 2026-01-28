import abilityTest from './Ability.test';
import educationalBackgroundModelLogicTest from './EducationalBackgroundModel.test'
import qualificationCertificateModelLogicTest from './QualificationCertificateModel.test';

export default function testsuite() {
  abilityTest();
  educationalBackgroundModelLogicTest();
  qualificationCertificateModelLogicTest();
}