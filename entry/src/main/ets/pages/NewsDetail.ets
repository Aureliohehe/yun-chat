import { router } from '@kit.ArkUI'
class NewsItem {
  image: Resource = $r("app.media.mei06")
  title: string = ""
  content: string = ""
}


// NewsDetail.ets（保持原有实现不变）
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
      Image(this.newsItem.image)
        .width('100%')
        .height(200)
        .objectFit(ImageFit.Cover)

      Text(this.newsItem.title)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin(20)

      Text(this.newsItem.content)
        .fontSize(18)
        .margin({ left: 20, right: 20 })

      Button('返回')
        .onClick(() => {
          router.back()
        })
        .margin(20)
    }
  }
}