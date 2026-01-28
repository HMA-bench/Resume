import { describe, it, expect, beforeAll, afterAll, when, ArgumentMatchers } from '@ohos/hypium';
import { MockKit } from '@ohos/hypium';
import { SelfEvaluationModel } from '../../../main/ets/viewsmodel/SelfEvaluationModel';
import { DeviceUtils } from 'common'

export default function selfEvaluationModelLogicTest() {
  describe('SelfEvaluationModel_Logic_Test', () => {
    let viewModel: SelfEvaluationModel;
    let mocker: MockKit;

    beforeAll(() => {
      mocker = new MockKit();

      // 关键：先 Mock DeviceUtils，再访问 ViewModel 实例
      const mock1 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallScreen);
      when(mock1)(ArgumentMatchers.any).afterReturn(true);
      const mock2 = mocker.mockFunc(DeviceUtils, DeviceUtils.isSmallSquare);
      when(mock2)(ArgumentMatchers.any).afterReturn(false);
      const mock3 = mocker.mockFunc(DeviceUtils, DeviceUtils.isMediumSquare);
      when(mock3)(ArgumentMatchers.any).afterReturn(false);

      viewModel = SelfEvaluationModel.instance;
    });

    // 1. 获取实例，验证实例不为null
    it('Should_have_non_null_instance_when_initialized', 0, () => {
      expect(viewModel !== null).assertTrue();
    });

    // 2. 验证 content 属性不为null
    it('Should_have_non_null_content_when_initialized', 0, () => {
      expect(viewModel.content !== null).assertTrue();
    });

    // 3. 调用 setContent，验证 content 更新
    it('Should_update_content_when_set_new_content', 0, () => {
      viewModel.setContent('新的自我评价内容');
      expect(viewModel.content).assertEqual('新的自我评价内容');
    });

    // 4. 再次调用 setContent，验证 content 再次更新
    it('Should_update_content_again_when_set_another_content', 0, () => {
      viewModel.setContent('另一个评价');
      expect(viewModel.content).assertEqual('另一个评价');
    });

    // 5. 调用 setContent 设置空字符串，验证 content 更新为空
    it('Should_accept_empty_string_when_set_content', 0, () => {
      viewModel.setContent('');
      expect(viewModel.content).assertEqual('');
    });

    // 6. 验证单例模式，多次调用返回同一实例
    it('Should_return_same_instance_when_get_instance_multiple_times', 0, () => {
      const instance1 = SelfEvaluationModel.instance;
      const instance2 = SelfEvaluationModel.instance;
      expect(instance1 === instance2).assertTrue();
    });

    afterAll(() => {
      mocker.clearAll();
    });
  });
}
