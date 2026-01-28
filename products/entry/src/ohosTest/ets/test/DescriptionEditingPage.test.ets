import { describe, it, expect, beforeAll } from '@ohos/hypium';
import { Driver, ON, Component, abilityDelegatorRegistry, MatchPattern } from '@kit.TestKit';
import { Want, UIAbility } from '@kit.AbilityKit';

const delegator = abilityDelegatorRegistry.getAbilityDelegator();

export default function descriptionEditingPageUITest() {
  describe('DescriptionEditingPage_UI_Test', () => {
    let driver: Driver;

    beforeAll(async () => {
      driver = await Driver.create();
    });

    // 1. 拉起应用，验证 EntryAbility 启动成功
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

    // 2. 点击底部导航栏"简历"标签，验证导航成功
    it('Should_navigate_to_resume_tab', 0, async (done: () => void) => {
      const resumeTab = await driver.waitForComponent(ON.text('简历', MatchPattern.CONTAINS), 1000);
      await resumeTab.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('自我评价', MatchPattern.CONTAINS));
      done();
    });

    // 3. 在简历页面中找到"自我评价"区域并点击，进入文本编辑页面
    it('Should_navigate_to_self_evaluation_editing_page', 0, async (done: () => void) => {
      const scrollContainer = await driver.waitForComponent(ON.type('Scroll'), 1000);
      const selfEvalSection = await scrollContainer.scrollSearch(ON.text('自我评价', MatchPattern.CONTAINS));
      await driver.delayMs(500);
      // 找到"编辑"按钮并点击
      const editButton = await driver.waitForComponent(ON.text('编辑', MatchPattern.CONTAINS), 1000);
      await driver.assertComponentExist(ON.text('编辑', MatchPattern.CONTAINS))
      await editButton.click();
      await driver.delayMs(500);
      done();
    });

    // 4. 验证页面存在TextArea文本输入框，placeholder为"请编辑自我评价"
    it('Should_display_textarea_with_placeholder', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.hint('请编辑自我评价'));
      done();
    });

    // 5. 验证页面底部显示字符计数器（包含"/1000"）
    it('Should_display_character_counter', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('/1000', MatchPattern.CONTAINS));
      done();
    });

    // 6. 验证存在"保存"按钮
    it('Should_display_save_button', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('保存'));
      done();
    });

    // 7. 在TextArea中输入文本"这是测试自我评价内容"，验证输入成功
    it('Should_input_text_into_textarea', 0, async (done: () => void) => {
      const textarea = await driver.waitForComponent(ON.hint('请编辑自我评价'), 1000);
      await textarea.inputText('这是测试自我评价内容');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.hint('请编辑自我评价'));
      done();
    });

    // 8. 验证字符计数器更新（包含输入的字符数）
    it('Should_update_character_counter_after_input', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('10', MatchPattern.CONTAINS));
      done();
    });

    // 9. 点击"保存"按钮，验证页面返回到简历页面
    it('Should_return_to_resume_page_when_save_clicked', 0, async (done: () => void) => {
      const saveButton = await driver.waitForComponent(ON.text('保存'), 1000);
      await saveButton.click();
      await driver.delayMs(500);
      // 验证返回到简历页面（通过检查"自我评价"文字）
      await driver.assertComponentExist(ON.text('自我评价', MatchPattern.CONTAINS));
      done();
    });

    // 10. 再次点击"自我评价"区域进入编辑页面
    it('Should_navigate_to_editing_page_again', 0, async (done: () => void) => {
      const scrollContainer = await driver.waitForComponent(ON.type('Scroll'), 1000);
      await scrollContainer.scrollSearch(ON.text('自我评价', MatchPattern.CONTAINS));
      await driver.delayMs(500);
      const editButton = await driver.waitForComponent(ON.text('编辑', MatchPattern.CONTAINS), 1000);
      await editButton.click();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.hint('请编辑自我评价'));
      done();
    });

    // 11. 验证TextArea中显示之前保存的内容
    it('Should_display_saved_content_in_textarea', 0, async (done: () => void) => {
      const textarea = await driver.waitForComponent(ON.hint('请编辑自我评价'), 1000);
      const textContent = await textarea.getText();
      expect(textContent).assertEqual('这是测试自我评价内容');
      done();
    });

    // 12. 修改文本为"修改后的内容"，不点击保存，直接点击返回按钮
    it('Should_modify_text_and_click_back_button', 0, async (done: () => void) => {
      const textarea = await driver.waitForComponent(ON.hint('请编辑自我评价'), 1000);
      // 清空并输入新内容
      await textarea.clearText();
      await driver.delayMs(300);
      await textarea.inputText('修改后的内容');
      await driver.delayMs(500);
      await driver.pressBack();
      await driver.delayMs(500);
      // 点击返回按钮（通过CommonHeader的返回按钮）
      await driver.pressBack();
      await driver.delayMs(500);
      await driver.assertComponentExist(ON.text('确认', MatchPattern.CONTAINS));
      done();
    });

    // 13. 验证弹出"未保存更改"对话框
    it('Should_display_unsaved_changes_dialog', 0, async (done: () => void) => {
      await driver.assertComponentExist(ON.text('取消', MatchPattern.CONTAINS));
      done();
    });

    // 14. 点击对话框中的"取消"按钮，验证留在编辑页面
    it('Should_stay_on_editing_page_when_cancel_clicked', 0, async (done: () => void) => {
      const cancelButton = await driver.waitForComponent(ON.text('取消', MatchPattern.CONTAINS), 1000);
      await cancelButton.click();
      await driver.delayMs(500);
      // 验证仍在编辑页面（TextArea可见）
      await driver.assertComponentExist(ON.hint('请编辑自我评价'));
      done();
    });

    // 15. 再次点击返回按钮，在对话框中点击"确认"按钮，验证返回简历页面
    it('Should_return_to_resume_page_when_confirm_clicked', 0, async (done: () => void) => {
      await driver.pressBack();
      await driver.delayMs(500);
      const confirmButton = await driver.waitForComponent(ON.text('确认', MatchPattern.CONTAINS), 1000);
      await confirmButton.click();
      await driver.delayMs(500);
      // 验证返回到简历页面
      await driver.assertComponentExist(ON.text('自我评价', MatchPattern.CONTAINS));
      done();
    });
  });
}
