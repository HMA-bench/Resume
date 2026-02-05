import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function minePageUITest() {
  describe('MinePage_UI_Test', () => {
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

    // TC-02: 点击底部Tab"我的"后显示MinePage页面标题
    it('Should_display_mine_page_title_when_person_tab_clicked', 0, async (done: () => void) => {
      const personTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await personTab.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.id('mine_page_title'));
      done();
    });

    // TC-03: 未登录时显示"点击登录"提示
    it('Should_display_login_prompt_when_not_logged_in', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('点击登录'));
      done();
    });

    // TC-04: 第一组菜单项"我的简历"显示
    it('Should_display_my_resume_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('我的简历'));
      done();
    });

    // TC-05: 第一组菜单项"我的收藏"显示
    it('Should_display_my_favorites_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('我的收藏'));
      done();
    });

    // TC-06: 第二组菜单项"意见反馈"显示
    it('Should_display_feedback_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('意见反馈'));
      done();
    });

    // TC-07: 第二组菜单项"设置"显示
    it('Should_display_settings_menu_item', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });
  });
}
