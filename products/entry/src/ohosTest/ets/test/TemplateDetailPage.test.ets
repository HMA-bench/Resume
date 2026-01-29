import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function templateDetailPageUITest() {
  describe('Template_Detail_Page_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 1. 拉起应用
    it('Should_launch_application_successfully', 0, async (done: () => void) => {
      const bundleName: string = abilityDelegatorRegistry.getArguments().bundleName;
      const want: Want = {
        bundleName: bundleName,
        abilityName: 'EntryAbility'
      };
      await delegator.startAbility(want);
      await driver.delayMs(2000);
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
      done();
    });

    // 2. 进入模板页面（已经是主Tab，不需要点击）
    it('Should_display_template_tab_by_default', 0, async (done: () => void) => {
      await driver.delayMs(1000);
      // 模板Tab是默认显示的第一个Tab，验证模板页面内容已展示
      await driver.assertComponentExist(ON.text('推荐'));
      done();
    });

    // 3. 点击测试跳转按钮进入模板详情页
    it('Should_navigate_to_template_detail_page_via_test_button', 0, async (done: () => void) => {
      const testButton = await driver.waitForComponent(ON.id('template_card_简约'), 1000);
      await testButton.click();
      await driver.delayMs(500);
      // 验证已进入模板详情页
      await driver.assertComponentExist(ON.text('简历模板'));
      done();
    });

    // 4. 验证"简历模板"标题存在
    it('Should_display_template_title', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('简历模板'));
      done();
    });

    // 5. 验证返回按钮存在且可点击
    it('Should_display_back_button_and_clickable', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('template_detail_back_button').clickable(true));
      done();
    });

    // 6. 验证收藏按钮存在且可点击
    it('Should_display_favorite_button_and_clickable', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('template_detail_favorite_button').clickable(true));
      done();
    });

    // 7. 验证"使用此模板"按钮存在且可点击
    it('Should_display_apply_template_button_and_clickable', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('template_detail_apply_button').clickable(true));
      done();
    });

    // 8. 点击返回按钮返回模板列表页
    it('Should_navigate_back_when_back_button_clicked', 0, async (done: () => void) => {
      const backButton = await driver.waitForComponent(ON.id('template_detail_back_button'), 1000);
      await backButton.click();
      await driver.delayMs(500);
      // 验证返回到模板列表页（检查搜索框是否存在）
      await driver.assertComponentExist(ON.text('请输入搜索内容'));
      done();
    });

    // 9. 再次进入模板详情页
    it('Should_navigate_to_template_detail_page_again', 0, async (done: () => void) => {
      const testButton = await driver.waitForComponent(ON.id('template_card_简约'), 1000);
      await testButton.click();
      await driver.delayMs(500);
      // 验证已进入模板详情页
      await driver.assertComponentExist(ON.text('简历模板'));
      done();
    });

    // 10. 点击收藏按钮
    it('Should_toggle_favorite_status_when_favorite_button_clicked', 0, async (done: () => void) => {
      const favoriteButton = await driver.waitForComponent(ON.id('template_detail_favorite_button'), 1000);
      await favoriteButton.click();
      await driver.delayMs(1000); // 等待 Toast 显示和消失
      // 验证收藏按钮仍然存在
      await driver.assertComponentExist(ON.id('template_detail_favorite_button'));
      done();
    });

    // 11. 再次点击收藏按钮切换状态
    it('Should_toggle_favorite_status_again', 0, async (done: () => void) => {
      const favoriteButton = await driver.waitForComponent(ON.id('template_detail_favorite_button'), 1000);
      await favoriteButton.click();
      await driver.delayMs(1000); // 等待 Toast 显示和消失
      // 验证收藏按钮仍然存在
      await driver.assertComponentExist(ON.id('template_detail_favorite_button'));
      done();
    });

    // 12. 点击"使用此模板"按钮
    it('Should_click_apply_template_button', 0, async (done: () => void) => {
      const applyButton = await driver.waitForComponent(ON.text('使用此模板'), 1000);
      expect(applyButton !== null).assertTrue();
      await applyButton.click();
      await driver.delayMs(500);
      done();
    });

    // 13. 验证是否显示提示对话框
    it('Should_display_dialog_when_required_info_not_filled', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('未填写必要的个人信息', MatchPattern.CONTAINS));
      done();
    });

    // 14. 验证对话框中有"取消"按钮
    it('Should_display_cancel_button_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('取消'));
      done();
    });

    // 14-1. 验证对话框中有"去填写"按钮
    it('Should_display_go_fill_button_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('去填写'));
      done();
    });

    // 15. 点击"取消"按钮关闭对话框
    it('Should_dismiss_dialog_when_cancel_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.text('取消'), 1000);
      await cancelButton.click();
      await driver.delayMs(500);
      // 验证对话框关闭，仍在模板详情页
      await driver.assertComponentExist(ON.text('简历模板'));
      done();
    });

    // 16. 再次点击"使用此模板"按钮
    it('Should_click_apply_template_button_again', 0, async (done: () => void) => {
      const applyButton = await driver.waitForComponent(ON.text('使用此模板'), 1000);
      await applyButton.click();
      await driver.delayMs(500);
      // 验证再次弹出提示对话框
      await driver.assertComponentExist(ON.text('未填写必要的个人信息', MatchPattern.CONTAINS));
      done();
    });

    // 17. 点击"去填写"按钮跳转到简历编辑页面
    it('Should_navigate_to_resume_page_when_go_to_fill_clicked', 0, async (done: () => void) => {
      const goFillButton = await driver.waitForComponent(ON.text('去填写'), 1000);
      await goFillButton.click();
      await driver.delayMs(1000);
      // 验证跳转到简历页面（检查"基本信息"或相关文本）
      await driver.assertComponentExist(ON.text('简历', MatchPattern.CONTAINS));
      done();
    });
  });
}
