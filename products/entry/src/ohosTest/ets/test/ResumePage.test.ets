import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern, Component } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function resumePageUITest() {
  describe('ResumePage_UI_Test', () => {
    let driver: Driver;
    let scrollComponent: Component;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 第一个it：拉起应用
    it('Should_launch_application_successfully', 0, async (done: () => void) => {
      const bundleName: string = abilityDelegatorRegistry.getArguments().bundleName;
      const want: Want = {
        bundleName: bundleName,
        abilityName: 'EntryAbility'
      };
      await delegator.startAbility(want);
      await driver.delayMs(2000);
      // 确认当前应用顶部的Ability为指定的ability
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
      done();
    });

    // 第二个it：导航到ResumePage
    it('Should_navigate_to_resume_page', 0, async (done: () => void) => {
      // 从主页面的Tab导航到简历页面
      const resumeTab = await driver.waitForComponent(ON.text('简历', MatchPattern.CONTAINS), 2000);
      expect(resumeTab !== null).assertTrue();
      await resumeTab.click();
      await driver.delayMs(500);
      done();
    });

    // 获取Scroll组件
    it('Should_get_scroll_component', 0, async (done: () => void) => {
      scrollComponent = await driver.waitForComponent(ON.type('Scroll'), 1000);
      expect(scrollComponent !== null).assertTrue();
      done();
    });

    // 验证页面标题
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('resume_page_title'));
      done();
    });

    // 验证姓名显示
    it('Should_display_personal_name', 0, async (done: () => void) => {
      const nameText = await driver.waitForComponent(ON.id('personal_name'), 1000);
      done();
    });

    // 验证姓名必填项符号
    it('Should_display_required_mark_when_name_empty', 0, async (done: () => void) => {
      const markText = await driver.waitForComponent(ON.id('name_required_mark'), 1000);
      const text = await markText?.getText()
      expect(text?.includes('*')).assertTrue();
      done();
    });

    // 验证头像显示
    it('Should_display_avatar_image_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('personal_avatar'));
      done();
    });

    // 以下测试需要滚动到各个section
    it('Should_display_self_evaluation_section_when_scroll_to_it', 0, async (done: () => void) => {
      const sectionTitle = await scrollComponent.scrollSearch(ON.text('自我评价'));
      expect(sectionTitle !== null).assertTrue();
      done();
    });

    it('Should_display_career_objective_section_when_scroll_to_it', 0, async (done: () => void) => {
      const sectionTitle = await scrollComponent.scrollSearch(ON.text('求职意向'));
      expect(sectionTitle !== null).assertTrue();
      done();
    });

    it('Should_display_work_experience_section_when_scroll_to_it', 0, async (done: () => void) => {
      const sectionTitle = await scrollComponent.scrollSearch(ON.text('工作经历'));
      expect(sectionTitle !== null).assertTrue();
      done();
    });

    it('Should_display_project_experience_section_when_scroll_to_it', 0, async (done: () => void) => {
      const sectionTitle = await scrollComponent.scrollSearch(ON.text('项目经验'));
      expect(sectionTitle !== null).assertTrue();
      done();
    });

    it('Should_display_education_section_when_scroll_to_it', 0, async (done: () => void) => {
      const sectionTitle = await scrollComponent.scrollSearch(ON.text('教育背景'));
      expect(sectionTitle !== null).assertTrue();
      done();
    });

    it('Should_display_skills_section_when_scroll_to_it', 0, async (done: () => void) => {
      const sectionTitle = await scrollComponent.scrollSearch(ON.text('职业技能'));
      expect(sectionTitle !== null).assertTrue();
      done();
    });

    it('Should_display_certificates_section_when_scroll_to_it', 0, async (done: () => void) => {
      const sectionTitle = await scrollComponent.scrollSearch(ON.text('资格证书'), true, 500);
      expect(sectionTitle !== null).assertTrue();
      done();
    });
  });
}
