import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function setupPageUITest() {
  describe('SetupPage_UI_Test', () => {
    let driver: Driver;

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

    // 导航到设置页面并验证页面标题
    it('Should_navigate_to_setup_page', 0, async (done: () => void) => {
      const mineTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await mineTab.click();
      await driver.delayMs(500);
      const setupMenuItem = await driver.waitForComponent(ON.text('设置'), 1000);
      await setupMenuItem.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('setup_page_header'));
      done();
    });

    // 验证个人信息文本存在
    it('Should_display_personal_info_text', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('个人信息', MatchPattern.CONTAINS));
      done();
    });

    // 验证隐私设置文本存在
    it('Should_display_privacy_settings_text', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('隐私设置', MatchPattern.CONTAINS));
      done();
    });

    // 验证清除缓存功能行存在
    it('Should_display_clear_cache_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('clear_cache_row'));
      done();
    });

    // 点击清除缓存，验证对话框弹出
    it('Should_show_clear_cache_dialog_when_click_clear_cache', 0, async (done: () => void) => {
      const cacheRow = await driver.waitForComponent(ON.id('clear_cache_row'), 1000);
      await cacheRow.click();
      await driver.delayMs(500);
      // 验证对话框的"确认清除APP缓存吗？"文本存在
      await driver.assertComponentExist(ON.text('确认清除APP缓存吗？'));
      done();
    });

    // 验证对话框中取消按钮存在
    it('Should_display_cancel_button_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('取消'));
      done();
    });

    // 验证对话框中确定按钮存在
    it('Should_display_confirm_button_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('确定'));
      done();
    });

    // 点击取消按钮，验证对话框关闭
    it('Should_close_dialog_when_click_cancel', 0, async (done: () => void) => {
      const cancelBtn = await driver.waitForComponent(ON.text('取消'), 1000);
      await cancelBtn.click();
      await driver.delayMs(500);
      // 验证对话框消失
      const dialog = await driver.findComponent(ON.text('确认清除APP缓存吗？'));
      expect(dialog === null).assertTrue();
      done();
    });

    // 重新点击清除缓存并确定，验证缓存大小更新为0.00KB
    it('Should_update_cache_size_to_zero_after_clear', 0, async (done: () => void) => {
      const cacheRow = await driver.waitForComponent(ON.id('clear_cache_row'), 1000);
      await cacheRow.click();
      await driver.delayMs(500);
      const confirmBtn = await driver.waitForComponent(ON.text('确定'), 1000);
      await confirmBtn.click();
      await driver.delayMs(2000);
      await driver.assertComponentExist(ON.text('0.00KB'));
      done();
    });

    // 验证版本检测功能行存在
    it('Should_display_version_check_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('version_check_row'));
      done();
    });

    // 点击版本检测行，验证页面响应正常
    it('Should_trigger_version_check_when_click', 0, async (done: () => void) => {
      const versionRow = await driver.waitForComponent(ON.id('version_check_row'), 1000);
      await versionRow.click();
      await driver.delayMs(2000);
      await driver.assertComponentExist(ON.id('version_check_row'));
      done();
    });

    // 验证关于我们文本存在
    it('Should_display_about_us_text', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('关于我们', MatchPattern.CONTAINS));
      done();
    });

    // 验证退出登录按钮在未登录状态下不可见（跳过，因为当前状态未登录）
    it('Should_hide_logout_button_when_not_logged_in', 0, async (done: () => void) => {
      const logoutBtn = await driver.findComponent(ON.id('logout_button'));
      // 未登录时，按钮应该不存在或不可见
      expect(logoutBtn === null).assertTrue();
      done();
    });

  });
}
