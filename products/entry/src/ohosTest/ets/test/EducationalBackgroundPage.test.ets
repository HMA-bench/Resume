import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function educationalBackgroundPageUITest() {
  describe('EducationalBackgroundPage_UI_Test', () => {
    let driver: Driver;
    let scrollComponent: Component | null = null;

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

    // 第三个 it：获取 Scroll 组件并缓存
    it('Should_get_scroll_component', 0, async (done: () => void) => {
      scrollComponent = await driver.waitForComponent(ON.id('resume_scroll'), 2000);
      expect(scrollComponent !== null).assertTrue();
      done();
    });

    // 第四个 it：点击教育背景数据条目进入教育背景编辑页面
    // 注意：EducationCard 组件中只有日期和箭头区域绑定了 onClick 事件
    // 教育背景位于项目经验下方，使用 scrollSearch 在 Scroll 容器中查找确保元素可见
    // MockData 中教育背景的日期为 '2020.09-2024.07'，可唯一定位
    it('Should_navigate_to_educational_background_page', 0, async (done: () => void) => {
      // 使用 scrollSearch 在 Scroll 容器中滚动查找教育背景日期
      const educationItem = await scrollComponent!.scrollSearch(ON.text('2020.09-2024.07', MatchPattern.CONTAINS));
      expect(educationItem !== null).assertTrue();
      await educationItem.click();
      await driver.delayMs(1500);
      done();
    });

    // 验证页面标题（编辑模式，因为 MockData 有初始数据）
    it('Should_display_page_title_when_page_loaded', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('编辑教育背景', MatchPattern.CONTAINS));
      done();
    });

    // 验证"学校名称"信息行
    it('Should_display_school_name_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_title_学校名称'));
      done();
    });

    // 验证"专业名称"信息行
    it('Should_display_major_name_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('专业名称'));
      done();
    });

    // 验证"学历层次"信息行
    it('Should_display_degree_level_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.id('info_row_title_学历层次'));
      done();
    });

    // 验证"在校时间"信息行
    it('Should_display_school_duration_info_row', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('在校时间'));
      done();
    });

    // 验证"保存"按钮
    it('Should_display_save_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('保存'));
      done();
    });

    // 点击"学校名称"信息行，打开编辑对话框，验证对话框标题显示"学校名称"
    it('Should_display_dialog_title_as_school_name', 0, async (done: () => void) => {
      const schoolNameRow = await driver.waitForComponent(ON.text('学校名称'), 1000);
      await schoolNameRow.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('学校名称'));
      done();
    });

    // 验证输入框存在（通过 placeholder 定位）
    it('Should_display_input_field_in_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.hint('请输入学校名称'));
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

    // 点击"学历层次"信息行，打开学历选择对话框，验证学历选项
    it('Should_display_degree_options_in_dialog', 0, async (done: () => void) => {
      const degreeRow = await driver.waitForComponent(ON.text('学历层次'), 1000);
      await degreeRow.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('本科'));
      done();
    });

    // 点击学历选择对话框的"取消"按钮，关闭对话框
    it('Should_close_degree_dialog_when_cancel_button_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.text('取消'), 1000);
      expect(cancelButton !== null).assertTrue();
      await cancelButton.click();
      await driver.delayMs(500);
      done();
    });

    // 点击在校时间的开始时间部分，打开时间选择对话框，验证标题显示"入学时间"
    // MockData 中开始时间为 '2020.09'，页面显示具体时间值而非占位符
    it('Should_display_start_date_picker_title', 0, async (done: () => void) => {
      const startDateField = await driver.waitForComponent(ON.text('2020.09'), 1000);
      await startDateField.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('入学时间'));
      done();
    });

    // 点击时间选择对话框的"取消"按钮，关闭对话框
    it('Should_close_date_picker_when_cancel_button_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.text('取消'), 1000);
      expect(cancelButton !== null).assertTrue();
      await cancelButton.click();
      await driver.delayMs(500);
      done();
    });
  });
}
