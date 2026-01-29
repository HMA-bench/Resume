import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function searchPageUITest() {
  describe('SearchPage_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // TC-01: 页面加载与基本显示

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

    it('Should_navigate_to_template_page_when_template_tab_clicked', 0, async (done: () => void) => {
      const templateTab = await driver.waitForComponent(ON.text('模板'), 1000);
      await driver.delayMs(500);
      await templateTab.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('模板'));
      done();
    });

    it('Should_display_history_search_title_when_search_box_clicked', 0, async (done: () => void) => {
      const searchBox = await driver.waitForComponent(ON.text('请输入搜索内容'), 1000);
      await driver.delayMs(500);
      await searchBox.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('历史搜索'));
      done();
    });

    it('Should_display_delete_button_in_search_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('删除'));
      done();
    });

    it('Should_display_history_item_jian_yue', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('简约'));
      done();
    });

    it('Should_display_history_item_da_qi', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('大气'));
      done();
    });

    it('Should_display_history_item_2', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('2'));
      done();
    });

    // TC-02: 删除模式切换

    it('Should_display_clear_all_text_when_delete_button_clicked', 0, async (done: () => void) => {
      const deleteBtn = await driver.waitForComponent(ON.text('删除'), 1000);
      await driver.delayMs(500);
      await deleteBtn.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('全部删除'));
      done();
    });

    it('Should_display_done_button_in_delete_mode', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('完成'));
      done();
    });

    it('Should_exit_delete_mode_when_done_button_clicked', 0, async (done: () => void) => {
      const doneBtn = await driver.waitForComponent(ON.text('完成'), 1000);
      await driver.delayMs(500);
      await doneBtn.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('删除'));
      done();
    });

    // TC-03: 单条历史记录删除

    it('Should_display_clear_all_text_when_delete_button_clicked_again', 0, async (done: () => void) => {
      const deleteBtn = await driver.waitForComponent(ON.text('删除'), 1000);
      await driver.delayMs(500);
      await deleteBtn.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('全部删除'));
      done();
    });

    it('Should_show_delete_dialog_when_history_item_clicked_in_delete_mode', 0, async (done: () => void) => {
      const firstHistoryItem = await driver.waitForComponent(ON.text('简约'), 1000);
      await driver.delayMs(500);
      await firstHistoryItem.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('确定删除该条记录吗？', MatchPattern.CONTAINS));
      done();
    });

    it('Should_display_cancel_button_in_delete_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('取消'));
      done();
    });

    it('Should_display_delete_button_in_delete_dialog', 0, async (done: () => void) => {
      const deleteButtons = await driver.findComponents(ON.text('删除'));
      expect(deleteButtons.length > 0).assertTrue();
      done();
    });

    it('Should_keep_history_item_when_cancel_clicked', 0, async (done: () => void) => {
      const cancelBtn = await driver.waitForComponent(ON.text('取消'), 1000);
      await driver.delayMs(500);
      await cancelBtn.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('简约'));
      done();
    });

    it('Should_delete_item_when_delete_confirmed', 0, async (done: () => void) => {
      const firstHistoryItem = await driver.waitForComponent(ON.text('简约'), 1000);
      await driver.delayMs(500);
      await firstHistoryItem.click();
      await driver.delayMs(500);
      const deleteButtons = await driver.findComponents(ON.text('删除'));
      const deleteDialogBtn = deleteButtons[deleteButtons.length - 1];
      await driver.delayMs(500);
      await deleteDialogBtn.click();
      await driver.delayMs(500);
      const deletedItem = await driver.findComponent(ON.text('简约'));
      expect(deletedItem === null).assertTrue();
      done();
    });

    // TC-04: 全部删除历史记录

    it('Should_show_clear_all_dialog_when_clear_all_clicked', 0, async (done: () => void) => {
      const clearAllBtn = await driver.waitForComponent(ON.text('全部删除'), 1000);
      await driver.delayMs(500);
      await clearAllBtn.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('确定要清空所有搜索历史吗？', MatchPattern.CONTAINS));
      done();
    });

    it('Should_keep_delete_mode_when_cancel_clear_all_clicked', 0, async (done: () => void) => {
      const cancelBtn = await driver.waitForComponent(ON.text('取消'), 1000);
      await driver.delayMs(500);
      await cancelBtn.click();
      await driver.delayMs(200);
      await driver.assertComponentExist(ON.text('全部删除'));
      done();
    });

    it('Should_clear_all_history_when_delete_confirmed', 0, async (done: () => void) => {
      const clearAllBtn = await driver.waitForComponent(ON.text('全部删除'), 1000);
      await driver.delayMs(500);
      await clearAllBtn.click();
      await driver.delayMs(500);
      const deleteButtons = await driver.findComponents(ON.text('删除'));
      const deleteDialogBtn = deleteButtons[deleteButtons.length - 1];
      await driver.delayMs(500);
      await deleteDialogBtn.click();
      await driver.delayMs(500);
      const historyList = await driver.findComponent(ON.id('history_search_list'));
      expect(historyList === null).assertTrue();
      done();
    });
  });
}
