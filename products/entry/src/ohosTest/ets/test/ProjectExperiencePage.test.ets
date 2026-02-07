import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function projectExperiencePageUITest() {
  describe('ProjectExperiencePage_UI_Test', () => {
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

    // 第三个 it：点击项目经验数据条目进入项目经验编辑页面
    // 注意：ExperienceCard 组件中只有日期和箭头区域绑定了 onClick 事件
    // MockData 中项目经验的日期为 '2024.01-至今'，与工作经历的 '2024.06-至今' 不同，可唯一定位
    it('Should_navigate_to_project_experience_page', 0, async (done: () => void) => {
      // 通过"工作经历"标题获取边界，基于其位置动态计算滑动坐标，确保项目经验区域可见
      const workSection = await driver.waitForComponent(ON.text('工作经历'), 2000);
      const bounds = await workSection.getBounds();
      const center = await workSection.getBoundsCenter();
      const centerX = center.x; // 有可能时小数
      await driver.fling({ x: centerX, y: bounds.bottom + 300 }, { x: centerX, y: bounds.top }, 5, 500);
      await driver.delayMs(500);
      // 点击项目经验的日期"2024.01-至今"进入编辑页面
      const projectExperienceItem = await driver.waitForComponent(ON.text('2024.01-至今', MatchPattern.CONTAINS), 2000);
      expect(projectExperienceItem !== null).assertTrue();
      await projectExperienceItem.click();
      await driver.delayMs(1500);
      done();
    });

    // 验证页面标题（编辑模式，因为 MockData 有初始数据）
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('编辑项目经验', MatchPattern.CONTAINS));
      done();
    });

    // 验证"项目名称"信息行
    it('Should_display_project_name_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('项目名称'));
      done();
    });

    // 验证"担任角色"信息行
    it('Should_display_role_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('担任角色'));
      done();
    });

    // 验证"项目时间"信息行
    it('Should_display_project_duration_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('项目时间'));
      done();
    });

    // 验证"项目描述"信息行
    it('Should_display_project_description_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('项目描述'));
      done();
    });

    // 验证"保存"按钮
    it('Should_display_save_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('保存'));
      done();
    });

    // 点击"项目名称"信息行，打开编辑对话框
    it('Should_open_project_name_edit_dialog', 0, async (done: () => void) => {
      const projectNameRow = await driver.waitForComponent(ON.text('项目名称'), 1000);
      expect(projectNameRow !== null).assertTrue();
      await projectNameRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证对话框标题显示"项目名称"
    it('Should_display_dialog_title_as_project_name', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('项目名称'));
      done();
    });

    // 验证输入框存在（通过 placeholder 定位）
    it('Should_display_input_field_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.hint('请输入项目名称'));
      done();
    });

    // 点击对话框的"取消"按钮，关闭对话框
    it('Should_close_dialog_when_cancel_button_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.text('取消'), 1000);
      expect(cancelButton !== null).assertTrue();
      await cancelButton.click();
      await driver.delayMs(500);
      done();
    });

    // 点击"担任角色"信息行，进入角色选择页面
    it('Should_navigate_to_role_selection_page', 0, async (done: () => void) => {
      const roleRow = await driver.waitForComponent(ON.text('担任角色'), 1000);
      expect(roleRow !== null).assertTrue();
      await roleRow.click();
      await driver.delayMs(500);
      done();
    });

    // 验证进入角色选择页面（通过页面标题"项目角色"验证）
    it('Should_display_role_selection_page_title', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('项目角色'));
      done();
    });

    // 点击项目时间的开始时间部分，打开时间选择对话框
    // MockData 中开始时间为 '2024.01'，页面显示具体时间值而非占位符
    it('Should_open_start_date_picker_dialog', 0, async (done: () => void) => {

      // 返回到项目经验页面
      await driver.pressBack();
      await driver.delayMs(500);

      const startDateField = await driver.waitForComponent(ON.text('2024.01'), 1000);
      expect(startDateField !== null).assertTrue();
      await startDateField.click();
      await driver.delayMs(500);
      done();
    });

    // 验证时间选择对话框标题显示"开始时间"
    it('Should_display_start_date_picker_title', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('开始时间'));
      done();
    });

    // 点击对话框的"取消"按钮，关闭对话框
    it('Should_close_date_picker_when_cancel_button_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.text('取消'), 1000);
      expect(cancelButton !== null).assertTrue();
      await cancelButton.click();
      await driver.delayMs(500);
      done();
    });
  });
}
