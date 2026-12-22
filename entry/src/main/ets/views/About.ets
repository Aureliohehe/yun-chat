import { CommonTitle } from './UIComponent'

@Builder
function Aboutbuilder() {
  About();
}

@Component
export struct About {
  @Consume pageInfos: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true, title: '关于平台', onBack: () => {
            this.pageInfos.pop()
          }
        })
        Scroll() {
          Column() {
            Text('关于"云书叙"平台')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.ink_primary'))
              .margin({ bottom: 16 })
            Text('"云书叙"是专为热爱阅读的书友、作者、编辑及书店从业者打造的即时通讯与社交平台。我们以"以书会友、深度交流"为核心理念，致力于为用户提供纯净、专业的书籍交流空间。')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('平台特色')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 6 })
            Text('•书籍化个人名片与阅读偏好展示')
              .fontSize(15)
            Text('•结构化书评、书摘与主题讨论')
              .fontSize(15)
            Text('•智能书友推荐与读书会空间')
              .fontSize(15)
            Text('•特色书籍分享与互动场景')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('联系方式')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 6 })
            Text('官方邮箱：privacy@yunshuxu1.com')
              .fontSize(15)
            Text('合作邮箱：privacy@yunshuxu2.com')
              .fontSize(15)
            Text('用户建议：privacy@yunshuxu3.com')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('版本信息')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 6 })
            Text('当前版本：v1.0.0')
              .fontSize(15)
            Text('版权所有 © 2025 云书叙项目组')
              .fontSize(15)
              .margin({ top: 16, bottom: 32 })
          }
          .padding({ left: 20, right: 20 })
        }
        // .width('100%')
        // .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.On)
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.paper_bg'))
    }.hideTitleBar(true)
  }
}