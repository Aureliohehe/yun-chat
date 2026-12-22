import { promptAction, router } from '@kit.ArkUI';
import { current_user } from '../../const';
import { MessageInfo, MessageInfoModel, messageTypeEnum } from '../../modles/message';
import { userInfo, userInfoModel } from '../../modles/UserInfo';
import { AudioRenderer } from '../../utils/audio_renderder';
import { Avplayer } from '../../utils/Avplayer';
import { WeChectStore } from '../../utils/chat_store';
import { getRequestMseeage } from '../../utils/request';
import { VoiceTranslate } from '../../utils/voiceTranslate';
import { preViewImg } from '../coponents/previewDalog';
import { bottomInput } from './component/bottomInput';
import { location } from './component/location';
import { EmptyState } from '../../views/UIComponent';
import { message } from './component/message';

@Entry
@Component
struct Detail {
  scroller: Scroller = new Scroller()
  @State message: string = 'Hello World';
  @Provide person: userInfoModel = new userInfoModel({} as userInfo)
  @StorageProp(current_user)
  NowUser: userInfoModel = new userInfoModel({} as userInfo)
  @State messgaeList: MessageInfoModel[] = []
  @State ifInputing: boolean = false

  diagType:messageTypeEnum=messageTypeEnum.IMAGE
  player:Avplayer=new Avplayer()
  delMessage(message: MessageInfoModel) {
    //内存页面数据
    if (message.id) {
      let index = this.messgaeList.findIndex((item) => item.id === message.id)
      if (index > -1) {
        this.messgaeList.splice(index, 1)
      }
      WeChectStore.delChatMessage(message.connectUser.userId, message.id)
    }
  }

  sendMessage(text: string) {
    let mesage = new MessageInfoModel({
      messageContent: text,
      sendUser: this.NowUser,
      connectUser: this.person,
    } as MessageInfo)
    this.messgaeList.push(mesage)
    this.scroller.scrollEdge(Edge.Bottom)
    WeChectStore.addChatMessage(this.person.userId, mesage) //添加为何xx联系人的消息记录
    setTimeout(() => {
      this.ifInputing = true
      this.messageRes(text)
    }, 1000)
    this.player.play("sendMessage.mp3")
  }

  sendVoiceMeaaage(item: MessageInfoModel) {
    //写入内存
    this.messgaeList.push(item)
    this.scroller.scrollEdge(Edge.Bottom)
    //写入首选项
    promptAction.showToast({message:"发送语音"})
    WeChectStore.addChatMessage(item.connectUser.userId,item)//添加聊天记录
    this.player.play("sendMessage.mp3")
  }
  sendPhotoMeaaage(list:MessageInfoModel[]){
    list.forEach((item)=>{
      //写入内存
      this.messgaeList.push(item)
      this.scroller.scrollEdge(Edge.Bottom)
      promptAction.showToast({message:"发送图片"})
      WeChectStore.addChatMessage(item.connectUser.userId,item)//添加聊天记录
    })
    this.player.play("sendMessage.mp3")
    this.scroller.scrollEdge(Edge.Bottom)
  }
  async messageRes(text: string) {
    try {
      const res = await getRequestMseeage(text)
      let mesage = new MessageInfoModel({
        messageContent: res.content,
        sendUser: this.person,
        connectUser: this.person,
      } as MessageInfo)
      WeChectStore.addChatMessage(this.person.userId, mesage) //添加为何xx联系人的消息记录
      this.messgaeList.push(mesage)
      this.ifInputing = false
      this.scroller.scrollEdge(Edge.Bottom)
      VoiceTranslate.textToVoice("你好呀")//使用小艺语音播报
    } catch (error) {
      this.ifInputing = false
      promptAction.showToast({ message: '回复失败，请稍后重试' })
    }
  }
  onPageShow(): void {
    setTimeout(()=>{
      this.scroller.scrollEdge(Edge.Bottom)
    },10)
  }

  aboutToAppear(): void {
    this.getPerson()
    AudioRenderer.init()//页面创建后初始语音播放器
    this.player.init()
  }
  aboutToDisappear(): void {
    // 销毁audiorenderer的播放实例，销毁逻辑是先暂停再销毁
    this.releaseAudioRenderer()
  }
  async  releaseAudioRenderer(){
    // 由于暂停和销毁都是异步的同时调用会出问题所以销毁得这个逻辑都要用异步操作
    await AudioRenderer.stop()
    AudioRenderer.relase()
}
  getPerson() {
    this.person = router.getParams() as userInfoModel
    this.messgaeList.push(...WeChectStore.getWechectMessages(this.person.userId))
    this.scroller.scrollEdge(Edge.Bottom)
  }
  imgUrl:string=""
  preViewImgCtrl:CustomDialogController=new CustomDialogController({
    builder:preViewImg({url:"file://"+this.imgUrl,showType:this.diagType}),
    customStyle:true
  })
  preViewImg(item:MessageInfoModel){
    this.imgUrl=item.sourceFilePath
    this.preViewImgCtrl.open()
  }
  build() {
    Column() {
      Column() {
        Row() {
          Row() {
            Image($r("app.media.back"))
              .width(24)
              .height(24)
              .fillColor($r('app.color.ink_primary'))
          }
          .width(44)
          .height(44)
          .justifyContent(FlexAlign.Start)
          .alignItems(VerticalAlign.Center)
          .onClick(() => {
            router.back()
          })

          Column({ space: 2 }) {
            Text(this.person.userName)
              .fontSize(17)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.ink_primary'))
              .maxLines(1)
              .textOverflow({ overflow: TextOverflow.Ellipsis })

            Text(this.ifInputing ? '对方正在输入...' : '书友会话')
              .fontSize(11)
              .fontColor(this.ifInputing ? $r('app.color.brand') : $r('app.color.ink_muted'))
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Center)

          Row() {
            Text('···')
              .fontSize(20)
              .fontColor($r('app.color.ink_secondary'))
          }
          .width(44)
          .height(44)
          .justifyContent(FlexAlign.End)
          .alignItems(VerticalAlign.Center)
        }
        .width('100%')
        .height(56)
        .padding({ left: 12, right: 12 })
        .backgroundColor($r('app.color.paper_surface'))
        .alignItems(VerticalAlign.Center)

        Divider()
          .strokeWidth(1)
          .color($r('app.color.divider'))
      }
      .width('100%')
      Column() {
        if (this.messgaeList.length === 0) {
          EmptyState({
            title: '还没有聊天记录',
            description: '发送一条消息，开始和书友交流吧',
            icon: $r('app.media.group')
          })
            .layoutWeight(1)
        } else {
          List({ scroller: this.scroller }) {
            ForEach(this.messgaeList, (item: MessageInfoModel) => {
              ListItem() {
                message({
                  message: item,
                  delMessage: () => {
                    this.delMessage(item)
                  },
                  preViewImg:()=>{
                    this.diagType=item.messageType//告诉预览器当前是什么类型
                    this.preViewImg(item)
                  }
                })
              }
            })
          }
          .onAppear(() => {
            this.scroller.scrollEdge(Edge.Bottom)
          })
          .backgroundColor($r("app.color.back_color"))
          .layoutWeight(1)
        }
      }
      .onAreaChange((oldValue, newValue) => {
        // this.scroller.scrollEdge(Edge.Bottom)
        // promptAction.showToast({message:"宽高改变"})
      })
      .layoutWeight(1)

      bottomInput({
        sendMessage: (text: string) => {
          this.sendMessage(text)
        },
        sendVoiceMeaaage: (item: MessageInfoModel) => {
          this.sendVoiceMeaaage(item)
        },
        sendPhotoMeaaage:(list:MessageInfoModel[])=>{this.sendPhotoMeaaage(list) }
      })
    }
    .height('100%')
    .width('100%')
  }
}