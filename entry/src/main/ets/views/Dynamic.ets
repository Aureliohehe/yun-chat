// 用户信息类
class User {
  name: string
  avatar: Resource
  constructor(name: string, avatar: Resource) {
    this.name = name
    this.avatar = avatar
  }
}
// 动态数据类
class Feed {
  id: number
  user: User
  content: string
  type: 'review' | 'recommend' | 'article' | 'art'
  image?: string
  bookTitle?: string
  time: string
  likes: number
  comments: number
  liked: boolean

  constructor(
    id: number,
    user: User,
    content: string,
    type: 'review' | 'recommend' | 'article' | 'art',
    time: string,
    likes: number,
    comments: number,
    liked: boolean,
    bookTitle?: string,
    image?: string
  ) {
    this.id = id
    this.user = user
    this.content = content
    this.type = type
    this.time = time
    this.likes = likes
    this.comments = comments
    this.liked = liked
    this.bookTitle = bookTitle
    this.image = image
  }
}

@Component
export struct Dynamic {
  @State private feedList: Feed[] = [
    new Feed(
      1,
      new User('林书雅', $r('app.media.linshuya')),
      '刚读完《三体》，黑暗森林法则太震撼了，推荐大家一起讨论！',
      'review',
      '2小时前',
      8,
      3,
      false,
      '三体'
    ),
    // new Feed(
    //   2,
    //   new User('王墨轩', $r('app.media.wangmoxuan')),
    //   '分享一下我刚写的书法作品，欢迎点评~',
    //   'art',
    //   '昨天',
    //   5,
    //   2,
    //   false,
    //   undefined,
    //   '/assets/shufa1.png'
    // ),
    new Feed(
      3,
      new User('苏文心',$r('app.media.suwenxin')),
      '推荐一本冷门好书《小王子》，文笔优美，场景十分生动，每次读都有新体会。',
      'recommend',
      '3天前',
      12,
      4,
      true,
      '小王子'
    ),
    new Feed(
      4,
      new User('陈书虫', $r('app.media.chenshuchong')),
      '原创短文：读书与人生的对话，对书中人物的感悟，欢迎大家留言交流。',
      'article',
      '1周前',
      3,
      0,
      false
    )
  ]

  // 点赞交互
  private toggleLike(id: number) {
    this.feedList = this.feedList.map(feed =>
    feed.id === id
      ? new Feed(
      feed.id,
      feed.user,
      feed.content,
      feed.type,
      feed.time,
      feed.liked ? feed.likes - 1 : feed.likes + 1,
      feed.comments,
      !feed.liked,
      feed.bookTitle,
      feed.image
    )
      : feed
    )
  }

  typeLabel(type: string): string {
    if (type === 'review') {
      return '书评'
    }
    if (type === 'recommend') {
      return '荐书'
    }
    if (type === 'article') {
      return '随笔'
    }
    return '创作'
  }

  build() {
    Column() {
      Row() {
        Column({ space: 4 }) {
          Text('品筳')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.ink_primary'))

          Text('书友们的阅读片段')
            .fontSize(13)
            .fontColor($r('app.color.ink_secondary'))
        }
        .alignItems(HorizontalAlign.Start)

        Blank()

        Row() {
          Text('+')
            .fontSize(24)
            .fontColor(Color.White)
        }
        .width(36)
        .height(36)
        .justifyContent(FlexAlign.Center)
        .alignItems(VerticalAlign.Center)
        .backgroundColor($r('app.color.brand'))
        .borderRadius(18)
        .onClick(() => {
          // 预留发布动态入口
        })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 16, bottom: 12 })

      List({ space: 12 }) {
        ForEach(this.feedList, (feed: Feed) => {
          ListItem() {
            Column({ space: 10 }) {
              Row({ space: 10 }) {
                Image(feed.user.avatar)
                  .width(42)
                  .height(42)
                  .borderRadius(21)
                  .objectFit(ImageFit.Cover)
                  .backgroundColor($r('app.color.paper_secondary'))

                Column({ space: 3 }) {
                  Text(feed.user.name)
                    .fontSize(15)
                    .fontWeight(FontWeight.Medium)
                    .fontColor($r('app.color.ink_primary'))

                  Text(feed.time)
                    .fontSize(11)
                    .fontColor($r('app.color.ink_muted'))
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)

                Text(this.typeLabel(feed.type))
                  .fontSize(11)
                  .fontColor($r('app.color.brand'))
                  .backgroundColor($r('app.color.brand_light'))
                  .padding({ left: 10, right: 10, top: 4, bottom: 4 })
                  .borderRadius(10)
              }
              .width('100%')
              .alignItems(VerticalAlign.Center)

              Text(feed.content)
                .fontSize(15)
                .fontColor($r('app.color.ink_primary'))
                .lineHeight(23)
                .width('100%')

              if (feed.bookTitle) {
                Row({ space: 6 }) {
                  Text('相关书籍')
                    .fontSize(11)
                    .fontColor($r('app.color.ink_muted'))

                  Text(feed.type === 'review' ? '《' + feed.bookTitle + '》' : '推荐《' + feed.bookTitle + '》')
                    .fontSize(12)
                    .fontWeight(FontWeight.Medium)
                    .fontColor($r('app.color.brand'))
                }
                .width('100%')
                .padding({ left: 10, right: 10, top: 8, bottom: 8 })
                .backgroundColor($r('app.color.brand_light'))
                .borderRadius(10)
              }

              if (feed.image) {
                Image(feed.image)
                  .width('100%')
                  .height(160)
                  .borderRadius(10)
                  .objectFit(ImageFit.Cover)
              }

              Divider()
                .strokeWidth(1)
                .color($r('app.color.divider'))

              Row({ space: 20 }) {
                Row({ space: 5 }) {
                  Image(feed.liked ? $r('app.media.ic_like_filled') : $r('app.media.ic_like'))
                    .width(18)
                    .height(18)
                  Text(feed.likes.toString())
                    .fontSize(12)
                    .fontColor(feed.liked ? $r('app.color.danger') : $r('app.color.ink_secondary'))
                }
                .alignItems(VerticalAlign.Center)
                .onClick(() => this.toggleLike(feed.id))

                Row({ space: 5 }) {
                  Image($r('app.media.ic_comment'))
                    .width(18)
                    .height(18)
                  Text(feed.comments.toString())
                    .fontSize(12)
                    .fontColor($r('app.color.ink_secondary'))
                }
                .alignItems(VerticalAlign.Center)

                Blank()

                Text('分享')
                  .fontSize(12)
                  .fontColor($r('app.color.ink_muted'))
              }
              .width('100%')
              .alignItems(VerticalAlign.Center)
            }
            .width('100%')
            .padding(16)
            .backgroundColor($r('app.color.paper_surface'))
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
      .padding({ left: 20, right: 20, bottom: 20 })
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.paper_bg'))
  }
}
