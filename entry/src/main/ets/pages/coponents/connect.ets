import { router } from '@kit.ArkUI'
import { userInfo } from '../../modles/UserInfo'
import { WeChectStore } from '../../utils/chat_store'
import { EmptyState, SearchField } from '../../views/UIComponent'

@Component
export struct connect {
  @State list: userInfo[] = []
  @State filterList: userInfo[] = []
  @State searchStr: string = ''

  aboutToAppear(): void {
    this.getPersons()
  }

  getPersons() {
    this.list = [...WeChectStore.getWeChectPer()]
    this.filterList = [...WeChectStore.getWeChectPer()]
  }

  searchPer() {
    const keyword = this.searchStr.trim().toLowerCase()
    if (keyword === '') {
      this.filterList = [...this.list]
      return
    }
    this.filterList = this.list.filter(p => p.userName.toLowerCase().includes(keyword))
  }

  build() {
    Column() {
      Column({ space: 4 }) {
        Text('书友')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.ink_primary'))

        Text('与书友交换阅读的近况')
          .fontSize(13)
          .fontColor($r('app.color.ink_secondary'))
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 16, bottom: 12 })
      .alignItems(HorizontalAlign.Start)

      Row() {
        SearchField({
          placeholder: '搜索书友昵称',
          value: this.searchStr,
          onChange: (value: string) => {
            this.searchStr = value
            this.searchPer()
          }
        })
      }
      .width('100%')
      .padding({ left: 20, right: 20, bottom: 12 })

      if (this.filterList.length > 0) {
        List({ space: 10 }) {
          ForEach(this.filterList, (item: userInfo) => {
            ListItem() {
              Row({ space: 12 }) {
                Image(item.avatar)
                  .width(48)
                  .height(48)
                  .borderRadius(24)
                  .objectFit(ImageFit.Cover)
                  .backgroundColor($r('app.color.paper_secondary'))

                Column({ space: 4 }) {
                  Text(item.userName)
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)
                    .fontColor($r('app.color.ink_primary'))
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })

                  Text('点击进入会话')
                    .fontSize(12)
                    .fontColor($r('app.color.ink_muted'))
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)

                Text('发消息')
                  .fontSize(12)
                  .fontColor($r('app.color.brand'))
                  .backgroundColor($r('app.color.brand_light'))
                  .padding({ left: 10, right: 10, top: 6, bottom: 6 })
                  .borderRadius(12)
              }
              .width('100%')
              .padding(12)
              .backgroundColor($r('app.color.paper_surface'))
              .borderRadius(14)
              .border({ width: 1, color: $r('app.color.divider') })
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/chatDetail/Detail',
                  params: item
                })
              })
            }
          })
        }
        .width('100%')
        .layoutWeight(1)
        .padding({ left: 20, right: 20, bottom: 12 })
        .scrollBar(BarState.Off)
      } else {
        Column() {
          EmptyState({
            title: '没有找到书友',
            description: '试试其他昵称，或先添加好友',
            icon: $r('app.media.group')
          })
        }
        .width('100%')
        .layoutWeight(1)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.paper_bg'))
  }
}
