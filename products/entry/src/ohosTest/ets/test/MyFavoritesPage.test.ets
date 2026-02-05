import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function myFavoritesPageUITest() {
  describe('MyFavoritesPage_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // TC-01: 拉起应用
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

    // TC-02: 点击底部Tab"我的"并点击"我的收藏"菜单条目后显示MyFavoritesPage页面标题
    it('Should_display_favorites_page_title_when_navigate_from_mine_page', 0, async (done: () => void) => {
      const personTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await personTab.click();
      await driver.delayMs(500);
      const favoritesItem = await driver.waitForComponent(ON.text('我的收藏'), 1000);
      await favoritesItem.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.id('favorites_title'));
      done();
    });

    // TC-03: 预置收藏模板"简约风格模板"显示
    it('Should_display_mock_simple_style_template', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('简约风格模板'));
      done();
    });

    // TC-04: 预置收藏模板"大气风格模板"显示
    it('Should_display_mock_grand_style_template', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('大气风格模板'));
      done();
    });

    // TC-05: 管理按钮初始状态文字为"管理"
    it('Should_display_manage_button_in_default_state', 0, async (done: () => void) => {
      const manageBtn = await driver.waitForComponent(ON.id('favorites_manage_btn'), 1000);
      const text: string = await manageBtn.getText();
      expect(text).assertEqual('管理');
      done();
    });

    // TC-06: 点击管理按钮后底部操作栏显示"全选"按钮
    it('Should_show_select_all_button_when_manage_button_clicked', 0, async (done: () => void) => {
      const manageBtn = await driver.waitForComponent(ON.id('favorites_manage_btn'), 1000);
      await manageBtn.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('全选'));
      done();
    });

    // TC-07: 点击"全选"再点击"删除"后显示删除确认弹窗
    it('Should_show_delete_confirmation_dialog_when_delete_clicked', 0, async (done: () => void) => {
      const selectAllBtn = await driver.waitForComponent(ON.text('全选'), 1000);
      await selectAllBtn.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('删除'));
      done();
    });

    it('Should_confirm_delete_when_delete_clicked', 0, async (done: () => void) => {
      const deleteBtn = await driver.waitForComponent(ON.text('删除'), 1000);
      await deleteBtn.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('确认'));
      done();
    });

    // TC-08: 点击"确认"删除后收藏列表为空显示"暂无收藏"
    it('Should_show_empty_state_after_all_favorites_deleted', 0, async (done: () => void) => {
      const confirmBtn = await driver.waitForComponent(ON.text('确认'), 1000);
      await confirmBtn.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('暂无收藏'));
      done();
    });
  });
}
