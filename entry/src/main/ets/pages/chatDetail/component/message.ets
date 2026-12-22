import { current_user } from '../../../const'
import { MessageInfo, MessageInfoModel, messageTypeEnum } from '../../../modles/message'
import { userInfo, userInfoModel } from '../../../modles/UserInfo'
import { faceDetector } from '@kit.CoreVisionKit'
import { popupItem } from '../../../modles/PopupData'
import { AudioRenderer } from '../../../utils/audio_renderder'
import { promptAction } from '@kit.ArkUI'
import { fileIo } from '@kit.CoreFileKit'
import { FileCommon } from '../../../utils/files_oprate'
import { VoiceTranslate } from '../../../utils/voiceTranslate'

@Component
@Preview
export struct message {
  @Require
  @Prop message: MessageInfoModel = new MessageInfoModel({} as MessageInfo)
  @StorageProp(current_user)
  NowUser: userInfoModel = new userInfoModel({} as userInfo)
  @State ifMe: boolean = this.NowUser.userId === this.message?.sendUser?.userId
  @State isAhowPopup: boolean = false
  @State VoiceText:string=""
  delMessage: () => void = () => {
  }
  preViewImg: () => void = () => {
  }
  videoConCtrl:VideoController=new VideoController()
  @State voiceState: AnimationStatus = AnimationStatus.Initial
  @State
  popupList: popupItem[] = [{
    title: '听筒播放',
    icon: "/assesst/wechect/message_ttbf.svg"
  },
    {
      title: '收藏',
      icon: "/assesst/wechect/message_shoucang.svg"
    }, {
      title: '转文字',
      icon: "/assesst/wechect/message_zhuanwenzi.svg",
      itemClick:()=>{
        VoiceTranslate.voiceToText(this.message.sourceFilePath,(res)=>{
          this.VoiceText=res
        })
      }
    }, {
      title: '删除',
      icon: "/assesst/wechect/message_delete.svg",
      itemClick: () => {
        this.delMessage()
        if (this.message.sourceFilePath) {
          FileCommon.delFilePath(this.message.sourceFilePath)
        }
      }
    }, {
      title: '多选',
      icon: "/assesst/wechect/message_selects.svg"
    }, {
      title: '引用',
      icon: "/assesst/wechect/message_yinyong.svg"
    }, {
      title: '提醒',
      icon: "/assesst/wechect/message_tixing.svg"
    }]

  // @State person:userInfoModel=this.message?.connectUser
  @Builder
  getPopup() {
    GridRow({ columns: 5, gutter: 5 }) {
      ForEach(this.popupList, (item: popupItem) => {
        GridCol() {
          Column({ space: 5 }) {
            Image(item.icon)
              .width(18)
              .aspectRatio(1)
            Text(item.title)
              .fontColor(Color.White)
              .fontSize(10)
          }
          .height(50)
        }
        .onClick(() => {
          if (item.itemClick) {
            item.itemClick()
          }
        })

        // .stateStyles({
        //   normal:{
        //     .backgroundColor($r("app.color.popup_back"))
        //   },
        //   pressed:{
        //     .backgroundColor($r("app.color.location_back"))
        //   }
        // })
      })
    }

    .borderRadius(4)
    .padding({
      top: 15,
      left: 10,
      right: 10,
    })
    .width(250)
    .height(120)
  }

  @Builder
  getTextMessage() {
    Row() {
      Text(this.message.messageContent)
        .fontSize(15)
        .lineHeight(22)
        .fontColor(this.ifMe ? Color.White : $r("app.color.ink_primary"))
        .backgroundColor(this.ifMe ? $r("app.color.brand") : $r("app.color.paper_surface"))
        .padding({ left: 12, right: 12, top: 9, bottom: 9 })
        .margin({
          left: 10,
          right: 10
        })
        .gesture(
          LongPressGesture()
            .onAction(() => {
              this.isAhowPopup = true
            })
        )
        .borderRadius(12)
        .stateStyles({
          normal: {
            .backgroundColor(this.ifMe ? $r("app.color.brand") : $r("app.color.paper_surface"))
          },
          pressed: {
            .backgroundColor(this.ifMe ? $r("app.color.brand_dark") : $r("app.color.paper_secondary"))
          }
        })
    }
  }

  @Builder
  getVoiceMessage() {
    Column({space:5}){
      Row({ space: 5 }) {
        Text(`${this.message.duration}'`)
          .fontColor(this.ifMe ? Color.White : $r("app.color.ink_primary"))
          .textAlign(this.ifMe ? TextAlign.End : TextAlign.Start)
          .gesture(
            LongPressGesture()
              .onAction(() => {
                this.isAhowPopup = true
              })
          )

        ImageAnimator()
          .images([
            { src: "/assesst/wechect/yybf3.svg" }, { src: "/assesst/wechect/yybf1.svg" },
            { src: "/assesst/wechect/yybf.svg" }, { src: "/assesst/wechect/yybf3.svg" },
          ])
          .state(this.voiceState)
          .iterations(-1)
          .width(20)
          .height(20)
          .rotate({
            angle: this.ifMe ? 180 : 0
          })
      }
      .onClick(async () => {
        promptAction.showToast({ message: "播放语音" })
        this.voiceState = AnimationStatus.Running
        setTimeout(() => {
          this.voiceState = AnimationStatus.Initial
          promptAction.showToast({message:"播放完毕"})
        }, this.message.duration*1000)
        await AudioRenderer.stop()
        AudioRenderer.start(this.message.sourceFilePath) //播放
      })
      .margin({
        left: 10,
        right: 10
      })
      .padding({
        right: this.ifMe ? 10 : 0,
        left: this.ifMe ? 0 : 10,
        top: 10,
        bottom: 10
      })
      .justifyContent(this.ifMe ? FlexAlign.End : FlexAlign.Start)
      .direction(this.ifMe ? Direction.Ltr : Direction.Rtl)
      .borderRadius(4)
      .stateStyles({
        normal: {
          .backgroundColor(this.ifMe ? $r("app.color.brand") : $r("app.color.paper_surface"))
        },
        pressed: {
          .backgroundColor(this.ifMe ? $r("app.color.brand_dark") : $r("app.color.paper_secondary"))
        }
      })
      .width(this.getVoiceMessageWidth())
      Row() {
      if(this.VoiceText){
        Text(this.VoiceText)
          .fontColor(this.ifMe ? Color.White : $r("app.color.ink_primary"))
          .backgroundColor(this.ifMe ? $r("app.color.brand") : $r("app.color.paper_surface"))
          .padding(10)
          .margin({
            left: 10,
            right: 10
          })
          .borderRadius(4)
          .stateStyles({
            normal: {
              .backgroundColor(this.ifMe ? $r("app.color.brand") : $r("app.color.paper_surface"))
            },
            pressed: {
              .backgroundColor(this.ifMe ? $r("app.color.brand_dark") : $r("app.color.paper_secondary"))
            }
          })
      }

      }
    }
    .alignItems(HorizontalAlign.End)

  }

  @Builder
  getPhotoMessage() {
    Row({ space: 5 }) {
      // 沙箱目录要想显示在image上必须加上file://
      Image("file://" + this.message.sourceFilePath)
        .width(100)
        .height(200)
        .width("100%")
        .enabled(false) //解决，图片 在鸿蒙系统中有动画效果
    }
    .onClick(() => {
      this.preViewImg()
    })
    .gesture(
      LongPressGesture()
        .onAction(() => {
          this.isAhowPopup = true
        })
    )
    .margin({
      right: 10
    })
    .width("40%")
  }

  @Builder
  getVideoMessage() {
    Column() {
      Stack({alignContent:Alignment.Center}){
        Video({src:"file://" + this.message.sourceFilePath,controller:this.videoConCtrl})
          .width(100)
          .height(150)
          .controls(false)
          .borderRadius(4)
          .onPrepared(()=>{
            this.videoConCtrl.setCurrentTime(0.1)//拨到0.1的位置出现首帧图片了

          })
        Image("/assesst/wechect/shipingbofangjian.svg ")
          .width(30)
          .height(30)
      }

    }
    .onClick(()=>{
      this.preViewImg()
    })
    .margin({right:10})
  }

  getVoiceMessageWidth() {
    const minWidth = 20
    const maxWidth = 90
    const width = (this.message.duration / 60) * maxWidth + minWidth
    return width + "%"
  }

  build() {
    Row() {
      Image(this.message.sendUser.avatar)
        .width(40)
        .aspectRatio(1)
        .borderRadius(4)
      Row() {
        Column() {
          if (this.message.messageType === messageTypeEnum.TEXT) {
            this.getTextMessage()
          } else if (this.message.messageType === messageTypeEnum.AUDIO) {
            this.getVoiceMessage()
          } else if (this.message.messageType === messageTypeEnum.IMAGE) {
            this.getPhotoMessage()
          } else if (this.message.messageType === messageTypeEnum.VIDEO) {
            this.getVideoMessage()
          }
        }
        .bindPopup(this.isAhowPopup, {
          builder: this.getPopup(),
          popupColor: $r("app.color.popup_back"),
          backgroundBlurStyle: BlurStyle.NONE, //失焦
          onStateChange: (event) => {
            this.isAhowPopup = event.isVisible //当手指点了其他地方后 关闭状态
          }
        })
      }
      .justifyContent(this.ifMe ? FlexAlign.End : FlexAlign.Start)
      .layoutWeight(6)

      Text()
        .layoutWeight(1)
    }
    .alignItems(VerticalAlign.Top)
    .direction(this.ifMe ? Direction.Rtl : Direction.Ltr)
    .padding({
      left: 20,
      right: 20
    })
    .margin({
      top: 10,
      bottom: 10
    })
    .width("100%")
  }
}