import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function templatePageUITest() {
  describe('TemplatePage_UI_Test', () => {
    let driver: Driver;
    let searchEntry: Component;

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
      await driver.delayMs(200);
      // 模板Tab是默认显示的第一个Tab，验证模板页面默认内容存在
      await driver.assertComponentExist(ON.text('推荐'));
      done();
    });

    // 3. 验证搜索框存在
    it('Should_display_search_box_with_placeholder', 0, async (done: () => void) => {
      const text = await driver.findComponent(ON.text('请输入搜索内容'));
      const hint = await driver.findComponent(ON.hint('请输入搜索内容'));
      searchEntry = text ?? hint;
      expect(searchEntry).not().assertNull()
      done();
    });

    // 4. 验证"推荐"标题存在
    it('Should_display_recommend_title', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('推荐'));
      done();
    });

    // 5. 验证"筛选"按钮存在
    it('Should_display_filter_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('筛选', MatchPattern.CONTAINS));
      done();
    });

    // 6. 验证模板卡片"简约"存在
    it('Should_display_first_template_card_简约', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('template_card_简约'));
      done();
    });

    // 7. 验证模板卡片"大气"存在
    it('Should_display_second_template_card_大气', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('template_card_大气'));
      done();
    });

    // 8. 点击搜索框
    it('Should_trigger_search_when_click_search_box', 0, async (done: () => void) => {
      await searchEntry.click();
      await driver.delayMs(200);
      const text = await driver.findComponent(ON.text('请输入搜索内容'));
      const hint = await driver.findComponent(ON.hint('请输入搜索内容'));
      expect(text ?? hint).not().assertNull()
      await driver.pressBack();
      done();
    });

    // 9. 点击筛选按钮打开筛选面板
    it('Should_open_filter_panel_when_click_filter_button', 0, async (done: () => void) => {
      const filterButton = await driver.waitForComponent(ON.text('筛选', MatchPattern.CONTAINS), 1000);
      expect(filterButton !== null).assertTrue();
      await filterButton.click();
      await driver.delayMs(200);
      done();
    });

    // 10. 验证筛选面板中"行业类型"分类标签存在
    it('Should_display_industry_category_in_filter_panel', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('行业类型'));
      done();
    });

    // 11. 验证筛选面板中"岗位"分类标签存在
    it('Should_display_position_category_in_filter_panel', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('岗位'));
      done();
    });

    // 12. 验证筛选面板中"风格"分类标签存在
    it('Should_display_style_category_in_filter_panel', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('风格'));
      done();
    });

    // 13. 点击"行业类型"分类
    it('Should_show_industry_options_when_click_industry_category', 0, async (done: () => void) => {
      const industryCategory = await driver.waitForComponent(ON.text('行业类型'), 1000);
      expect(industryCategory !== null).assertTrue();
      await industryCategory.click();
      await driver.delayMs(200);
      done();
    });

    // 14. 验证右侧显示"互联网"选项
    it('Should_display_internet_option_in_industry_list', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('互联网'));
      done();
    });

    // 15. 点击"互联网"选项
    it('Should_select_internet_option_when_clicked', 0, async (done: () => void) => {
      const internetOption = await driver.waitForComponent(ON.text('互联网'), 1000);
      await internetOption.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('互联网'));
      done();
    });

    // 16. 验证"重置"按钮存在
    it('Should_display_reset_button_in_filter_panel', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('resetButton'));
      done();
    });

    // 17. 点击"重置"按钮并关闭面板
    it('Should_clear_selected_filters_when_click_reset', 0, async (done: () => void) => {
      const resetButton = await driver.waitForComponent(ON.id('resetButton'), 1000);
      await resetButton.click();
      await driver.delayMs(200);
      const confirmButton = await driver.waitForComponent(ON.id('confirmButton'), 1000);
      await confirmButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('筛选', MatchPattern.CONTAINS));
      done();
    });

    // 18. 再次点击筛选按钮打开面板
    it('Should_reopen_filter_panel_to_apply_filters', 0, async (done: () => void) => {
      const filterButton = await driver.waitForComponent(ON.text('筛选', MatchPattern.CONTAINS), 1000);
      await filterButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('行业类型'));
      done();
    });

    // 19. 再次点击"行业类型"并选择"互联网"
    it('Should_select_internet_option_again', 0, async (done: () => void) => {
      const industryCategory = await driver.waitForComponent(ON.text('行业类型'), 1000);
      await industryCategory.click();
      await driver.delayMs(200);
      const internetOption = await driver.waitForComponent(ON.text('互联网'), 1000);
      await internetOption.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('互联网'));
      done();
    });

    // 20. 验证"确定"按钮存在
    it('Should_display_confirm_button_in_filter_panel', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('confirmButton'));
      done();
    });

    // 21. 点击"确定"按钮应用筛选
    it('Should_apply_filters_and_close_panel_when_click_confirm', 0, async (done: () => void) => {
      const confirmButton = await driver.waitForComponent(ON.id('confirmButton'), 1000);
      await confirmButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('template_card_简约'));
      done();
    });

    // 22. 验证筛选按钮文字变化（显示筛选数量）
    it('Should_update_filter_button_text_with_count', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('筛选·1'));
      done();
    });

    // 23. 验证模板列表更新（只显示符合筛选条件的模板）
    it('Should_display_filtered_template_cards_1', 0, async (done: () => void) => {
      // 根据筛选条件（互联网），应该只显示"简约"、"简约1"、"简约2"
      await driver.assertComponentExist(ON.id('template_card_简约1'));
      done();
    });

    // 24. 点击模板卡片"简约"
    it('Should_display_filtered_template_cards_2', 0, async (done: () => void) => {
      await driver.waitForComponent(ON.id('template_card_简约2'), 1000);
      await driver.delayMs(200);
      done();
    });

    it('Should_display_filtered_template_cards_3', 0, async (done: () => void) => {
      const title = await driver.findComponent(ON.id('template_card_大气'));
      expect(title).assertNull();
      done();
    });

    // 25. 重新打开筛选面板测试空状态
    it('Should_reopen_filter_panel_for_empty_state_test', 0, async (done: () => void) => {
      const filterButton = await driver.waitForComponent(ON.text('筛选·1'), 2000);
      await filterButton.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.id('resetButton'));
      done();
    });

    // 26. 点击"重置"按钮
    it('Should_reset_filters_to_show_all_templates', 0, async (done: () => void) => {
      const resetButton = await driver.waitForComponent(ON.id('resetButton'), 1000);
      await resetButton.click();
      await driver.delayMs(200);
      const confirmButton = await driver.waitForComponent(ON.id('confirmButton'), 1000);
      expect(confirmButton !== null).assertTrue();
      await confirmButton.click();
      await driver.delayMs(500);
      done();
    });

    // 27. 验证模板卡片"简约"重新显示
    it('Should_display_template_card_简约_after_reset', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('template_card_简约'));
      done();
    });

    // 28. 验证模板卡片"大气"重新显示
    it('Should_display_template_card_大气_after_reset', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('template_card_大气'));
      done();
    });
  });
}
