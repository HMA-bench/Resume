import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function myResumePageUITest() {
  describe('MyResumePage_UI_Test', () => {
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

    // TC-02: 点击底部Tab"我的"并点击"我的简历"菜单条目后显示MyResumePage页面标题
    it('Should_display_my_resume_page_title_when_navigate_from_mine_page', 0, async (done: () => void) => {
      const personTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await personTab.click();
      await driver.delayMs(500);
      const myResumeItem = await driver.waitForComponent(ON.text('我的简历'), 1000);
      await myResumeItem.click();
      await driver.delayMs(1000);
      await driver.assertComponentExist(ON.id('my_resume_title'));
      done();
    });

    // TC-03: 简历列表中显示预置简历"测试简历A"
    it('Should_display_mock_resume_a_in_list', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('测试简历A'));
      done();
    });

    // TC-04: 简历列表中显示预置简历"测试简历B"
    it('Should_display_mock_resume_b_in_list', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('测试简历B'));
      done();
    });

    // TC-05: 管理按钮初始状态显示"管理"
    it('Should_display_manage_button_in_default_state', 0, async (done: () => void) => {
      const manageBtn = await driver.waitForComponent(ON.id('manage_btn'), 1000);
      const text: string = await manageBtn.getText();
      expect(text).assertEqual('管理');
      done();
    });

    // TC-06: 点击管理按钮后底部操作栏显示"全选"按钮
    it('Should_show_select_all_button_when_manage_button_clicked', 0, async (done: () => void) => {
      const manageBtn = await driver.waitForComponent(ON.id('manage_btn'), 1000);
      await manageBtn.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('全选'));
      done();
    });
  });
}
