import { CommonTitle, MenuRow } from './UIComponent'

@Builder
function Settingsbuilder() {
  Settings()
}

interface ListItem {
  title: string
  subtitle: string
  targetPage: string
}

@Component
export struct Settings {
  @Consume pageInfos: NavPathStack
  private items: ListItem[] = [
    { title: '账号与安全', subtitle: '账号注册与登录说明', targetPage: 'Account' },
    { title: '通知与公告', subtitle: '通知设置与平台公告', targetPage: 'Notice' },
    { title: '关于云书叙', subtitle: '平台介绍与版本信息', targetPage: 'About' }
  ]

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true,
          title: '设置',
          onBack: () => {
            this.pageInfos.pop()
          }
        })

        Scroll() {
          Column({ space: 14 }) {
            Column() {
              ForEach(this.items, (item: ListItem, index: number) => {
                MenuRow({
                  title: item.title,
                  subtitle: item.subtitle,
                  onTap: () => {
                    this.pageInfos.pushPathByName(item.targetPage, null, false)
                  }
                })

                if (index !== this.items.length - 1) {
                  Divider()
                    .strokeWidth(1)
                    .color($r('app.color.divider'))
                    .margin({ left: 16, right: 16 })
                }
              })
            }
            .width('100%')
            .backgroundColor($r('app.color.paper_surface'))
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })

            Text('更多隐私与协议内容可在登录页查看')
              .fontSize(12)
              .fontColor($r('app.color.ink_muted'))
              .width('100%')
              .textAlign(TextAlign.Center)
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 12, bottom: 20 })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.paper_bg'))
    }.hideTitleBar(true)
  }
}
