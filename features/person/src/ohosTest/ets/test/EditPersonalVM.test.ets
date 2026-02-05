import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { MockKit, when } from '@ohos/hypium';
import { EditPersonalVM } from '../../../main/ets/viewmodel/EditPersonalVM';
import { FormType } from 'collect_personal_info';

export default function editPersonalVMLogicTest() {
  describe('EditPersonalVM_Logic_Test', () => {
    let vm: EditPersonalVM;
    let mocker: MockKit;

    beforeAll(() => {
      vm = new EditPersonalVM();
      mocker = new MockKit();
    });

    // 测试 list 包含3个 FormGroup
    it('Should_have_three_form_groups_in_list', 0, () => {
      expect(vm.list.length).assertEqual(3);
    });

    // 测试 avatarItem 的 label 配置
    it('Should_configure_avatar_item_label_correctly', 0, () => {
      expect(vm.avatarItem.label).assertEqual('头像');
    });

    // 测试 avatarItem 的 type 配置
    it('Should_configure_avatar_item_type_correctly', 0, () => {
      expect(vm.avatarItem.type).assertEqual(FormType.CHOOSE_AVATAR);
    });

    // 测试 avatarItem 的 onChange 方法更新 avatarItem.value
    it('Should_update_avatar_item_value_when_onChange_called', 0, () => {
      const newAvatar = 'new_avatar_url';
      vm.avatarItem.onChange?.(newAvatar);

      expect(vm.avatarItem.value).assertEqual(newAvatar);
    });

    // 测试 avatarItem 的 onChange 方法更新 userInfo.avatarUrl
    it('Should_update_userInfo_avatarUrl_when_avatar_onChange_called', 0, () => {
      expect(vm.userInfo.avatarUrl).assertEqual('new_avatar_url');
    });

    // 测试 nickNameItem 的 label 配置
    it('Should_configure_nickname_item_label_correctly', 0, () => {
      expect(vm.nickNameItem.label).assertEqual('姓名');
    });

    // 测试 nickNameItem 的 type 配置
    it('Should_configure_nickname_item_type_correctly', 0, () => {
      expect(vm.nickNameItem.type).assertEqual(FormType.TEXT_INPUT);
    });

    // 测试 nickNameItem 的 minLength 配置
    it('Should_configure_nickname_item_minLength_correctly', 0, () => {
      expect(vm.nickNameItem.minLength).assertEqual(2);
    });

    // 测试 nickNameItem 的 maxLength 配置
    it('Should_configure_nickname_item_maxLength_correctly', 0, () => {
      expect(vm.nickNameItem.maxLength).assertEqual(10);
    });

    // 测试 nickNameItem 的 onChange 方法更新 nickNameItem.value
    it('Should_update_nickname_item_value_when_onChange_called', 0, () => {
      const newName = '张三';
      vm.nickNameItem.onChange?.(newName);

      expect(vm.nickNameItem.value).assertEqual(newName);
    });

    // 测试 nickNameItem 的 onChange 方法更新 userInfo.nickName
    it('Should_update_userInfo_nickName_when_nickname_onChange_called', 0, () => {
      expect(vm.userInfo.nickName).assertEqual('张三');
    });

    // 测试 genderItem 的选项数量
    it('Should_have_three_gender_options_count', 0, () => {
      expect(vm.genderItem.selectOptions?.length).assertEqual(3);
    });

    // 测试 genderItem 的第一个选项为"男"
    it('Should_have_male_as_first_gender_option', 0, () => {
      expect(vm.genderItem.selectOptions?.[0].label).assertEqual('男');
    });

    // 测试 genderItem 的第二个选项为"女"
    it('Should_have_female_as_second_gender_option', 0, () => {
      expect(vm.genderItem.selectOptions?.[1].label).assertEqual('女');
    });

    // 测试 genderItem 的第三个选项为"保密"
    it('Should_have_secret_as_third_gender_option', 0, () => {
      expect(vm.genderItem.selectOptions?.[2].label).assertEqual('保密');
    });

    // 测试 genderItem 的 onChange 方法
    it('Should_update_gender_when_onChange_called', 0, () => {
      const genderValue = 0; // 男
      vm.genderItem.onChange?.(genderValue);

      expect(vm.genderItem.value).assertEqual(genderValue);
      // userInfo.gender 通过 GenderTypeToString 转换，这里只验证 genderItem.value 更新
    });

    // 测试 birthItem 的 label 配置
    it('Should_configure_birth_item_label_correctly', 0, () => {
      expect(vm.birthItem.label).assertEqual('出生日期');
    });

    // 测试 birthItem 的 type 配置
    it('Should_configure_birth_item_type_correctly', 0, () => {
      expect(vm.birthItem.type).assertEqual(FormType.DATE_SELECT);
    });

    // 测试 birthItem 的 onChange 方法
    it('Should_update_birth_date_when_onChange_called', 0, () => {
      const newDate = new Date('2000-01-01');
      vm.birthItem.onChange?.(newDate);

      expect((vm.birthItem.value as Date).getTime()).assertEqual(newDate.getTime());
      // userInfo.birthday 通过 TimeUtil.formatToDateString 转换
    });

    // 测试 phoneItem 的 label 配置
    it('Should_configure_phone_item_label_correctly', 0, () => {
      expect(vm.phoneItem.label).assertEqual('手机号码');
    });

    // 测试 phoneItem 的 type 配置
    it('Should_configure_phone_item_type_correctly', 0, () => {
      expect(vm.phoneItem.type).assertEqual(FormType.PHONE_INPUT);
    });

    // 测试 phoneItem 的验证码长度配置
    it('Should_configure_phone_item_codeLength_correctly', 0, () => {
      expect(vm.phoneItem.phoneInfo?.codeLength).assertEqual(6);
    });

    // 测试 phoneItem 的 onChange 方法更新 phoneItem.value
    it('Should_update_phone_item_value_when_onChange_called', 0, () => {
      const newPhone = '13800138000';
      vm.phoneItem.onChange?.(newPhone);

      expect(vm.phoneItem.value).assertEqual(newPhone);
    });

    // 测试 phoneItem 的 onChange 方法更新 userInfo.telephone
    it('Should_update_userInfo_telephone_when_phone_onChange_called', 0, () => {
      expect(vm.userInfo.telephone).assertEqual('13800138000');
    });

    // 测试 emailItem 的 label 配置
    it('Should_configure_email_item_label_correctly', 0, () => {
      expect(vm.emailItem.label).assertEqual('邮箱');
    });

    // 测试 emailItem 的 type 配置
    it('Should_configure_email_item_type_correctly', 0, () => {
      expect(vm.emailItem.type).assertEqual(FormType.EMAIL_INPUT);
    });

    // 测试 emailItem 的 minLength 配置
    it('Should_configure_email_item_minLength_correctly', 0, () => {
      expect(vm.emailItem.minLength).assertEqual(5);
    });

    // 测试 emailItem 的 maxLength 配置
    it('Should_configure_email_item_maxLength_correctly', 0, () => {
      expect(vm.emailItem.maxLength).assertEqual(30);
    });

    // 测试 emailItem 的 onChange 方法更新 emailItem.value
    it('Should_update_email_item_value_when_onChange_called', 0, () => {
      const newEmail = 'test@example.com';
      vm.emailItem.onChange?.(newEmail);

      expect(vm.emailItem.value).assertEqual(newEmail);
    });

    // 测试 emailItem 的 onChange 方法更新 userInfo.email
    it('Should_update_userInfo_email_when_email_onChange_called', 0, () => {
      expect(vm.userInfo.email).assertEqual('test@example.com');
    });

    // 测试 introItem 的 label 配置
    it('Should_configure_intro_item_label_correctly', 0, () => {
      expect(vm.introItem.label).assertEqual('个人简介');
    });

    // 测试 introItem 的 type 配置
    it('Should_configure_intro_item_type_correctly', 0, () => {
      expect(vm.introItem.type).assertEqual(FormType.TEXTAREA);
    });

    // 测试 introItem 的 maxLength 配置
    it('Should_configure_intro_item_maxLength_correctly', 0, () => {
      expect(vm.introItem.maxLength).assertEqual(50);
    });

    // 测试 introItem 的 onChange 方法更新 introItem.value
    it('Should_update_intro_item_value_when_onChange_called', 0, () => {
      const newIntro = '我是一名软件工程师';
      vm.introItem.onChange?.(newIntro);

      expect(vm.introItem.value).assertEqual(newIntro);
    });

    // 测试 introItem 的 onChange 方法更新 userInfo.introDesc
    it('Should_update_userInfo_introDesc_when_intro_onChange_called', 0, () => {
      expect(vm.userInfo.introDesc).assertEqual('我是一名软件工程师');
    });

    afterAll(() => {
      mocker.clearAll();
    });
  });
}
