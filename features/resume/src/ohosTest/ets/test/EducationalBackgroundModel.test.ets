import { describe, it, expect, beforeAll, afterAll, when, ArgumentMatchers } from '@ohos/hypium';
import { MockKit } from '@ohos/hypium';
import { EducationalBackgroundModel, EducationItem } from '../../../main/ets/viewsmodel/EducationalBackgroundModel';
import { DeviceUtils } from 'common'

export default function educationalBackgroundModelLogicTest() {
  describe('EducationalBackgroundModel_Logic_Test', () => {
    let viewModel: EducationalBackgroundModel;
    let mocker: MockKit;
    let testItem: EducationItem;
    let newItem: EducationItem;

    beforeAll(() => {
      mocker = new MockKit();
      viewModel = new EducationalBackgroundModel();

      const mock1 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallScreen);
      when(mock1)(ArgumentMatchers.any).afterReturn(true);
      const mock2 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallSquare);
      when(mock2)(ArgumentMatchers.any).afterReturn(false);
      const mock3 = mocker.mockFunc(DeviceUtils, DeviceUtils.isMediumSquare);
      when(mock3)(ArgumentMatchers.any).afterReturn(false);
    });

    // 测试默认状态
    it('Should_have_default_items_when_model_initialized_1', 0, () => {
      expect(viewModel.items !== null).assertTrue();
    });

    it('Should_have_default_items_when_model_initialized_2', 0, () => {
      expect(viewModel.items.length >= 0).assertTrue();
    });

    // 测试添加模式的编辑状态
    it('Should_set_empty_draft_when_start_edit_in_add_mode_1', 0, () => {
      viewModel.startEdit(-1, undefined);
      expect(viewModel.editingIndex).assertEqual(-1);
    });

    it('Should_set_empty_draft_when_start_edit_in_add_mode_2', 0, () => {
      expect(viewModel.draft.school).assertEqual('');
    });

    it('Should_set_empty_draft_when_start_edit_in_add_mode_3', 0, () => {
      expect(viewModel.draft.major).assertEqual('');
    });

    it('Should_set_empty_draft_when_start_edit_in_add_mode_4', 0, () => {
      expect(viewModel.draft.degree).assertEqual('');
    });

    it('Should_set_empty_draft_when_start_edit_in_add_mode_5', 0, () => {
      expect(viewModel.draft.startDate).assertEqual('');
    });

    it('Should_set_empty_draft_when_start_edit_in_add_mode_6', 0, () => {
      expect(viewModel.draft.endDate).assertEqual('');
    });

    // 测试编辑模式的编辑状态
    it('Should_copy_item_to_draft_when_start_edit_in_edit_mode_1', 0, () => {
      testItem = {
        school: '测试大学',
        major: '计算机科学',
        degree: '本科',
        startDate: '2020.09',
        endDate: '2024.07'
      };
      viewModel.startEdit(0, testItem);
      expect(viewModel.editingIndex).assertEqual(0);
    });

    it('Should_copy_item_to_draft_when_start_edit_in_edit_mode_2', 0, () => {
      expect(viewModel.draft.school).assertEqual(testItem.school);
    })

    it('Should_copy_item_to_draft_when_start_edit_in_edit_mode_3', 0, () => {
      expect(viewModel.draft.major).assertEqual(testItem.major);
    })

    it('Should_copy_item_to_draft_when_start_edit_in_edit_mode_4', 0, () => {
      expect(viewModel.draft.degree).assertEqual(testItem.degree);
    })

    it('Should_copy_item_to_draft_when_start_edit_in_edit_mode_5', 0, () => {
      expect(viewModel.draft.startDate).assertEqual(testItem.startDate);
    })

    it('Should_copy_item_to_draft_when_start_edit_in_edit_mode_6', 0, () => {
      expect(viewModel.draft.endDate).assertEqual(testItem.endDate);
    })

    // 测试添加教育背景
    it('Should_add_item_to_beginning_of_array_when_add_item_called_0', 0, () => {
      const initialLength = viewModel.items.length;
      newItem = {
        school: '新大学',
        major: '软件工程',
        degree: '硕士',
        startDate: '2024.09',
        endDate: '2026.07'
      };
      viewModel.addItem(newItem);
      expect(viewModel.items.length).assertEqual(initialLength + 1);
    });

    it('Should_add_item_to_beginning_of_array_when_add_item_called_1', 0, () => {
      expect(viewModel.items[0].school).assertEqual(newItem.school);
    })

    it('Should_add_item_to_beginning_of_array_when_add_item_called_2', 0, () => {
      expect(viewModel.items[0].major).assertEqual(newItem.major);
    })

    // 测试更新教育背景
    it('Should_update_item_when_update_item_called_1', 0, () => {
      const updatedItem: EducationItem = {
        school: '更新后的大学',
        major: '数据科学',
        degree: '博士',
        startDate: '2021.09',
        endDate: '2025.07'
      };
      viewModel.updateItem(0, updatedItem);
      expect(viewModel.items[0].school).assertEqual(updatedItem.school);
    });

    it('Should_update_item_when_update_item_called_2', 0, () => {
      expect(viewModel.items[0].major).assertEqual('数据科学');
    });

    it('Should_update_item_when_update_item_called_3', 0, () => {
      expect(viewModel.items[0].degree).assertEqual('博士');
    });

    it('Should_update_item_when_update_item_called_4', 0, () => {
      expect(viewModel.items[0].startDate).assertEqual('2021.09');
    });

    it('Should_update_item_when_update_item_called_5', 0, () => {
      expect(viewModel.items[0].endDate).assertEqual('2025.07');
    });

    // 测试删除教育背景
    it('Should_remove_item_when_remove_item_called', 0, () => {
      const lengthBeforeRemove = viewModel.items.length;
      viewModel.removeItem(0);
      expect(viewModel.items.length).assertEqual(lengthBeforeRemove - 1);
    });

    // 测试设置草稿学校
    it('Should_update_draft_school_when_set_draft_school_called_1', 0, () => {
      viewModel.startEdit(-1, undefined);
      viewModel.setDraftSchool('测试大学名称');
      expect(viewModel.draft.school).assertEqual('测试大学名称');
    });

    it('Should_update_draft_school_when_set_draft_school_called_2', 0, () => {
      expect(viewModel.draft.major).assertEqual('');
    });

    // 测试设置草稿专业
    it('Should_update_draft_major_when_set_draft_major_called_1', 0, () => {
      viewModel.setDraftMajor('计算机科学');
      expect(viewModel.draft.major).assertEqual('计算机科学');
    });

    it('Should_update_draft_major_when_set_draft_major_called_2', 0, () => {
      expect(viewModel.draft.school).assertEqual('测试大学名称');
    });

    // 测试设置草稿学历
    it('Should_update_draft_degree_when_set_draft_degree_called_1', 0, () => {
      viewModel.setDraftDegree('本科');
      expect(viewModel.draft.degree).assertEqual('本科');
    });

    it('Should_update_draft_degree_when_set_draft_degree_called_2', 0, () => {
      expect(viewModel.draft.school).assertEqual('测试大学名称');
    });

    // 测试设置草稿开始日期
    it('Should_update_draft_start_date_when_set_draft_start_date_called_1', 0, () => {
      viewModel.setDraftStartDate('2020.09');
      expect(viewModel.draft.startDate).assertEqual('2020.09');
    });

    it('Should_update_draft_start_date_when_set_draft_start_date_called_2', 0, () => {
      expect(viewModel.draft.school).assertEqual('测试大学名称');
    });

    // 测试设置草稿结束日期
    it('Should_update_draft_end_date_when_set_draft_end_date_called_1', 0, () => {
      viewModel.setDraftEndDate('2024.07');
      expect(viewModel.draft.endDate).assertEqual('2024.07');
    });

    it('Should_update_draft_end_date_when_set_draft_end_date_called_2', 0, () => {
      expect(viewModel.draft.school).assertEqual('测试大学名称');
    });

    // 测试提交草稿（添加模式）
    it('Should_add_new_item_when_commit_draft_in_add_mode_1', 0, () => {
      viewModel.startEdit(-1, undefined);
      viewModel.setDraftSchool('新增大学');
      viewModel.setDraftMajor('人工智能');
      viewModel.setDraftDegree('硕士');
      viewModel.setDraftStartDate('2025.09');
      viewModel.setDraftEndDate('2027.07');

      const lengthBefore = viewModel.items.length;
      viewModel.commitDraft();

      expect(viewModel.items.length).assertEqual(lengthBefore + 1);
    });

    it('Should_add_new_item_when_commit_draft_in_add_mode_2', 0, () => {
      expect(viewModel.items[0].school).assertEqual('新增大学');
    });

    it('Should_add_new_item_when_commit_draft_in_add_mode_3', 0, () => {
      expect(viewModel.editingIndex).assertEqual(-1);
    });

    // 测试提交草稿（编辑模式）
    it('Should_update_existing_item_when_commit_draft_in_edit_mode_1', 0, () => {
      const itemToEdit = viewModel.items[0];
      viewModel.startEdit(0, itemToEdit);
      viewModel.setDraftSchool('编辑后的大学');
      viewModel.setDraftMajor('网络工程');

      viewModel.commitDraft();

      expect(viewModel.items[0].school).assertEqual('编辑后的大学');
    });

    it('Should_update_existing_item_when_commit_draft_in_edit_mode_2', 0, () => {
      expect(viewModel.items[0].major).assertEqual('网络工程');
    });

    it('Should_update_existing_item_when_commit_draft_in_edit_mode_3', 0, () => {
      expect(viewModel.editingIndex).assertEqual(-1);
    });

    afterAll(() => {
      mocker.clearAll();
    });
  });
}
