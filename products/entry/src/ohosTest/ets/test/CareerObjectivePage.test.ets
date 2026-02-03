import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function careerObjectivePageUITest() {
  describe('CareerObjectivePage_UI_Test', () => {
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

    // 第三个 it：点击求职意向数据条目进入求职意向编辑页面
    // 注意："求职意向"只是标题文本无点击事件，需要点击具体的数据条目
    // MockData 中有初始数据：position='意向职位', salary='15-20K'，点击条目中的薪资可进入编辑页面
    it('Should_navigate_to_career_objective_page', 0, async (done: () => void) => {
      // 点击 MockData 中的薪资"15-20K"进入编辑页面
      const careerObjectiveItem = await driver.waitForComponent(ON.text('15-20K'), 2000);
      expect(careerObjectiveItem !== null).assertTrue();
      await careerObjectiveItem.click();
      await driver.delayMs(1500);
      done();
    });

    // 验证"意向职位"信息行
    it('Should_display_position_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('意向职位'));
      done();
    });

    // 验证页面标题（编辑模式，因为 MockData 有初始数据）
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('编辑求职意向', MatchPattern.CONTAINS));
      done();
    });

    // 验证"工作城市"信息行
    it('Should_display_city_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('工作城市'));
      done();
    });

    // 验证"行业类型"信息行
    it('Should_display_industry_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('行业类型'));
      done();
    });

    // 验证"期望薪资"信息行
    it('Should_display_salary_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('期望薪资'));
      done();
    });

    // 验证"保存"按钮
    it('Should_display_save_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('保存'));
      done();
    });

    // 点击"意向职位"信息行，进入职位选择页面
    it('Should_open_position_select_when_click_position_row', 0, async (done: () => void) => {
      const positionRow = await driver.waitForComponent(ON.text('意向职位'), 1000);
      expect(positionRow !== null).assertTrue();
      await positionRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证职位选择页面标题
    it('Should_display_position_select_page_title', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('意向职位', MatchPattern.CONTAINS));
      done();
    });

    // 点击"行业类型"信息行，进入行业选择页面
    it('Should_open_industry_select_when_click_industry_row', 0, async (done: () => void) => {

      // 返回到求职意向页面
      await driver.pressBack();
      await driver.delayMs(500);

      const industryRow = await driver.waitForComponent(ON.text('行业类型'), 1000);
      expect(industryRow !== null).assertTrue();
      await industryRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证行业选择页面存在
    it('Should_display_industry_select_page', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('行业', MatchPattern.CONTAINS));
      done();
    });

    // 点击"期望薪资"信息行，打开薪资选择对话框
    it('Should_open_salary_picker_when_click_salary_row', 0, async (done: () => void) => {

      // 返回到求职意向页面
      await driver.pressBack();
      await driver.delayMs(500);

      const salaryRow = await driver.waitForComponent(ON.text('期望薪资'), 1000);
      expect(salaryRow !== null).assertTrue();
      await salaryRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证薪资选择对话框存在
    it('Should_display_salary_picker_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('确定'));
      done();
    });

    // 关闭薪资选择对话框
    it('Should_close_salary_picker_dialog', 0, async (done: () => void) => {
      const confirmButton = await driver.waitForComponent(ON.text('确定'), 1000);
      expect(confirmButton !== null).assertTrue();
      await confirmButton.click();
      await driver.delayMs(500);
      done();
    });

    // 编辑模式下验证"删除"按钮存在
    it('Should_display_delete_button_in_edit_mode', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('删除'));
      done();
    });

    // 点击"保存"按钮保存数据并返回简历页面
    it('Should_save_and_return_when_click_save_button', 0, async (done: () => void) => {
      const saveButton = await driver.waitForComponent(ON.text('保存'), 1000);
      expect(saveButton !== null).assertTrue();
      await saveButton.click();
      done();
    });

    it('Should_return_to_resume_page', 0, async (done: () => void) => {
      await driver.delayMs(500);
      // 验证已返回简历页面（简历页面有"求职意向"标题）
      await driver.assertComponentExist(ON.text('求职意向'));
      done();
    });
  });
}
