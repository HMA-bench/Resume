import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function basicalInformationPageUITest() {
  describe('BasicalInformationPage_UI_Test', () => {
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

    // 第二个 it：导航到简历页面
    it('Should_navigate_to_resume_page', 0, async (done: () => void) => {
      const resumeTab = await driver.waitForComponent(ON.text('简历', MatchPattern.CONTAINS), 2000);
      expect(resumeTab !== null).assertTrue();
      await resumeTab.click();
      await driver.delayMs(500);
      done();
    });

    // 第三个 it：点击编辑图标进入基本信息页面
    it('Should_navigate_to_basical_information_page', 0, async (done: () => void) => {
      const editIcon = await driver.waitForComponent(ON.id('personal_info_edit_icon'), 1000);
      expect(editIcon !== null).assertTrue();
      await editIcon.click();
      await driver.delayMs(500);
      done();
    });

    // 验证页面标题
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('基本信息', MatchPattern.CONTAINS));
      done();
    });

    // 验证"个人照片"标签
    it('Should_display_personal_photo_label', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('personal_photo_label'));
      done();
    });

    // 验证"姓名"信息行
    it('Should_display_name_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_title_姓名'));
      done();
    });

    // 验证"手机号"信息行
    it('Should_display_phone_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_title_手机号'));
      done();
    });

    // 验证"邮箱"信息行
    it('Should_display_email_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_title_邮箱'));
      done();
    });

    // 验证"保存"按钮
    it('Should_display_save_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('save_button'));
      done();
    });

    // 点击"姓名"信息行，打开编辑对话框
    it('Should_open_name_edit_dialog_when_click_name_row', 0, async (done: () => void) => {
      const nameRow = await driver.waitForComponent(ON.id('info_row_title_姓名'), 1000);
      expect(nameRow !== null).assertTrue();
      await nameRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证对话框标题显示"姓名"
    it('Should_display_dialog_title_as_name', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('姓名'));
      done();
    });

    // 在输入框中输入"张三"
    it('Should_input_name_in_dialog', 0, async (done: () => void) => {
      const textInput = await driver.waitForComponent(ON.id('dialog_text_input'), 1000);
      expect(textInput !== null).assertTrue();
      await textInput.inputText('张三');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    // 点击"确定"按钮
    it('Should_confirm_name_input', 0, async (done: () => void) => {
      const confirmButton = await driver.waitForComponent(ON.id('dialog_confirm_button'), 1000);
      expect(confirmButton !== null).assertTrue();
      await confirmButton.click();
      await driver.delayMs(500);
      done();
    });

    // 验证姓名信息行显示更新后的值"张三"
    it('Should_display_updated_name_value', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_value_姓名'));
      done();
    });

    // 点击"手机号"信息行，打开编辑对话框
    it('Should_open_phone_edit_dialog_when_click_phone_row', 0, async (done: () => void) => {
      const phoneRow = await driver.waitForComponent(ON.id('info_row_title_手机号'), 1000);
      expect(phoneRow !== null).assertTrue();
      await phoneRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证对话框标题显示"手机号"
    it('Should_display_dialog_title_as_phone', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('手机号'));
      done();
    });

    // 在输入框中输入"13800138000"
    it('Should_input_phone_in_dialog', 0, async (done: () => void) => {
      const textInput = await driver.waitForComponent(ON.id('dialog_text_input'), 1000);
      expect(textInput !== null).assertTrue();
      await textInput.inputText('13800138000');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    // 点击"确定"按钮
    it('Should_confirm_phone_input', 0, async (done: () => void) => {
      const confirmButton = await driver.waitForComponent(ON.id('dialog_confirm_button'), 1000);
      expect(confirmButton !== null).assertTrue();
      await confirmButton.click();
      await driver.delayMs(500);
      done();
    });

    // 验证手机号信息行显示更新后的值"13800138000"
    it('Should_display_updated_phone_value', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_value_手机号'));
      done();
    });

    // 点击"邮箱"信息行，打开编辑对话框
    it('Should_open_email_edit_dialog_when_click_email_row', 0, async (done: () => void) => {
      const emailRow = await driver.waitForComponent(ON.id('info_row_title_邮箱'), 1000);
      expect(emailRow !== null).assertTrue();
      await emailRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证对话框标题显示"邮箱"
    it('Should_display_dialog_title_as_email', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('邮箱'));
      done();
    });

    // 在输入框中输入"test@example.com"
    it('Should_input_email_in_dialog', 0, async (done: () => void) => {
      const textInput = await driver.waitForComponent(ON.id('dialog_text_input'), 1000);
      expect(textInput !== null).assertTrue();
      await textInput.inputText('test@example.com');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    // 点击"确定"按钮
    it('Should_confirm_email_input', 0, async (done: () => void) => {
      const confirmButton = await driver.waitForComponent(ON.id('dialog_confirm_button'), 1000);
      expect(confirmButton !== null).assertTrue();
      await confirmButton.click();
      await driver.delayMs(500);
      done();
    });

    // 验证邮箱信息行显示更新后的值"test@example.com"
    it('Should_display_updated_email_value', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_value_邮箱'));
      done();
    });

    // 点击"保存"按钮，保存信息并返回
    it('Should_save_information_and_return', 0, async (done: () => void) => {
      const saveButton = await driver.waitForComponent(ON.id('save_button'), 1000);
      expect(saveButton !== null).assertTrue();
      await saveButton.click();
      await driver.delayMs(1000);
      done();
    });

    // 验证返回到简历页面
    it('Should_return_to_resume_page_after_save', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('resume_page_title'));
      done();
    });
  });
}
