import { CommonTitle } from './UIComponent'

@Builder
function Accountbuilder() {
  Account();
}

@Component
export struct Account {
  @Consume pageInfos: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true, title: '账号说明', onBack: () => {
            this.pageInfos.pop()
          }
        })
        Scroll() {
          Column() {
            Text('账号注册与登录说明')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.ink_primary'))
              .margin({  bottom: 16 })
            Text('1.账号注册')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 6 })
            Text('用户可通过手机号、邮箱等方式注册"云书叙"平台账号。注册时请填写真实有效的信息，以便后续找回账号或接收重要通知。')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('2.登录与找回密码')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 6 })
            Text('如忘记密码，可通过注册时填写的手机号或邮箱找回密码。请妥善保管个人信息，避免泄露。')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('3.账号安全与隐私')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 6 })
            Text('平台高度重视用户账号安全与隐私保护。所有个人信息仅用于平台服务，不会泄露给第三方。建议定期修改密码，开启双重验证等安全措施。')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('4.账号注销')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 6 })
            Text('如需注销账号，请在"设置-账号"页面提交申请，平台将在核实后为您处理。注销后，相关数据将被清除且无法恢复。')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('如有疑问，请联系官方客服邮箱：support@example.com')
              .fontSize(15)
              .margin({ top: 16, bottom: 32 })
            Text('"云书叙" 项目组')
              .fontSize(15)
              .margin({ top: 16 })
            Text('XXXX 年 XX 月 XX 日')
              .fontSize(15)
              .margin({ bottom: 32 })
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