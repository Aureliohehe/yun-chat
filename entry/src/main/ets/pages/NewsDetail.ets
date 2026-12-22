import { router } from '@kit.ArkUI'
import { CommonTitle } from '../views/UIComponent'

class NewsItem {
  image: Resource = $r("app.media.mei06")
  title: string = ""
  content: string = ""
}

@Entry
@Component
struct NewsDetail {
  @State newsItem: NewsItem = new NewsItem()

  onPageShow() {
    const params = router.getParams() as Record<string, string>
    if (params?.newsItem) {
      this.newsItem = JSON.parse(params.newsItem) as NewsItem
    }
  }

  build() {
    Column() {
      CommonTitle({
        isShowBack: true,
        title: '书籍详情',
        onBack: () => {
          router.back()
        }
      })

      Scroll() {
        Column({ space: 16 }) {
          Image(this.newsItem.image)
            .width('100%')
            .height(220)
            .objectFit(ImageFit.Cover)
            .borderRadius(18)

          Column({ space: 8 }) {
            Text(this.newsItem.title)
              .fontSize(24)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.ink_primary'))
              .width('100%')

            Text('书籍简介')
              .fontSize(12)
              .fontColor($r('app.color.brand'))
              .backgroundColor($r('app.color.brand_light'))
              .padding({ left: 10, right: 10, top: 4, bottom: 4 })
              .borderRadius(10)
          }
          .width('100%')
          .alignItems(HorizontalAlign.Start)

          Divider()
            .strokeWidth(1)
            .color($r('app.color.divider'))

          Text(this.newsItem.content)
            .fontSize(16)
            .fontColor($r('app.color.ink_primary'))
            .lineHeight(28)
            .width('100%')
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 12, bottom: 32 })
        .alignItems(HorizontalAlign.Start)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.paper_bg'))
  }
}
