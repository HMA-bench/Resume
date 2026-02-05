import { ProtocolRouterParams, ProtocolWebViewBuilder } from 'aggregated_login';
import { BreakpointModel, CommonHeader, RouterMap } from 'common';
import { phoneRouterControl } from 'oh_router';
import { UserInfoRow } from '../comp/UserInfoRow';
// Mock: 已删除 Privacy3rdPartySharePageBuilder 导入
// import { Privacy3rdPartySharePageBuilder } from './Privacy3rdPartySharePage';
// Mock: 已删除 PrivacyInfoCollectPageBuilder 导入
// import { PrivacyInfoCollectPageBuilder } from './PrivacyInfoCollectPage';
import { AppStorageV2 } from '@kit.ArkUI';
import { ProtocolData } from './LoginPage';
import { GenericCard } from '../comp/GenericCard';

@ComponentV2
export struct PrivacySettingsPage {
  @Local breakPointModel: BreakpointModel = AppStorageV2.connect(BreakpointModel, () => new BreakpointModel())!;

  @Builder
  line() {
    Divider().strokeWidth('1px').width('100%').color($r('sys.color.comp_divider')).padding({ left: 12, right: 12 })
  }

  build() {
    NavDestination() {
      Column() {
        CommonHeader({
          title: '隐私设置',
          onReturnClick: () => {
            phoneRouterControl.popPage();
          },
        })

        Column() {
          Column() {
            GenericCard() {
              UserInfoRow({
                leftTitle: '用户协议',
                rightOnClick: () => {
                  phoneRouterControl.jumpPage({
                    pageName: RouterMap.PROTOCOL_WEB_VIEW_NAME,
                    param: {
                      content: ProtocolData.termOfServiceProtocol,
                      isSheet: false,
                    } as ProtocolRouterParams,
                    builder: wrapBuilder(ProtocolWebViewBuilder)
                  })
                }
              })
              this.line()
              UserInfoRow({
                leftTitle: '隐私政策',
                rightOnClick: () => {
                  phoneRouterControl.jumpPage({
                    pageName: RouterMap.PROTOCOL_WEB_VIEW_NAME,
                    param: {
                      content: ProtocolData.privacyProtocol,
                      isSheet: false,
                    } as ProtocolRouterParams,
                    builder: wrapBuilder(ProtocolWebViewBuilder)
                  })
                }
              })
            }

            GenericCard() {
              // Mock: 已删除第三方信息共享清单和个人信息收集清单功能，使用 Text 替换
              Text('第三方信息共享清单和个人信息收集清单功能已移除')
                .fontSize(14)
                .fontColor($r('sys.color.ohos_id_color_text_secondary'))
            }
          }
          .height(388)

        }
        .justifyContent(FlexAlign.SpaceBetween)
        .width('100%')
        .height('100%')
        .backgroundColor($r('sys.color.comp_background_gray'))
      }
      .width('100%')
      .height('100%')
      .alignItems(HorizontalAlign.Start)
      .justifyContent(FlexAlign.Start)
    }
    .backgroundColor($r('sys.color.comp_background_gray'))
    .hideTitleBar(true)
    .padding({
      left: this.breakPointModel.pagePadding,
      right: this.breakPointModel.pagePadding,
    })
    .onBackPressed(() => {
      phoneRouterControl.popPage()
      return true
    })
  }
}

@Builder
export function PrivacySettingsPageBuilder() {
  PrivacySettingsPage()
}
