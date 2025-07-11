import { CommonTitle } from './UIComponent';
@Builder
function ChatDetailBuilder()
{
  ChatDetail()
}



interface Message {
  id: number;
  sender: string;
  avatar: Resource;
  content: string;
  isSelf: boolean;
}


@Preview
@Component
export struct ChatDetail {
  @Consume pageInfos: NavPathStack
  @State messages: Message[] = [
    {
      id: 1,
      sender: '林小月',
      avatar: $r('app.media.linshuya'),
      content: '这本书真的很有意思，魔幻现实主义的写法让人着迷',
      isSelf: false
    },
    {
      id: 2,
      sender: '我',
      avatar: $r('app.media.user_avatar'),
      content: '是的，马尔克斯的笔法太神奇了，每个人物都栩栩如生',
      isSelf: true
    }
  ];
  @State inputText: string = '';

  build() {
    NavDestination() {
      Column() {
        // 顶部标题栏
        CommonTitle({
          title: '《百年孤独》',
          isShowBack: true,
          onBack: () => {
            this.pageInfos.pop()
          }
        })
          .margin({ bottom: 8 })

        // 当前阅读进度
        Row() {
          Image($r('app.media.book_bainian')).width(40).height(56).borderRadius(4)
          Column() {
            Text('《百年孤独》').fontSize(16).fontWeight(500)
            Text('正在阅读: 第127页').fontSize(12).fontColor('#6B7280').margin({ top: 2 })
          }.margin({ left: 10 })
        }
        .padding({
          left: 16,
          right: 16,
          top: 8,
          bottom: 8
        })
        .backgroundColor('#F7FAFC')
        .borderRadius(8)
        .margin({ bottom: 8 })

        // 聊天消息区
        List() {
          ForEach(this.messages, (msg: Message) => {
            ListItem() {
              Row() {
                if (!msg.isSelf) {
                  Image(msg.avatar).width(32).height(32).borderRadius(16)
                }
                Column() {
                  Text(msg.content)
                    .fontSize(15)
                    .fontColor(msg.isSelf ? '#22223B' : '#22223B')
                    .backgroundColor(msg.isSelf ? '#E0E7FF' : '#F3F4F6')
                    .borderRadius(8)
                    .padding({
                      left: 12,
                      right: 12,
                      top: 8,
                      bottom: 8
                    })
                }
                .margin({ left: msg.isSelf ? 40 : 8, right: msg.isSelf ? 8 : 40 })

                if (msg.isSelf) {
                  Image(msg.avatar).width(32).height(32).borderRadius(16)
                }
              }
              .justifyContent(msg.isSelf ? FlexAlign.End : FlexAlign.Start)
              .width('100%')
              .margin({ top: 6, bottom: 6 })
            }
          })
        }
        .layoutWeight(1)
        .backgroundColor('#fff')
        .padding({ left: 8, right: 8 })

        // 消息输入区
        Row() {
          TextInput({ placeholder: '发送消息…', text: this.inputText })
            .onChange((v: string) => this.inputText = v)
            .width('80%')
            .height(40)
            .backgroundColor('#F3F4F6')
            .borderRadius(20)
            .padding({ left: 16, right: 16 })
          Button('发送')
            .width('18%')
            .height(40)
            .backgroundColor('#3B82F6')
            .fontColor('#fff')
            .borderRadius(20)
            .fontSize(15)
            .margin({ left: 8 })
            .enabled(this.inputText.trim().length > 0)
            .onClick(() => {
              if (this.inputText.trim().length > 0) {
                this.messages.push({
                  id: this.messages.length + 1,
                  sender: '我',
                  avatar: $r('app.media.user_avatar'),
                  content: this.inputText,
                  isSelf: true
                });
                this.inputText = '';
              }
            })
        }
        .padding({
          left: 12,
          right: 12,
          top: 8,
          bottom: 12
        })
        .backgroundColor('#fff')
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F7FAFC')
    }.hideTitleBar( true)
  }
}