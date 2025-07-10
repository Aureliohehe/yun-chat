interface Book {
  title: string
  author: string
  cover: Resource
  latestActivity: string
  unreadMsg: number
}

// 定义路由参数类型
interface BookDetailParams {
  book: Book
}

@Preview
@Component
export struct Address {
  @Consume pageInfos: NavPathStack
  private bookList: Book[] = [
    {
      title: '三体',
      author: '刘慈欣',
      cover: $r('app.media.book_santi'),
      latestActivity: '王小明：黑暗森林法则太震撼了！',
      unreadMsg: 0
    },
    {
      title: '活着',
      author: '余华',
      cover: $r('app.media.book_huozhe'),
      latestActivity: '李书友：这本书让我泪目',
      unreadMsg: 1
    },
    {
      title: '百年孤独',
      author: '加西亚·马尔克斯',
      cover: $r('app.media.book_bainian'),
      latestActivity: '张悦：魔幻现实主义的巅峰之作',
      unreadMsg: 2
    },
    {
      title: '白鹿原',
      author: '陈忠实',
      cover: $r('app.media.mei03'),
      latestActivity: '周涛：关中平原的百年家族史诗',
      unreadMsg: 3
    },
    {
      title: '撒哈拉的故事',
      author: '三毛',
      cover: $r('app.media.mei04'),
      latestActivity: '林小夏：自由与浪漫的流浪文学',
      unreadMsg: 4
    },
    {
      title: '呐喊',
      author: '鲁迅',
      cover: $r('app.media.mei05'),
      latestActivity: '赵明：现代文学的奠基之作',
      unreadMsg:5
    },
    {
      title: '黄金时代',
      author: '王小波',
      cover: $r('app.media.mei06'),
      latestActivity: '徐然：幽默与深刻的时代寓言',
      unreadMsg: 6
    },
    {
      title: '平凡的世界',
      author: '路遥',
      cover: $r('app.media.mei01'),
      latestActivity: '张伟：现实主义文学的经典',
      unreadMsg:7
    },
    {
      title: '围城',
      author: '钱钟书',
      cover: $r('app.media.mei02'),
      latestActivity: '陈静：幽默讽刺的人生寓言',
      unreadMsg: 8
    }
  ]

  build() {
    Column() {
      // 顶部标题
      Row() {
        Text('卷藏')
          .fontSize(20)
          .fontColor('#4B5563')
          .fontWeight(600)
        Blank()
        // 可加"添加书籍"按钮
        Image($r('app.media.ic_add'))
          .width(24)
          .height(24)
          .onClick(() => {
            // 预留添加书籍功能
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      // 书籍卡片列表
      List() {
        ForEach(this.bookList, (book: Book) => {
          ListItem() {
            Row() {
              // 书籍封面
              Image(book.cover)
                .width(48)
                .height(64)
                .borderRadius(6)
                .backgroundColor('#E5E7EB')
              // 书籍信息和动态
              Column() {
                Text(book.title)
                  .fontSize(16)
                  .fontWeight(500)
                  .fontColor('#22223B')
                Text('作者：' + book.author)
                  .fontSize(12)
                  .fontColor('#6B7280')
                  .margin({ top: 2, bottom: 4 })
                Row() {
                  Text(book.latestActivity)
                    .fontSize(13)
                    .fontColor('#3B82F6')
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                  if (book.unreadMsg > 0) {
                    Text(book.unreadMsg.toString())
                      .fontSize(11)
                      .fontColor('#fff')
                      .backgroundColor('#EF4444')
                      .borderRadius(8)
                      .width(16)
                      .height(16)
                      .textAlign(TextAlign.Center)
                      .margin({ left: 8 })
                  }
                }
              }
              .margin({ left: 12 })
              Blank()
              // 讨论区入口
              Button('讨论')
                .fontSize(13)
                .fontColor('#3B82F6')
                .backgroundColor('#E0E7FF')
                .borderRadius(6)
                .padding({ left: 10, right: 10 })
                .onClick(() => {
                  // 跳转到该书的讨论区
                  this.pageInfos.pushPathByName('ChatDetail', { book: book } as BookDetailParams, false)
                })
            }
            .padding({ top: 10, bottom: 10, left: 16, right: 16 })
            .onClick(() => {
              // 跳转到书籍详情页，传递当前书籍信息
              this.pageInfos.pushPathByName('BookDetail', { book: book } as BookDetailParams, false)
            })
          }
        })
      }
      .width('100%')
      .backgroundColor('#e6f9e6')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#e6f9e6')
  }
}