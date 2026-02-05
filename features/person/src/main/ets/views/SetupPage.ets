import { promptAction } from '@kit.ArkUI';
import { CommonHeader, RouterMap } from 'common';
import { OHPage, phoneRouterControl } from 'oh_router';
import { UserInfoRow } from '../comp/UserInfoRow';
// Mock: 已删除 EditPersonalCenterBuilder 导入
// import { EditPersonalCenterBuilder } from './EditPersonalCenterPage';
// Mock: 已删除 PrivacySettingsPageBuilder 导入
// import { PrivacySettingsPageBuilder } from './PrivacySettingsPage';
// Mock: 已删除 AboutPageBuilder 导入
// import { AboutPageBuilder } from './AboutPage';
import { SettingAboutVM } from '../viewmodel/SetUpVM';
import { GenericCard } from '../comp/GenericCard';

@ComponentV2
export struct SetUpPage {
  vm: SettingAboutVM = new SettingAboutVM();

  aboutToAppear(): void {
    this.vm.getClearSize()
  }

  @Builder
  line() {
    Divider().strokeWidth('1px').width('100%').color($r('sys.color.comp_divider')).padding({ left: 12, right: 12 })
  }

  build() {
    OHPage({
      childBuilder: () => {
        this.render();
      },
      useSafePadding: true,
      pageBackgroundColor: $r('sys.color.comp_background_gray')
    })
  }

  // 页面内容渲染
  @Builder
  render() {
    Column() {
      CommonHeader({
        title: '设置',
        onReturnClick: () => {
          phoneRouterControl.popPage();
        },
      }).id('setup_page_header')

      Scroll() {
        Column() {
          Column() {
            GenericCard() {
              // Mock: 已删除个人信息跳转功能
              // UserInfoRow({
              //   leftTitle: '个人信息', rightOnClick: () => {
              //     if (this.vm.userInfo.isLogin) {
              //       phoneRouterControl.jumpPage({
              //         pageName: RouterMap.PERSONAL_CENTER_PAGE,
              //         builder: wrapBuilder(EditPersonalCenterBuilder)
              //       })
              //     } else {
              //       promptAction.showToast({ message: '请先登录' });
              //     }
              //   }
              // })
              // Mock: 使用 Text 替换个人信息功能
              Text('个人信息功能已移除')
                .fontSize(14)
                .fontColor($r('sys.color.ohos_id_color_text_secondary'))
                .id('mock_personal_info_text')
              // this.line()
              // Mock: 已删除隐私设置跳转功能
              // UserInfoRow({
              //   leftTitle: '隐私设置', rightOnClick: () => {
              //     phoneRouterControl.jumpPage({
              //       pageName: RouterMap.PRIVACY_SETTINGS_PAGE,
              //       builder: wrapBuilder(PrivacySettingsPageBuilder)
              //     })
              //   }
              // })
              // Mock: 使用 Text 替换隐私设置功能
              Text('隐私设置功能已移除')
                .fontSize(14)
                .fontColor($r('sys.color.ohos_id_color_text_secondary'))
                .id('mock_privacy_settings_text')
            }

            GenericCard() {
              UserInfoRow({
                leftTitle: '清除缓存', rightContent: this.vm.cacheSize, rightOnClick: () => {
                  this.vm.showAlert()
                }
              }).id('clear_cache_row')
            }

            GenericCard() {
              UserInfoRow({
                leftTitle: '版本检测', rightOnClick: () => {
                  this.vm.checkAppUpdate()
                }
              }).id('version_check_row')

              this.line()
              // Mock: 已删除关于我们跳转功能
              // UserInfoRow({
              //   leftTitle: '关于我们', rightOnClick: () => {
              //     phoneRouterControl.jumpPage({
              //       pageName: RouterMap.ABOUT_PAGE,
              //       builder: wrapBuilder(AboutPageBuilder)
              //     })
              //   }
              // })
              // Mock: 使用 Text 替换关于我们功能
              Text('关于我们功能已移除')
                .fontSize(14)
                .fontColor($r('sys.color.ohos_id_color_text_secondary'))
                .id('mock_about_us_text')
            }
          }
          .height(388)
          .width('100%')


          Button('退出登录')
            .borderRadius(20)
            .fontColor($r('sys.color.font_primary'))
            .backgroundColor($r('sys.color.comp_background_tertiary'))
            .fontSize($r('sys.float.Body_L'))
            .fontWeight(500)
            .width('100%')
            .height(40)
            .onClick(() => {
              if (this.vm.userInfo.isLogin) {
                this.vm.clearUserInfo()
                this.getUIContext().getPromptAction().showToast({ message: '退出成功', duration: 2000 });
                phoneRouterControl.popPage()
              } else {
                this.getUIContext().getPromptAction().showToast({ message: '您还未登录', duration: 2000 });
              }
            })
            .visibility(this.vm.userInfo?.isLogin ? Visibility.Visible : Visibility.Hidden)
            .id('logout_button')
        }
        .margin({ bottom: 12 })
        .justifyContent(FlexAlign.SpaceBetween)
        .layoutWeight(1)
        .width('100%')
        .height('90%')
        .backgroundColor($r('sys.color.comp_background_gray'))
      }
      .align(Alignment.TopStart)
      .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: false })
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('sys.color.comp_background_gray'))
  }
}

@Builder
export function SetUpPageBuilder() {
  SetUpPage()
}
