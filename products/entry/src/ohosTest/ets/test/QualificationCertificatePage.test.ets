import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern, Component } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function qualificationCertificatePageUITest() {
  describe('QualificationCertificatePage_UI_Test', () => {
    let driver: Driver;
    let scroller: Component;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 第一个 it：拉起应用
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

    // 第二个 it：导航到简历页面
    it('Should_navigate_to_resume_page', 0, async (done: () => void) => {
      const resumeTab = await driver.waitForComponent(ON.text('简历', MatchPattern.CONTAINS), 2000);
      expect(resumeTab !== null).assertTrue();
      await resumeTab.click();
      await driver.delayMs(500);
      done();
    });

    // 第三个 it：点击资格证书区域进入资格证书页面
    // 注意：资格证书位于教育背景和职业技能下方，需要先滑动使其可见
    // 通过"项目经验"标题获取边界，基于其位置动态计算滑动坐标，确保资格证书区域可见
    it('Should_navigate_to_qualification_certificate_page', 0, async (done: () => void) => {
      scroller = await driver.findComponent(ON.type('Scroll'))
      const certAddButton = await scroller.scrollSearch(ON.id('section_add_资格证书'), true, 200);
      expect(certAddButton !== null).assertTrue();
      await certAddButton.click();
      await driver.delayMs(2000);
      done();
    });

    // 验证页面标题
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('资格证书'));
      done();
    });

    // 验证搜索框
    it('Should_display_search_box', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.hint('请搜索证书'));
      done();
    });

    // 验证左侧分类列表
    it('Should_display_recommended_category', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('推荐证书'));
      done();
    });

    // 验证右侧证书列表
    it('Should_display_certificate_in_list', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('全国计算机等级考试证书'));
      done();
    });

    // 验证保存按钮
    it('Should_display_save_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('保存'));
      done();
    });

    // 点击IT类分类
    it('Should_switch_to_it_category', 0, async (done: () => void) => {
      const itCategory = await driver.waitForComponent(ON.text('IT类'), 1000);
      expect(itCategory !== null).assertTrue();
      await itCategory.click();
      await driver.delayMs(500);
      done();
    });

    // 验证IT类证书显示
    it('Should_display_it_certificate', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('软件设计师'));
      done();
    });

    // 切换回推荐证书分类
    it('Should_switch_back_to_recommended_category', 0, async (done: () => void) => {
      const recommendedCategory = await driver.waitForComponent(ON.text('推荐证书'), 1000);
      expect(recommendedCategory !== null).assertTrue();
      await recommendedCategory.click();
      await driver.delayMs(500);
      done();
    });

    // 点击证书进行选择
    it('Should_select_certificate', 0, async (done: () => void) => {
      const cert = await driver.waitForComponent(ON.text('教师资格证'), 1000);
      expect(cert !== null).assertTrue();
      await cert.click();
      await driver.delayMs(500);
      done();
    });

    // 再次点击已选中的证书取消选择
    it('Should_deselect_certificate', 0, async (done: () => void) => {
      const cert = await driver.waitForComponent(ON.text('教师资格证'), 1000);
      expect(cert !== null).assertTrue();
      await cert.click();
      await driver.delayMs(500);
      done();
    });

    // 在搜索框输入关键词
    it('Should_search_certificates_with_keyword', 0, async (done: () => void) => {
      const searchInput = await driver.waitForComponent(ON.hint('请搜索证书'), 1000);
      expect(searchInput !== null).assertTrue();
      await searchInput.inputText('会计');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    // 验证搜索结果显示
    it('Should_display_search_results', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('cert_text_初级会计职称'));
      done();
    });

    // 点击搜索结果中的证书
    it('Should_select_certificate_from_search_results', 0, async (done: () => void) => {
      const cert = await driver.waitForComponent(ON.id('cert_text_初级会计职称'), 1000);
      expect(cert !== null).assertTrue();
      await cert.click();
      await driver.delayMs(500);
      done();
    });

    // 清空搜索框
    it('Should_clear_search_box', 0, async (done: () => void) => {
      const searchInput = await driver.waitForComponent(ON.hint('请搜索证书'), 1000);
      expect(searchInput !== null).assertTrue();
      await searchInput.clearText();
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    // 验证恢复正常视图
    it('Should_restore_normal_view_after_clear_search', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('推荐证书'));
      done();
    });

    // 点击保存按钮
    it('Should_save_and_return', 0, async (done: () => void) => {
      const saveButton = await driver.waitForComponent(ON.text('保存'), 1000);
      expect(saveButton !== null).assertTrue();
      await saveButton.click();
      await driver.delayMs(500);
      done();
    });
  });
}
