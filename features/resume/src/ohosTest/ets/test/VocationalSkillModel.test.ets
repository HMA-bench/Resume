import { describe, it, expect, beforeAll, afterAll, when, ArgumentMatchers } from '@ohos/hypium';
import { MockKit } from '@ohos/hypium';
import { VocationalSkillModel } from '../../../main/ets/viewsmodel/VocationalSkillModel';
import { DeviceUtils } from 'common'

export default function vocationalSkillModelLogicTest() {
  describe('VocationalSkillModel_Logic_Test', () => {
    let viewModel: VocationalSkillModel;
    let mocker: MockKit;

    beforeAll(() => {
      mocker = new MockKit();

      // 关键：先 Mock DeviceUtils，再访问 ViewModel 实例
      const mock1 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallScreen);
      when(mock1)(ArgumentMatchers.any).afterReturn(true);
      const mock2 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallSquare);
      when(mock2)(ArgumentMatchers.any).afterReturn(false);
      const mock3 = mocker.mockFunc(DeviceUtils, DeviceUtils.isMediumSquare);
      when(mock3)(ArgumentMatchers.any).afterReturn(false);

      viewModel = VocationalSkillModel.instance;
    });

    // 1. 获取实例，验证实例不为null
    it('Should_have_non_null_instance_when_initialized', 0, () => {
      expect(viewModel !== null).assertTrue();
    });

    // 2. 验证 skills 数组不为null
    it('Should_have_non_null_skills_when_initialized', 0, () => {
      expect(viewModel.skills !== null).assertTrue();
    });

    // 3. 调用 setSkills，验证 skills 数组长度为3
    it('Should_update_skills_array_when_set_new_skills', 0, () => {
      viewModel.setSkills(['技能1', '技能2', '技能3']);
      expect(viewModel.skills.length).assertEqual(3);
    });

    // 4. 验证 skills 数组第一个元素内容正确
    it('Should_have_correct_first_skill_after_setting', 0, () => {
      expect(viewModel.skills[0]).assertEqual('技能1');
    });

    // 5. 验证 skills 数组第二个元素内容正确
    it('Should_have_correct_second_skill_after_setting', 0, () => {
      expect(viewModel.skills[1]).assertEqual('技能2');
    });

    // 6. 验证 skills 数组第三个元素内容正确
    it('Should_have_correct_third_skill_after_setting', 0, () => {
      expect(viewModel.skills[2]).assertEqual('技能3');
    });

    // 7. 调用 addSkill，验证新技能被添加到数组开头
    it('Should_add_new_skill_to_beginning_when_add_skill_called', 0, () => {
      viewModel.addSkill('新技能');
      expect(viewModel.skills[0]).assertEqual('新技能');
    });

    // 8. 验证添加后数组长度增加
    it('Should_increase_array_length_after_adding_skill', 0, () => {
      expect(viewModel.skills.length).assertEqual(4);
    });

    // 9. 调用 addSkill 添加空字符串，验证数组长度不变
    it('Should_not_add_empty_string_when_add_skill_called', 0, () => {
      const lengthBefore = viewModel.skills.length;
      viewModel.addSkill('');
      expect(viewModel.skills.length).assertEqual(lengthBefore);
    });

    // 10. 设置新技能并移除第一个，验证第一个技能被移除
    it('Should_remove_first_skill_when_remove_skill_called', 0, () => {
      viewModel.setSkills(['技能A', '技能B', '技能C']);
      viewModel.removeSkill(0);
      expect(viewModel.skills[0]).assertEqual('技能B');
    });

    // 11. 验证移除后数组长度减少
    it('Should_decrease_array_length_after_removing_skill', 0, () => {
      expect(viewModel.skills.length).assertEqual(2);
    });

    // 12. 调用 setSkills 设置空数组，验证数组更新为空
    it('Should_accept_empty_array_when_set_skills', 0, () => {
      viewModel.setSkills([]);
      expect(viewModel.skills.length).assertEqual(0);
    });

    // 13. 验证单例模式，多次调用返回同一实例
    it('Should_return_same_instance_when_get_instance_multiple_times', 0, () => {
      const instance1 = VocationalSkillModel.instance;
      const instance2 = VocationalSkillModel.instance;
      expect(instance1 === instance2).assertTrue();
    });

    afterAll(() => {
      mocker.clearAll();
    });
  });
}
