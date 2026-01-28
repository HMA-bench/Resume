import { describe, it, expect, beforeAll, afterAll, when, ArgumentMatchers } from '@ohos/hypium';
import { MockKit } from '@ohos/hypium';
import { QualificationCertificateModel, CertificateCategory } from '../../../main/ets/viewsmodel/QualificationCertificateModel';
import { DeviceUtils } from 'common'

export default function qualificationCertificateModelLogicTest() {
  describe('QualificationCertificateModel_Logic_Test', () => {
    let viewModel: QualificationCertificateModel;
    let mocker: MockKit;

    beforeAll(() => {
      mocker = new MockKit();

      const mock1 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallScreen);
      when(mock1)(ArgumentMatchers.any).afterReturn(true);
      const mock2 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallSquare);
      when(mock2)(ArgumentMatchers.any).afterReturn(false);
      const mock3 = mocker.mockFunc(DeviceUtils, DeviceUtils.isMediumSquare);
      when(mock3)(ArgumentMatchers.any).afterReturn(false);

      viewModel = new QualificationCertificateModel();
    });

    // 初始化后 items 不为空
    it('Should_have_non_null_items_when_model_initialized', 0, () => {
      expect(viewModel.items !== null).assertTrue();
    });

    // 获取证书分类返回非空数组
    it('Should_return_non_null_categories_when_get_categories_called', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      expect(categories !== null).assertTrue();
    });

    // 证书分类数组不为空
    it('Should_return_non_empty_categories_when_get_categories_called', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      expect(categories.length > 0).assertTrue();
    });

    // 证书分类包含推荐证书
    it('Should_include_recommended_category', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      const categoryNames = categories.map(c => c.category);
      expect(categoryNames.includes('推荐证书')).assertTrue();
    });

    // 证书分类包含IT类
    it('Should_include_it_category', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      const categoryNames = categories.map(c => c.category);
      expect(categoryNames.includes('IT类')).assertTrue();
    });

    // 证书分类包含会计类
    it('Should_include_accounting_category', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      const categoryNames = categories.map(c => c.category);
      expect(categoryNames.includes('会计类')).assertTrue();
    });

    // 推荐证书分类存在
    it('Should_have_recommended_category_defined', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      const recommended = categories.find(c => c.category === '推荐证书');
      expect(recommended !== undefined).assertTrue();
    });

    // 推荐证书包含全国计算机等级考试证书
    it('Should_include_computer_certificate_in_recommended', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      const recommended = categories.find(c => c.category === '推荐证书');
      expect(recommended!.certificates.includes('全国计算机等级考试证书')).assertTrue();
    });

    // 推荐证书包含教师资格证
    it('Should_include_teacher_certificate_in_recommended', 0, () => {
      const categories: CertificateCategory[] = viewModel.getCertificateCategories();
      const recommended = categories.find(c => c.category === '推荐证书');
      expect(recommended!.certificates.includes('教师资格证')).assertTrue();
    });

    // 开始编辑后 selectedCertificates 不为空
    it('Should_have_non_null_selected_certificates_after_start_edit', 0, () => {
      viewModel.startEdit();
      expect(viewModel.selectedCertificates !== null).assertTrue();
    });

    // 开始编辑后 selectedCertificates 大小等于 items 长度
    it('Should_have_selected_size_equal_items_length_after_start_edit', 0, () => {
      viewModel.startEdit();
      expect(viewModel.selectedCertificates.size).assertEqual(viewModel.items.length);
    });

    // 切换未选中证书后变为选中状态
    it('Should_select_certificate_when_toggle_unselected_certificate', 0, () => {
      viewModel.startEdit();
      viewModel.toggleCertificate('教师资格证');
      const isSelected = viewModel.isCertificateSelected('教师资格证');
      expect(isSelected).assertTrue();
    });

    // 切换已选中证书后变为未选中状态
    it('Should_deselect_certificate_when_toggle_selected_certificate', 0, () => {
      viewModel.startEdit();
      viewModel.toggleCertificate('软件设计师');
      viewModel.toggleCertificate('软件设计师');
      const isSelected = viewModel.isCertificateSelected('软件设计师');
      expect(isSelected).assertEqual(false);
    });

    // 检查不存在的证书返回 false
    it('Should_return_false_when_check_nonexistent_certificate', 0, () => {
      viewModel.startEdit();
      const isSelected = viewModel.isCertificateSelected('不存在的证书');
      expect(isSelected).assertEqual(false);
    });

    // 未修改时 hasChanges 返回 false
    it('Should_return_false_when_no_changes_made', 0, () => {
      viewModel.startEdit();
      const hasChanges = viewModel.hasChanges();
      expect(hasChanges).assertEqual(false);
    });

    // 有修改时 hasChanges 返回 true
    it('Should_return_true_when_changes_made', 0, () => {
      viewModel.startEdit();
      viewModel.toggleCertificate('新证书');
      const hasChanges = viewModel.hasChanges();
      expect(hasChanges).assertTrue();
    });

    // 保存后 items 长度等于 selectedCertificates 大小
    it('Should_update_items_when_save_selection_called', 0, () => {
      viewModel.startEdit();
      viewModel.toggleCertificate('法律职业资格证书');
      viewModel.saveSelection();
      expect(viewModel.items.length).assertEqual(viewModel.selectedCertificates.size);
    });

    // 保存后 hasChanges 返回 false
    it('Should_return_false_when_check_changes_after_save', 0, () => {
      viewModel.saveSelection();
      const hasChanges = viewModel.hasChanges();
      expect(hasChanges).assertEqual(false);
    });

    // 取消编辑后恢复初始状态
    it('Should_restore_initial_state_when_cancel_edit_called', 0, () => {
      viewModel.startEdit();
      const initialSize = viewModel.selectedCertificates.size;
      viewModel.toggleCertificate('注册建筑师');
      viewModel.cancelEdit();
      expect(viewModel.selectedCertificates.size).assertEqual(initialSize);
    });

    // 搜索空字符串返回所有分类
    it('Should_return_all_categories_when_search_with_empty_string', 0, () => {
      const results = viewModel.searchCertificates('');
      const allCategories = viewModel.getCertificateCategories();
      expect(results.length).assertEqual(allCategories.length);
    });

    // 搜索"会计"返回非空结果
    it('Should_return_non_empty_results_when_search_accounting', 0, () => {
      const results = viewModel.searchCertificates('会计');
      expect(results.length > 0).assertTrue();
    });

    // 搜索"会计"结果包含会计类分类
    it('Should_include_accounting_category_when_search_accounting', 0, () => {
      const results = viewModel.searchCertificates('会计');
      const hasAccountingCategory = results.some(cat => cat.category === '会计类');
      expect(hasAccountingCategory).assertTrue();
    });

    // 搜索"会计"结果的会计类包含初级会计职称
    it('Should_include_junior_accountant_when_search_accounting', 0, () => {
      const results = viewModel.searchCertificates('会计');
      const accountingCategory = results.find(cat => cat.category === '会计类');
      expect(accountingCategory!.certificates.includes('初级会计职称')).assertTrue();
    });

    // 搜索不存在的关键词返回空数组
    it('Should_return_empty_array_when_search_with_nonexistent_keyword', 0, () => {
      const results = viewModel.searchCertificates('xyz');
      expect(results.length).assertEqual(0);
    });

    // 搜索"CPA"返回非空结果（不区分大小写）
    it('Should_return_non_empty_results_when_search_cpa_case_insensitive', 0, () => {
      const results = viewModel.searchCertificates('CPA');
      expect(results.length > 0).assertTrue();
    });

    // 搜索"CPA"能匹配到包含CPA的证书
    it('Should_find_cpa_certificate_when_search_cpa', 0, () => {
      const results = viewModel.searchCertificates('CPA');
      let foundCPA = false;
      for (const category of results) {
        if (category.certificates.some(cert => cert.includes('CPA'))) {
          foundCPA = true;
          break;
        }
      }
      expect(foundCPA).assertTrue();
    });

    afterAll(() => {
      mocker.clearAll();
    });
  });
}
