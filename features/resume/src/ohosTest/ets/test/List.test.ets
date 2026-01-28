import abilityTest from './Ability.test';
import educationalBackgroundModelLogicTest from './EducationalBackgroundModel.test'
import qualificationCertificateModelLogicTest from './QualificationCertificateModel.test';
import selfEvaluationModelLogicTest from './SelfEvaluationModel.test';
import vocationalSkillModelLogicTest from './VocationalSkillModel.test';

export default function testsuite() {
  abilityTest();
  educationalBackgroundModelLogicTest();
  qualificationCertificateModelLogicTest();
  selfEvaluationModelLogicTest();
  vocationalSkillModelLogicTest();
}