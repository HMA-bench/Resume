// 先导出所有 Model，确保它们在 ResumePage 之前加载
export { ResumeModel } from './src/main/ets/viewsmodel/ResumeModel';

export { PersonalInformationModel } from './src/main/ets/viewsmodel/BasicalInformationModel';

// Mock: 已删除 SelfEvaluationModel，导出已移除

export { CareerObjectiveModel } from './src/main/ets/viewsmodel/CareerObjectiveModel';

export { CareerObjectiveItem } from './src/main/ets/viewsmodel/CareerObjectiveModel';

export { WorkExperienceModel } from './src/main/ets/viewsmodel/WorkExperienceModel';

export { WorkItem } from './src/main/ets/viewsmodel/WorkExperienceModel';

export { ProjectExperienceModel } from './src/main/ets/viewsmodel/ProjectExperienceModel';

export { ProjectItem } from './src/main/ets/viewsmodel/ProjectExperienceModel';

export { EducationalBackgroundModel } from './src/main/ets/viewsmodel/EducationalBackgroundModel';

export { EducationItem } from './src/main/ets/viewsmodel/EducationalBackgroundModel';

// Mock: 已删除 VocationalSkillModel，导出已移除

export { QualificationCertificateModel } from './src/main/ets/viewsmodel/QualificationCertificateModel';

export { CertificateItem } from './src/main/ets/viewsmodel/QualificationCertificateModel';

export { IndustrySelectPageBuilder } from './src/main/ets/comp/IndustrySelect';

// Mock: 已删除 TextEditingBuilder、TextEditingConfig，导出已移除

export { ResumeSnapshotUtil,
  ResumeSnapshot,
  ResumeItem,
  FilterTags,
  SnapshotPersonalInfo } from './src/main/ets/utils/ResumeSnapshotUtil';
// Mock: 已删除 SnapshotSelfEvaluation、SnapshotVocationalSkill，导出已移除

export { PersonalInfo } from './src/main/ets/viewsmodel/BasicalInformationModel';

// 最后导出 ResumePage 和 ResumePageBuilder，确保所有依赖已加载
export { ResumePage, ResumePageBuilder } from './src/main/ets/views/ResumePage';
