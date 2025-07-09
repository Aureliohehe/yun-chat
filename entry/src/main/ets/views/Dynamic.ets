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

  build() {
    Column() {
      // 顶部标题
      Row() {
        Text('品筵')
          .fontSize(20)
          .fontColor('#4B5563')
          .fontWeight(600)
        Blank()
        // 可加“发布动态”按钮
        Image($r('app.media.ic_add'))
          .width(24)
          .height(24)
          .onClick(() => {
            // 预留发布动态功能
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      // 动态列表
      List() {
        ForEach(this.feedList, (feed: Feed) => {
          ListItem() {
            Column() {
              Row() {
                Image(feed.user.avatar)
                  .width(40)
                  .height(40)
                  .borderRadius(20)
                  .backgroundColor('#E5E7EB')
                Column() {
                  Text(feed.user.name)
                    .fontSize(15)
                    .fontWeight(500)
                    .fontColor('#22223B')
                  Text(feed.time)
                    .fontSize(11)
                    .fontColor('#9CA3AF')
                }
                .margin({ left: 10 })
                Blank()
              }
              .margin({ bottom: 6 })

              // 动态内容
              if (feed.type === 'review' || feed.type === 'recommend' || feed.type === 'article') {
                Text(feed.content)
                  .fontSize(14)
                  .fontColor('#22223B')
                  .margin({ bottom: 4 })
              }
              if (feed.type === 'recommend' && feed.bookTitle) {
                Text('推荐书籍：《' + feed.bookTitle + '》')
                  .fontSize(13)
                  .fontColor('#3B82F6')
                  .margin({ bottom: 4 })
              }
              if (feed.type === 'review' && feed.bookTitle) {
                Text('书名：《' + feed.bookTitle + '》')
                  .fontSize(13)
                  .fontColor('#3B82F6')
                  .margin({ bottom: 4 })
              }
              if (feed.type === 'art' && feed.image) {
                Image(feed.image)
                  .width(120)
                  .height(80)
                  .borderRadius(8)
                  .margin({ bottom: 4 })
              }

              // 点赞评论区
              Row() {
                // 点赞按钮
                Row() {
                  Image(feed.liked ? $r('app.media.ic_like_filled') : $r('app.media.ic_like'))
                    .width(20)
                    .height(20)
                    .onClick(() => this.toggleLike(feed.id))
                  Text(feed.likes.toString())
                    .fontSize(13)
                    .fontColor(feed.liked ? '#EF4444' : '#6B7280')
                    .margin({ left: 4, right: 12 })
                }
                // 评论按钮
                Row() {
                  Image($r('app.media.ic_comment'))
                    .width(20)
                    .height(20)
                    .onClick(() => {
                      // 预留评论弹窗或跳转
                    })
                  Text(feed.comments.toString())
                    .fontSize(13)
                    .fontColor('#6B7280')
                    .margin({ left: 4 })
                }
                Blank()
              }
              .margin({ top: 4 })
            }
            .padding({ top: 12, bottom: 12, left: 16, right: 16 })
            .backgroundColor('#e6f9e6')
            .borderRadius(10)
            .margin({ bottom: 10 })
          }
        })
      }
      .width('100%')
      .backgroundColor('#F9FAFB')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#fff')
  }
}