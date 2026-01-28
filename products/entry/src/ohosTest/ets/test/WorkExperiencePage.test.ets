import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function workExperiencePageUITest() {
  describe('WorkExperiencePage_UI_Test', () => {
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

    // 第三个 it：点击工作经历数据条目进入工作经历编辑页面
    // 注意：ExperienceCard 组件中只有日期和箭头区域绑定了 onClick 事件
    // MockData 中有初始数据：startDate='2024.06', endDate='至今'，点击日期区域可进入编辑页面
    it('Should_navigate_to_work_experience_page', 0, async (done: () => void) => {
      // 点击 MockData 中的日期"2024.06-至今"进入编辑页面
      const workExperienceItem = await driver.waitForComponent(ON.text('2024.06-至今', MatchPattern.CONTAINS), 2000);
      expect(workExperienceItem !== null).assertTrue();
      await workExperienceItem.click();
      await driver.delayMs(1500);
      done();
    });

    // 验证页面标题
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('编辑工作经历', MatchPattern.CONTAINS));
      done();
    });

    // 验证"公司名称"信息行
    it('Should_display_company_name_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('公司名称'));
      done();
    });

    // 验证"职位名称"信息行
    it('Should_display_position_name_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('职位名称'));
      done();
    });

    // 验证"所属行业"信息行
    it('Should_display_industry_type_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('所属行业'));
      done();
    });

    // 验证"在职时间"信息行
    it('Should_display_work_duration_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('在职时间'));
      done();
    });

    // 验证"工作经历"信息行
    it('Should_display_work_description_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('工作经历'));
      done();
    });

    // 验证"保存"按钮
    it('Should_display_save_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('保存'));
      done();
    });

    // 点击"公司名称"信息行，打开编辑对话框
    it('Should_open_company_name_edit_dialog', 0, async (done: () => void) => {
      const companyNameRow = await driver.waitForComponent(ON.text('公司名称'), 1000);
      expect(companyNameRow !== null).assertTrue();
      await companyNameRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证对话框标题显示"公司名称"
    it('Should_display_dialog_title_as_company_name', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('公司名称'));
      done();
    });

    // 在输入框中输入公司名称
    it('Should_input_company_name_in_dialog', 0, async (done: () => void) => {
      const textInput = await driver.waitForComponent(ON.id('dialog_text_input'), 1000);
      expect(textInput !== null).assertTrue();
      await textInput.inputText('某某科技有限公司');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      done();
    });

    // 点击"确定"按钮
    it('Should_confirm_company_name_input', 0, async (done: () => void) => {
      const confirmButton = await driver.waitForComponent(ON.id('dialog_confirm_button'), 1000);
      expect(confirmButton !== null).assertTrue();
      await confirmButton.click();
      await driver.delayMs(500);
      done();
    });

    // 验证公司名称信息行显示更新后的值
    it('Should_display_updated_company_name_value', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('某某科技有限公司'));
      done();
    });

    // 点击"职位名称"信息行，打开职位选择页面
    it('Should_open_position_name_edit_dialog', 0, async (done: () => void) => {
      const positionNameRow = await driver.waitForComponent(ON.text('职位名称'), 1000);
      expect(positionNameRow !== null).assertTrue();
      await positionNameRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证职位选择页面存在
    it('Should_display_position_select_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('职位', MatchPattern.CONTAINS));
      done();
    });

    // 点击"保存"按钮
    it('Should_save_work_experience_and_return', 0, async (done: () => void) => {

      // 返回到工作经历页面
      await driver.pressBack();
      await driver.delayMs(500);

      const saveButton = await driver.waitForComponent(ON.text('保存'), 1000);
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
