import { CommonTitle } from './UIComponent';

@Builder
function PrivacyBuilder()
{
  PrivacyPolicy()
}

@Preview
  // PrivacyPolicy.ets
@Component
export struct PrivacyPolicy {
  @Consume pageInfos: NavPathStack

  build() {
    NavDestination() {
      Column() {
        // 顶部标题栏
        CommonTitle({isShowBack: true,
          title: '隐私政策',
          onBack: () => this.pageInfos.pop()
        })

        // 政策内容区域
        Scroll() {
          Column() {
            Text('《云书叙隐私政策》')
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .margin({ bottom: 20 })

            Text('我们高度重视您的隐私保护，请仔细阅读以下内容：')
              .fontSize(18)
              .margin({ bottom: 15 })

            Text('1. 信息收集范围\n我们仅收集实现功能所必需的信息，包括：账号信息、设备信息、使用行为数据等。')
              .margin({ bottom: 10 })

            Text('2. 信息使用方式\n收集的信息用于：提供服务、改进产品、安全保障及法律合规要求。')
              .margin({ bottom: 10 })

            Text('3. 数据存储保护\n您的数据存储在加密服务器中，采用行业标准的安全防护措施。')
              .margin({ bottom: 10 })

            Text('4. 信息共享原则\n未经您同意，我们不会将您的个人信息共享给第三方，除以下情况：\n- 为完成特定服务必须的合作伙伴\n- 应法律或政府机关要求\n- 企业并购等重大变更')
              .margin({ bottom: 10 })

            Text('5. 您的权利\n您可以随时访问、更正、删除个人信息，或注销账号。')
              .margin({ bottom: 10 })

            Text('6. 未成年人保护\n若您未满18周岁，请在监护人指导下使用本服务。')
              .margin({ bottom: 10 })

            Text('7. 政策更新\n我们可能适时修订本政策，重大变更将通过显著方式通知。')
              .margin({ bottom: 30 })

            Text('如您有任何疑问，请联系：privacy@yunshuxu.com')
              .fontColor($r('app.color.brand'))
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
