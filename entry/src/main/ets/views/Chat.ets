import common from '@ohos.app.ability.common'
// 内联颜色常量，避免模块导入问题
class Colors {
  // 主色调
  static readonly PRIMARY = '#3B82F6'
  static readonly PRIMARY_LIGHT = '#60A5FA'
  static readonly PRIMARY_DARK = '#2563EB'

  // 背景色
  static readonly BACKGROUND_PRIMARY = '#FFFFFF'
  static readonly BACKGROUND_SECONDARY = '#F9FAFB'
  static readonly BACKGROUND_TERTIARY = '#F3F4F6'

  // 文字颜色
  static readonly TEXT_PRIMARY = '#1F2937'
  static readonly TEXT_SECONDARY = '#6B7280'
  static readonly TEXT_TERTIARY = '#9CA3AF'
  static readonly TEXT_INVERSE = '#FFFFFF'

  // 边框颜色
  static readonly BORDER_LIGHT = '#E5E7EB'
  static readonly BORDER_MEDIUM = '#D1D5DB'

  // 状态颜色
  static readonly SUCCESS = '#10B981'
  static readonly ERROR = '#EF4444'
  static readonly WARNING = '#F59E0B'
  static readonly INFO = '#3B82F6'

  // 特殊用途颜色
  static readonly ONLINE_INDICATOR = '#10B981'
  static readonly UNREAD_BADGE = '#EF4444'
  static readonly BOOK_INFO = '#3B82F6'
}

// 定义聊天项接口
interface ChatItem {
  id: string
  name: string
  avatar: Resource
  lastMessage: string
  time: string
  unreadCount: number
  isOnline: boolean
  bookInfo?: string
}

// 定义路由参数接口
interface ChatDetailParams extends Record<string, Object> {
  chatId: string
  chatName: string
  chatAvatar: Resource
  bookInfo: string
  isGroup: boolean
}

// 定义Ability启动选项接口
interface AbilityStartOptions {
  bundleName: string
  abilityName: string
  parameters: Record<string, Object>
}

@Component
export struct Chat {
  @State searchText: string = ''
  @State isSearching: boolean = false

  // 页面路由控制器
  private router: common.UIAbilityContext = getContext(this) as common.UIAbilityContext

  // 模拟聊天数据
  private chatList: ChatItem[] = [
    {
      id: '1',
      name: '林书雅',
      avatar: $r("app.media.linshuya"),
      lastMessage: '《百年孤独》的魔幻现实主义真的很震撼',
      time: '14:30',
      unreadCount: 2,
      isOnline: true,
      bookInfo: '共同阅读：《百年孤独》'
    },
    {
      id: '2',
      name: '王墨轩',
      avatar: $r("app.media.wangmoxuan"),
      lastMessage: '明天读书会讨论《红楼梦》',
      time: '12:15',
      unreadCount: 0,
      isOnline: false,
      bookInfo: '共同阅读：《红楼梦》'
    },
    {
      id: '3',
      name: '书香阁读书群',
      avatar: $r("app.media.group"),
      lastMessage: '李书友：分享了一篇关于《三体》的读后感',
      time: '09:45',
      unreadCount: 5,
      isOnline: true,
      bookInfo: '群聊 · 科幻文学爱好者'
    },
    {
      id: '4',
      name: '苏文心',
      avatar: $r("app.media.suwenxin"),
      lastMessage: '《活着》这本书太催泪了',
      time: '昨天',
      unreadCount: 1,
      isOnline: true,
      bookInfo: '共同阅读：《活着》'
    },
    {
      id: '5',
      name: '陈书虫',
      avatar: $r("app.media.chenshuchong"),
      lastMessage: '推荐你看《人类简史》',
      time: '昨天',
      unreadCount: 0,
      isOnline: false,
      bookInfo: '共同阅读：《人类简史》'
    }
  ]

  build() {
    Column() {
      // 顶部导航栏
      Row() {
        Text('书友')
          .fontSize(20)
          .fontColor(Colors.TEXT_PRIMARY)
          .fontWeight(600)

        Blank()

        Row() {
          Image($r('app.media.ic_search'))
            .width(24)
            .height(24)
            .margin({ right: 16 })
            .onClick(() => {
              this.isSearching = true
            })

          Image($r('app.media.ic_add'))
            .width(24)
            .height(24)
            .onClick(() => {
              this.showAddOptions()
            })
        }
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })
      .backgroundColor(Colors.BACKGROUND_PRIMARY)
      .border({ width: { bottom: 1 }, color: Colors.BORDER_LIGHT })

      // 搜索框
      if (this.isSearching) {
        Row() {
          TextInput({ placeholder: '搜索书友或群聊' })
            .width('100%')
            .height(36)
            .backgroundColor(Colors.BACKGROUND_TERTIARY)
            .borderRadius(18)
            .padding({ left: 16, right: 16 })
            .onChange((value: string) => {
              this.searchText = value
            })

          Text('取消')
            .fontSize(16)
            .fontColor(Colors.PRIMARY)
            .margin({ left: 12 })
            .onClick(() => {
              this.isSearching = false
              this.searchText = ''
            })
        }
        .padding({ left: 16, right: 16, top: 8, bottom: 8 })
      }

      // 聊天列表
      List() {
        ForEach(this.chatList, (item: ChatItem) => {
          ListItem() {
            this.ChatItem(item)
          }
        })
      }
      .width('100%')
      .height('100%')
      .layoutWeight(1)
      .backgroundColor(Colors.BACKGROUND_SECONDARY)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Colors.BACKGROUND_PRIMARY)
  }

  @Builder
  ChatItem(item: ChatItem) {
    Row() {
      // 头像区域
      Stack() {
        Image(item.avatar)
          .width(48)
          .height(48)
          .borderRadius(24)
          .backgroundColor(Colors.BORDER_LIGHT)

        // 在线状态指示器
        if (item.isOnline) {
          Circle()
            .width(12)
            .height(12)
            .fill(Colors.ONLINE_INDICATOR)
            .position({ x: 36, y: 36 })
            .border({ width: 2, color: Colors.TEXT_INVERSE })
        }
      }
      .margin({ right: 12 })

      // 聊天信息区域
      Column() {
        Row() {
          Text(item.name)
            .fontSize(16)
            .fontColor(Colors.TEXT_PRIMARY)
            .fontWeight(500)

          Blank()

          Text(item.time)
            .fontSize(12)
            .fontColor(Colors.TEXT_TERTIARY)
        }
        .width('100%')
        .margin({ bottom: 4 })

        Row() {
          Column() {
            Text(item.lastMessage)
              .fontSize(14)
              .fontColor(Colors.TEXT_SECONDARY)
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })

            if (item.bookInfo) {
              Text(item.bookInfo)
                .fontSize(12)
                .fontColor(Colors.BOOK_INFO)
                .margin({ top: 2 })
            }
          }
          .layoutWeight(1)

          // 未读消息数量
          if (item.unreadCount > 0) {
            Text(item.unreadCount.toString())
              .fontSize(12)
              .fontColor(Colors.TEXT_INVERSE)
              .backgroundColor(Colors.UNREAD_BADGE)
              .borderRadius(10)
              .width(20)
              .height(20)
              .textAlign(TextAlign.Center)
              .margin({ left: 8 })
          }
        }
        .width('100%')
      }
      .layoutWeight(1)
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor("#e6f9e6")
    .onClick(() => {
      this.navigateToChatDetail(item)
    })
  }

  // 导航到聊天详情页面
  private navigateToChatDetail(item: ChatItem): void {
    // 构建路由参数
    const params: ChatDetailParams = {
      chatId: item.id,
      chatName: item.name,
      chatAvatar: item.avatar,
      bookInfo: item.bookInfo ? item.bookInfo : '',
      isGroup: item.name.includes('群') || item.name.includes('读书会')
    }

    // 导航到聊天详情页面
    const abilityOptions: AbilityStartOptions = {
      bundleName: 'com.example.cloudbookchat',
      abilityName: 'ChatDetailAbility',
      parameters: params
    }

    this.router.startAbility(abilityOptions).then(() => {
      console.log(`成功导航到与 ${item.name} 的聊天页面`)
    }).catch((error: Error) => {
      console.error(`导航失败: ${error.message}`)
      // 如果路由失败，可以显示提示或使用其他导航方式
      this.showToast(`正在进入与 ${item.name} 的聊天...`)
    })
  }

  // 显示添加选项
  private showAddOptions(): void {
    // 这里可以实现添加好友、创建群聊等功能
    this.showToast('添加功能开发中...')
  }

  // 显示提示信息
  private showToast(message: string): void {
    // 简单的提示实现，实际项目中可以使用更完善的Toast组件
    console.log(`Toast: ${message}`)
  }
}