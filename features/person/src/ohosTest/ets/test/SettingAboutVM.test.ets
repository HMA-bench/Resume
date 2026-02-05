import { describe, it, expect, beforeAll, afterAll } from '@ohos/hypium';
import { MockKit, when } from '@ohos/hypium';
import { SettingAboutVM } from '../../../main/ets/viewmodel/SetUpVM';
import { CacheUtil } from 'common';
import { Driver } from '@kit.TestKit';

export default function settingAboutVMLogicTest() {
  describe('SettingAboutVM_Logic_Test', () => {
    let vm: SettingAboutVM;
    let mocker: MockKit;
    let driver: Driver;

    beforeAll(async () => {
      mocker = new MockKit();
      vm = new SettingAboutVM();
      driver = await Driver.create();
    });

    // 测试缓存大小计算（小于1MB，返回KB）
    it('Should_calculate_cache_size_in_kb_when_cache_less_than_1mb', 0, async () => {
      // Mock CacheUtil.getCache() 返回 1024 字节（1KB）
      const mockGetCache = mocker.mockFunc(CacheUtil, CacheUtil.getCache);
      when(mockGetCache)().afterReturn(Promise.resolve<number>(1024));

      await vm.getClearSize();
      // 等待异步操作完成
      await driver.delayMs(100);

      expect(vm.cacheSize).assertEqual('1.00KB');
    });

    // 测试缓存大小计算（大于1MB，返回MB）
    it('Should_calculate_cache_size_in_mb_when_cache_greater_than_1mb', 0, async () => {
      // Mock CacheUtil.getCache() 返回 2097152 字节（2MB）
      const mockGetCache = mocker.mockFunc(CacheUtil, CacheUtil.getCache);
      when(mockGetCache)().afterReturn(Promise.resolve<number>(2097152));

      await vm.getClearSize();
      // 等待异步操作完成
      await driver.delayMs(100);

      expect(vm.cacheSize).assertEqual('2.00MB');
    });

    // 清除用户信息时重置登录状态
    it('Should_clear_login_status_when_clear_user_info', 0, () => {
      vm.userInfo.isLogin = true;
      vm.userInfo.id = 'test_user_id';
      vm.clearUserInfo();
      expect(vm.userInfo.isLogin).assertEqual(false);
    });

    // 清除用户信息时重置用户ID
    it('Should_clear_id_when_clear_user_info', 0, () => {
      vm.userInfo.isLogin = true;
      vm.userInfo.id = 'test_user_id';
      vm.clearUserInfo();
      expect(vm.userInfo.id).assertEqual('');
    });

    // 清除全部用户信息字段 - id
    it('Should_clear_id_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.id).assertEqual('');
    });

    // 清除全部用户信息字段 - avatarUrl
    it('Should_clear_avatar_url_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.avatarUrl).assertEqual('');
    });

    // 清除全部用户信息字段 - nickName
    it('Should_clear_nick_name_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.nickName).assertEqual('');
    });

    // 清除全部用户信息字段 - telephone
    it('Should_clear_telephone_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.telephone).assertEqual('');
    });

    // 清除全部用户信息字段 - isLogin
    it('Should_clear_is_login_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.isLogin).assertEqual(false);
    });

    // 清除全部用户信息字段 - gender
    it('Should_clear_gender_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.gender).assertEqual('');
    });

    // 清除全部用户信息字段 - age
    it('Should_clear_age_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.age).assertEqual('');
    });

    // 清除全部用户信息字段 - birthday
    it('Should_clear_birthday_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.birthday).assertEqual('');
    });

    // 清除全部用户信息字段 - email
    it('Should_clear_email_when_clear_all_user_info_fields', 0, () => {
      vm.userInfo.id = 'test_id';
      vm.userInfo.avatarUrl = 'test_avatar';
      vm.userInfo.nickName = 'test_name';
      vm.userInfo.telephone = '1234567890';
      vm.userInfo.isLogin = true;
      vm.userInfo.gender = 'male';
      vm.userInfo.age = '25';
      vm.userInfo.birthday = '2000-01-01';
      vm.userInfo.email = 'test@example.com';
      vm.clearUserInfo();
      expect(vm.userInfo.email).assertEqual('');
    });

    afterAll(() => {
      mocker.clearAll();
    });
  });
}
