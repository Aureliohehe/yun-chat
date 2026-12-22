
import { CommonTitle } from './UIComponent';
@Builder
function UserBuilder()
{
  UserAgreements()
}

// UserAgreement.ets
@Component
export struct UserAgreements {
  @Consume pageInfos: NavPathStack

  build() {
    NavDestination() {
      Column() {
        // 顶部标题栏
        CommonTitle({
          isShowBack: true,
          title: '用户协议',
          onBack: () => this.pageInfos.pop()
        })

        // 协议内容区域
        Scroll() {
          Column() {
            Text('《云书叙用户协议》')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .margin({ bottom: 20 })

            Text('欢迎您使用云书叙服务！')
              .fontSize(18)
              .margin({ bottom: 10 })

            Text('本协议是您与云书叙之间关于使用各项服务的法律协议。在使用我们的服务前，请仔细阅读以下条款：')
              .margin({ bottom: 15 })

            Text('1. 服务条款的接受\n通过使用云书叙服务，即表示您同意接受本协议的约束。')
              .margin({ bottom: 10 })

            Text('2. 服务内容\n我们提供书籍管理、阅读笔记、社区交流等服务，具体功能可能随时调整。')
              .margin({ bottom: 10 })

            Text('3. 用户行为规范\n您承诺遵守法律法规，不得发布违法或侵权内容。')
              .margin({ bottom: 10 })

            Text('4. 知识产权\n平台所有内容的知识产权归云书叙或相关权利人所有。')
              .margin({ bottom: 10 })

            Text('5. 免责声明\n因不可抗力导致的服务中断，我们不承担责任。')
              .margin({ bottom: 10 })

            Text('6. 协议修改\n我们保留随时修改本协议的权利，修改后会通过适当方式通知。')
              .margin({ bottom: 30 })

            Text('最后更新日期：2025年7月18日')
              .fontColor($r('app.color.ink_muted'))
          }
          .padding(20)
        }
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.On)
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.paper_bg'))
    }
    .hideTitleBar(true)
  }
}
