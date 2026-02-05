/**
 * 我的页面
 * 展示用户个人信息和功能入口,包括我的简历、我的收藏、意见反馈、设置等
 */

import { AppStorageV2, PersistenceV2 } from '@kit.ArkUI'
import { BreakpointModel, getMedia, RouterMap, TCLogger, UserInfo } from 'common'
import { MineItem } from '../viewmodel/MineModel'
import { phoneRouterControl } from 'oh_router'
// Mock: 已删除 SetUpPageBuilder 导入
// Mock: 已删除 EditPersonalCenterBuilder 导入
// import { EditPersonalCenterBuilder } from './EditPersonalCenterPage'
import { BuildFeedbackSubmitPage } from 'feedback'
// Mock: 已删除 LoginPageBuilder 导入
// import { LoginPageBuilder } from './LoginPage'
// Mock: 已删除 FavoritesPageBuilder 导入
import { UserItem } from '../comp/UserItem'
import { OuterFrameCard } from '../comp/OuterFrameCard'
// Mock: 已删除 MyResumePageBuilder 导入

@ComponentV2
export struct MinePage {
  logTag: string = 'MinePage';
  @Local breakPointModel: BreakpointModel = AppStorageV2.connect(BreakpointModel, () => new BreakpointModel())!;
  @Local userInfo: UserInfo = PersistenceV2.connect(UserInfo, () => new UserInfo())!;
  @Local mineTopArr: MineItem[] = [
    // Mock: 已删除我的简历页面，使用 mock builder 替换
    new MineItem('我的简历', wrapBuilder(MockMyResumePageBuilder),
      RouterMap.MY_RESUME_PAGE),
    // Mock: 已删除我的收藏页面，使用 mock builder 替换
    new MineItem('我的收藏', wrapBuilder(MockFavoritesPageBuilder),
      RouterMap.MY_FAVORITES_PAGE),
  ]
  @Local mineBottomArr: MineItem[] = [
    new MineItem('意见反馈', wrapBuilder(BuildFeedbackSubmitPage),
      RouterMap.FEEDBACK_PAGE),
    // Mock: 已删除设置页面，使用 mock builder 替换
    new MineItem('设置', wrapBuilder(MockSetUpPageBuilder), RouterMap.SET_UP_PAGE),
  ]

  aboutToAppear(): void {
    TCLogger.info(this.logTag, 'aboutToAppear ' + JSON.stringify(this.userInfo));
  }

  @Builder
  perMine() {
    Row() {
      Image(this.userInfo.isLogin ?
        (this.userInfo.avatarUrl && this.userInfo.avatarUrl !== '') ? this.userInfo.avatarUrl :
        $r('app.media.path2x') :
      $r('app.media.person'))
        .borderRadius(40)
        .width(48)
        .aspectRatio(1)

      Row() {
        Column() {
          Text(this.userInfo?.isLogin ? this.userInfo?.nickName : '点击登录')
            .height(24)
            .fontSize($r('sys.float.Subtitle_L'))
            .fontColor($r('sys.color.font_primary'))
            .fontWeight(FontWeight.Medium)
            .margin({ left: 16, bottom: 2 })

          if (this.userInfo?.isLogin) {
            Text(`ID:${this.userInfo?.id.toString().padStart(7, '0')}`)
              .fontSize(12)
              .fontWeight(400)
              .fontColor($r('sys.color.font_secondary'))
              .margin({ left: 16 })
          }
        }
        .alignItems(HorizontalAlign.Start)

        Blank()
        Image($r('app.media.iconRight'))
          .width(18)
          .aspectRatio(1)
          .margin({ right: 2 })
      }
      .layoutWeight(1)
    }
    .onClick(() => {
      if (!this.userInfo?.isLogin) {
        // Mock: 已删除登录页面跳转功能，使用提示信息替代
        this.getUIContext().getPromptAction().showToast({ message: '登录功能已移除', duration: 2000 });
        // phoneRouterControl.jumpPage({
        //   pageName: RouterMap.LOGIN_PAGEra,
        //   builder: wrapBuilder(LoginPageBuilder)
        // })
      } else {
        // Mock: 已删除个人中心页面跳转功能，使用提示信息替代
        this.getUIContext().getPromptAction().showToast({ message: '个人中心功能已移除', duration: 2000 });
        // phoneRouterControl.jumpPage({
        //   pageName: RouterMap.PERSONAL_CENTER_PAGE,
        //   builder: wrapBuilder(EditPersonalCenterBuilder)
        // })
      }
    })
    .width('100%')
    .height(72)
    .padding(12)
    .backgroundColor($r('sys.color.background_primary'))
    .borderRadius(16)
  }

  @Builder
  buildMenuList(menuItems: MineItem[]) {
    List() {
      ForEach(menuItems, (item: MineItem, index: number) => {
        UserItem({
          title: item.titleName,
          url: item.url,
          isLine: !(index === menuItems.length - 1),
          messageNum: item.messageNum
        })
          .onClick(() => {
            // 设置多个点击
            if (this.userInfo?.isLogin && item.url) {
              // Mock: 已删除设置页面、我的收藏和我的简历页面跳转功能，使用提示信息替代
              if (item.url === RouterMap.SET_UP_PAGE) {
                this.getUIContext().getPromptAction().showToast({ message: '设置功能已移除', duration: 2000 });
              } else if (item.url === RouterMap.MY_FAVORITES_PAGE) {
                this.getUIContext().getPromptAction().showToast({ message: '我的收藏功能已移除', duration: 2000 });
              } else if (item.url === RouterMap.MY_RESUME_PAGE) {
                this.getUIContext().getPromptAction().showToast({ message: '我的简历功能已移除', duration: 2000 });
              } else {
                phoneRouterControl.jumpPage({
                  pageName: item.url,
                  builder: item.builder
                })
              }
            } else {
              if (item.url && item.url === RouterMap.SET_UP_PAGE) {
                // Mock: 已删除设置页面跳转功能，使用提示信息替代
                this.getUIContext().getPromptAction().showToast({ message: '设置功能已移除', duration: 2000 });
                // phoneRouterControl.jumpPage({
                //   pageName: item.url,
                //   builder: item.builder
                // })
              } else if (item.url && item.url === RouterMap.MY_FAVORITES_PAGE) {
                // Mock: 已删除我的收藏页面跳转功能，使用提示信息替代
                this.getUIContext().getPromptAction().showToast({ message: '我的收藏功能已移除，请先登录', duration: 2000 });
              } else if (item.url && item.url === RouterMap.MY_RESUME_PAGE) {
                // Mock: 已删除我的简历页面跳转功能，使用提示信息替代
                this.getUIContext().getPromptAction().showToast({ message: '我的简历功能已移除，请先登录', duration: 2000 });
              } else {
                // 非设置页面、收藏页面和简历页面需要登录
                // Mock: 已删除登录页面跳转功能，使用提示信息替代
                this.getUIContext().getPromptAction().showToast({ message: '登录功能已移除，请先登录', duration: 2000 });
                // phoneRouterControl.jumpPage({
                //   pageName: RouterMap.LOGIN_PAGE,
                //   builder: wrapBuilder(LoginPageBuilder)
                // })
              }
            }
          })
      }, (item: MineItem) => JSON.stringify(item))
    }
    .width('100%')
    .height('auto')
    .lanes(1)
    .borderRadius(16)
    .backgroundColor($r('sys.color.comp_background_primary'))
    .divider({
      strokeWidth: 0.5,
      color: $r('sys.color.comp_divider'),
      startMargin: 12,
      endMargin: 12,
    })
    .padding({
      left: 4,
      right: 4,
      top: 4,
      bottom: 4,
    })
    .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: false })
  }

  build() {
    Scroll() {
      Column({ space: 12 }) {
        Row() {
          Text('我的')
            .size({ height: 32 })
            .fontSize($r('sys.float.Title_M'))
            .fontWeight(FontWeight.Bold)
            .fontColor($r('sys.color.font_primary'))
            .margin({ top: 12, bottom: 12 })
            .id('mine_page_title')
        }
        .width('100%')
        .justifyContent(FlexAlign.Start)

        this.perMine()

        // 第一组:我的简历、我的收藏
        OuterFrameCard() {
          this.buildMenuList(this.mineTopArr)
        }

        // 第二组:意见反馈、设置
        OuterFrameCard() {
          this.buildMenuList(this.mineBottomArr)
        }
      }
    }
    .align(Alignment.TopStart)
    .backgroundImage(getMedia('app.media.profile_background'))
    .backgroundImageSize(ImageSize.FILL)
    .backgroundColor($r('sys.color.background_secondary'))
    .padding({
      left: this.breakPointModel.pagePadding,
      right: this.breakPointModel.pagePadding,
    })
    .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: false })
    .scrollBar(BarState.Off)
    .width('100%')
    .height('100%')
  }
}

@Builder
export function MinePageBuilder() {
  MinePage()
}

// Mock: 已删除 SetUpPageBuilder，使用 Text 组件替换
@Builder
export function MockSetUpPageBuilder() {
  Text('设置功能已移除')
}

// Mock: 已删除 FavoritesPageBuilder，使用 Text 组件替换
@Builder
export function MockFavoritesPageBuilder() {
  Text('我的收藏功能已移除')
}

// Mock: 已删除 MyResumePageBuilder，使用 Text 组件替换
@Builder
export function MockMyResumePageBuilder() {
  Text('我的简历功能已移除')
}
