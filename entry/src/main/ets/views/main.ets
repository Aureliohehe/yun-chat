import { connect } from "../pages/coponents/connect"
import { NewsList } from "../pages/NewsList"
import { Dynamic } from "./Dynamic"
import { My } from "./My"

@Builder
function mainbuilder() {
  Main()
}

@Component
export struct Main {
  @State currentIndex: number = 0

  @Builder
  tabBuilder(title: string, icon: Resource, index: number) {
    Column() {
      Image(icon)
        .width(22)
        .height(22)
        .fillColor(this.currentIndex === index ? $r('app.color.brand') : $r('app.color.ink_muted'))
      Text(title)
        .fontSize(11)
        .fontColor(this.currentIndex === index ? $r('app.color.brand') : $r('app.color.ink_muted'))
        .fontWeight(this.currentIndex === index ? FontWeight.Medium : FontWeight.Normal)
        .margin({ top: 4 })
    }
    .width('100%')
    .height(60)
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }

  build() {
    NavDestination() {
      Tabs({ barPosition: BarPosition.End }) {
        TabContent() {
          connect()
        }.tabBar(this.tabBuilder('书友', $r('app.media.tab_home'), 0))

        TabContent() {
          NewsList()
        }.tabBar(this.tabBuilder('卷藏', $r('app.media.tab_connection'), 1))

        TabContent() {
          Dynamic()
        }.tabBar(this.tabBuilder('品筳', $r('app.media.tab_dongtai'), 2))

        TabContent() {
          My()
        }.tabBar(this.tabBuilder('吾卷', $r('app.media.tab_my'), 3))
      }
      .barHeight(60)
      .barBackgroundColor($r('app.color.paper_surface'))
      .divider({
        strokeWidth: 1,
        color: $r('app.color.divider'),
        startMargin: 0,
        endMargin: 0
      })
      .onChange((index: number) => {
        this.currentIndex = index
      })
    }.hideTitleBar(true)
  }
}
