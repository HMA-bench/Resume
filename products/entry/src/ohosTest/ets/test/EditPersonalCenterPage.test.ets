import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';
import { PersistenceV2 } from '@kit.ArkUI';
import { UserInfo } from 'common';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

function doUserLogin() {
  const userInfo = PersistenceV2.connect(UserInfo, () => new UserInfo())!;
  userInfo.isLogin = true;
  userInfo.id = '1000001';
  userInfo.nickName = '测试用户';
  userInfo.telephone = '13800138000';
}

export default function editPersonalCenterUITest() {
  describe('EditPersonalCenter_UI_Test', () => {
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

    // 第二个 it：导航到我的页面
    it('Should_navigate_to_mine_page', 0, async (done: () => void) => {
      const mineTab = await driver.waitForComponent(ON.text('我的'), 1000);
      await mineTab.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('设置'));
      done();
    });

    // 第三个 it：进入设置页面
    it('Should_navigate_to_setup_page', 0, async (done: () => void) => {
      const setupMenuItem = await driver.waitForComponent(ON.text('设置'), 1000);
      await setupMenuItem.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('个人信息'));
      done();
    });

    // 第四个 it：进入个人信息编辑页面（登录功能已移除，无需登录即可进入）
    it('Should_navigate_to_edit_personal_center_page', 0, async (done: () => void) => {
      // 模拟用户登录
      doUserLogin();

      const personalInfoRow = await driver.waitForComponent(ON.text('个人信息'), 1000);
      await personalInfoRow.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('头像'));
      done();
    });

    // 验证页面标题
    it('Should_display_page_title', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('个人信息', MatchPattern.CONTAINS));
      done();
    });

    // 验证头像区域存在
    it('Should_display_avatar_section', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('头像'));
      done();
    });

    // 验证姓名输入框存在
    it('Should_display_nickname_input', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('姓名'));
      done();
    });

    // 验证性别选择器存在
    it('Should_display_gender_selector', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('性别'));
      done();
    });

    // 点击性别选择器
    it('Should_open_gender_options_when_click_gender_selector', 0, async (done: () => void) => {
      const genderRow = await driver.waitForComponent(ON.text('性别'), 1000);
      await genderRow.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('男'));
      done();
    });

    // 验证性别选项"男"存在
    it('Should_display_male_gender_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('男'));
      done();
    });

    // 验证性别选项"女"存在
    it('Should_display_female_gender_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('女'));
      done();
    });

    // 验证性别选项"保密"存在
    it('Should_display_secret_gender_option', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('保密'));
      done();
    });

    // 选择"男"选项
    it('Should_select_male_gender', 0, async (done: () => void) => {
      const maleOption = await driver.waitForComponent(ON.text('男'), 1000);
      await maleOption.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('性别'));
      done();
    });

    // 验证出生日期选择器存在
    it('Should_display_birth_date_selector', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('出生日期'));
      done();
    });

    // 点击出生日期选择器
    it('Should_open_date_picker_when_click_birth_date', 0, async (done: () => void) => {
      const birthRow = await driver.waitForComponent(ON.text('出生日期'), 1000);
      await birthRow.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.type('DatePicker'));
      done();
    });

    // 验证日期选择器弹出
    it('Should_display_date_picker', 0, async (done: () => void) => {
      const datePicker = await driver.findComponent(ON.type('DatePicker'));
      expect(datePicker !== null).assertTrue();
      done();
    });

    // 关闭日期选择器
    it('Should_close_date_picker_when_press_back', 0, async (done: () => void) => {
      await driver.pressBack();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('出生日期'));
      done();
    });

    // 验证手机号码输入框存在
    it('Should_display_phone_input', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('手机号码'));
      done();
    });

    // 验证邮箱输入框存在
    it('Should_display_email_input', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('邮箱'));
      done();
    });

    // 验证个人简介输入区域存在
    it('Should_display_intro_textarea', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('个人简介'));
      done();
    });

    // 返回上一页
    it('Should_return_to_setup_page', 0, async (done: () => void) => {
      await driver.pressBack();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('设置', MatchPattern.CONTAINS));
      done();
    });
  });
}
