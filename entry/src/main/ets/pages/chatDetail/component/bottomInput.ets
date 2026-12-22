import { VoiceRecordEnum } from '../../../modles/Voice'
import { vioceInput } from './vioceInput'
import display from '@ohos.display'
import { promptAction } from '@kit.ArkUI'
import { abilityAccessCtrl, bundleManager, common } from '@kit.AbilityKit'
import { AudioCapture } from '../../../utils/audio_recorder'
import { FileCommon } from '../../../utils/files_oprate'
import { MessageInfo, MessageInfoModel, messageTypeEnum } from '../../../modles/message'
import { userInfoModel, userInfo } from '../../../modles/UserInfo'
import { current_user } from '../../../const';
import { fileIo, picker } from '@kit.CoreFileKit'
import { popupItem } from '../../../modles/PopupData'
import { photoAccessHelper } from '@kit.MediaLibraryKit'
import { JSON, util } from '@kit.ArkTS'
import cameraPicker  from '@ohos.multimedia.cameraPicker';
import camera from '@ohos.multimedia.camera';
import { location } from './location'
import { VoiceTranslate } from '../../../utils/voiceTranslate'

@Component
export struct bottomInput {
  @State showVoice: boolean = false
  @State messageText: string = ""
  @State anshuShowVoice: boolean = false
  @Provide voiceState: VoiceRecordEnum = VoiceRecordEnum.RecordIng
  @State screenWidth: number = 0
  @State screenHeight: number = 0
  tempAudioPath: string = "" //记录录音文件的位置
  @State voiceTime: number = 0
  @State timer: number = -1
  @Consume person: userInfoModel
  @State showMap:boolean=false
  @StorageProp(current_user)
  NowUser: userInfoModel = new userInfoModel({} as userInfo)
  @State nowLocation:string=""
  @Provide VoiceTrans:string=""
  async sendPhoto() {
    // 打开相册
    // picker的图片选择相关方法在api12已经废弃，用photoAccessHelper替代
    const photo = new photoAccessHelper.PhotoViewPicker()
    const res = await photo.select({
      maxSelectNumber: 9,
      MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE || photoAccessHelper.PhotoViewMIMETypes.VIDEO_TYPE
    })
    let messageList: MessageInfoModel[] = []
    //已选择的图片的本地地址
    res.photoUris.forEach((url) => {
      // url地址拷贝到本地记录
      const file = fileIo.openSync(url, fileIo.OpenMode.READ_ONLY) //相册的文件对象
      const fileName = getContext().filesDir + "/" + "img" + util.generateRandomUUID() + ".jpg"
      fileIo.copyFileSync(file.fd, fileName) //将相册内容拷贝到沙箱目录
      let message = new MessageInfoModel({
        connectUser: this.person,
        sendUser: this.NowUser,
        sourceFilePath: fileName,
        messageContent: "[图片]",
        messageType: messageTypeEnum.IMAGE
      } as MessageInfo)
      messageList.push(message)
      fileIo.closeSync(file.fd) //关闭文件以至于不浪费性能
    })
    this.sendPhotoMeaaage(messageList)
    animateTo({ duration: 150 }, () => {
      this.showBottomCard = false
    })
  }

  async openCamera() {
    const result= await cameraPicker.pick(getContext(),
      [cameraPicker.PickerMediaType.PHOTO, cameraPicker.PickerMediaType.VIDEO],
      { cameraPosition: camera.CameraPosition.CAMERA_POSITION_BACK });
    AlertDialog.show({ message: JSON.stringify(result) })
    let currentFile:String="jpg"
    let filePath=getContext().filesDir + "/img"+util.generateRandomUUID()+'.'
    let  messageType: messageTypeEnum=messageTypeEnum.IMAGE
    let messageContent:string="[图片]"
    if(result.mediaType===cameraPicker.PickerMediaType.PHOTO){

    }else if(result.mediaType==="video"){
      currentFile="mp4"
      messageType=messageTypeEnum.VIDEO
      messageContent="[视频]"
    }
    filePath=filePath+currentFile
    const file=fileIo.openSync(result.resultUri,fileIo.OpenMode.READ_ONLY)
    fileIo.copyFileSync(file.fd,filePath)
    fileIo.closeSync(file.fd)
    this.sendPhotoMeaaage([new MessageInfoModel({
      connectUser: this.person,
      sendUser: this.NowUser,
      sourceFilePath: filePath,
      messageContent: messageContent,
      messageType: messageType
    } as MessageInfo)])
    animateTo({duration:150},()=>{
      this.showBottomCard=false
    })
  }
  @Builder getLocation(){
    Stack({alignContent:Alignment.Top}){
      location({nowLocation:$nowLocation})
      Row(){
        Text("取消")
          .fontColor($r("app.color.text_second"))
          .onClick(()=>{
            this.showMap=false
          })
        Button("确认")
          .type(ButtonType.Normal)
          .borderRadius(4)
          .backgroundColor($r("app.color.primary"))
          .height(30)
          .width(60)
          .onClick(()=>{
            // 发送消息
            if(this.nowLocation){
              this.sendMessage(this.nowLocation)
              this.nowLocation=""
              this.showMap=false
            }
          })
      }
      .width("100%")
      .height(60)
      .padding({
        left:20,
        right:20
      })
      .margin({
        top:50
      })
      .justifyContent(FlexAlign.SpaceBetween)
    }
  }
  @State
  bottomList: popupItem[] = [
    {
      icon: '/assesst/wechect/bottomInput/pictureInput.svg',
      title: '照片',
      itemClick: () => {
        // 发送照片 打开相册 发送照片
        this.sendPhoto()
      }
    }, {
    icon: '/assesst/wechect/bottomInput/photoInput.svg',
    title: '拍摄',
    itemClick: () => {
      // 打开相机拍照
      this.openCamera()
    }

  }, {
    icon: '/assesst/wechect/bottomInput/location.svg',
    title: '位置',
    itemClick:()=>{
      this.showMap=true
    }

  }, {
    icon: '/assesst/wechect/bottomInput/voiceInput.svg',
    title: '语音输入',

  }, {
    icon: '/assesst/wechect/bottomInput/collection.svg',
    title: '收藏',

  }, {
    icon: '/assesst/wechect/bottomInput/personalInfo.svg',
    title: '个人名片',

  }, {
    icon: '/assesst/wechect/bottomInput/fileInput.svg',
    title: '文件',

  }, {
    icon: '/assesst/wechect/bottomInput/musicInput.svg',
    title: '音乐',
  }
  ]
  @State
  showBottomCard: boolean = false // 显示底部
  textInputCotroller: TextInputController = new TextInputController()

  @Builder
  getVoiceInput() {
    Column() {
      vioceInput()
    }
  }

  @Builder
  getBottomCard(item: popupItem) {
    Column() {
      Column() {
        Image(item.icon)
          .width(30)
          .height(30)
          .fillColor($r('app.color.brand'))
      }
      .backgroundColor($r('app.color.paper_surface'))
      .width(56)
      .aspectRatio(1)
      .borderRadius(14)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)

      Text(item.title)
        .fontSize(12)
        .fontColor($r('app.color.text_second'))
        .margin({
          top: 10
        })
    }.layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
    .onClick(() => {
      item.itemClick && item.itemClick()
    })
  }

  async getScreenWidth() {
    const res = await display.getAllDisplays()
    if (res && res.length) {
      this.screenWidth = px2vp(res[0].width)
      this.screenHeight = px2vp(res[0].height)
    }
  }

  aboutToAppear(): void {
    this.getScreenWidth()
    AudioCapture.init() //初始话录音配置
  }

  aboutToDisappear(): void {
    AudioCapture.relase() //释放资源
  }

  begainJiShi() {
    this.timer = setInterval(() => {
      this.voiceTime++
    }, 1000)
  }

  endJiShi() {
    clearInterval(this.timer)
  }

  // 检查权限
  checkPermission() {
    const result =
      bundleManager.getBundleInfoForSelfSync(bundleManager.BundleFlag.GET_BUNDLE_INFO_WITH_APPLICATION) //获取ApplicationInfo后获取应用的tokenId
    const manager = abilityAccessCtrl.createAtManager() //创建一个manager
    const status = manager.checkAccessTokenSync(result.appInfo.accessTokenId, "ohos.permission.MICROPHONE") //检查是否开启权限
    // result.appInfo.accessTokenId是应用的tokenId
    //拿到当前的麦克风权限 允许、不允许
    if (status === abilityAccessCtrl.GrantStatus.PERMISSION_DENIED) {
      // 此处是拒绝
      // 此时此刻是无法录音且无法再申请了
      // 打开系统设置页面手动打开权限
      // ability 传参数 打开设置页
      const context = getContext() as common.UIAbilityContext //将上下文断言成UIAbilityContext才可以启动ability
      context.startAbility({
        bundleName: "com.huawei.hmos.settings",
        abilityName: "com.huawei.hmos.settings.MainAbility",
        uri: "application_info_entry",
        parameters: {
          pushParams: result.name//打开具体的应用名称
        }
      })
    } else {
      //此处是同意
      this.anshuShowVoice = true
      //开始收音
      this.beginCollectVoice()
    }
  }

  beginCollectVoice() {
    this.begainJiShi()
    this.tempAudioPath = FileCommon.createAudioFile() //创建音频文件
    AudioCapture.start(this.tempAudioPath) //开始录音了
  }

  //发送文本的方法
  sendMessage: (text: string) => void = () => {
  }
  //发送音频消息
  sendVoiceMeaaage: (item: MessageInfoModel) => void = () => {

  }
  //发送图片消息
  sendPhotoMeaaage: (list: MessageInfoModel[]) => void = () => {

  }

  //录音松手逻辑
  stopCollectVoice() {
    this.anshuShowVoice = false //关闭语音输入组件
    AudioCapture.stateIng = false
    AudioCapture.stop()
    this.endJiShi()
    if (this.voiceState === VoiceRecordEnum.Cancel) {
      FileCommon.delFilePath(this.tempAudioPath)
      this.voiceTime = 0
    }
    if (this.voiceState === VoiceRecordEnum.RecordIng) {
      if (this.voiceTime < 1) {
        promptAction.showToast({ message: "录音商场不足一秒" })
        FileCommon.delFilePath(this.tempAudioPath)
        return
      }
      // 发送语音
      this.sendVoice()
      //创建对应的语音 发送
    }
    if (this.voiceState === VoiceRecordEnum.Transfer) {
      // 转化语音为文本

    }
  }

  // 发送语音
  sendVoice() {
    const obj = new MessageInfoModel({
      duration: this.voiceTime,
      messageContent: `[语音]'${this.voiceTime}`,
      messageType: messageTypeEnum.AUDIO,
      connectUser: this.person,
      sendUser: this.NowUser,
      sourceFilePath: this.tempAudioPath
    } as MessageInfo)
    this.voiceTime = 0
    this.tempAudioPath = ""
    this.sendVoiceMeaaage(obj)
  }

  build() {
    Column() {
      Row({ space: 5 }) {
        Image(this.showVoice ? "/assesst/wechect/textInput.svg" : "/assesst/wechect/voiceBottom.svg")
          .width(30)
          .aspectRatio(1)
          .onClick(() => {
            this.showVoice = !this.showVoice
            if (this.showBottomCard) {
              animateTo({ duration: 150 }, () => {
                this.showBottomCard = false
              })
            }
          })
        if (this.showVoice) {
          Text("按住说话")
            .height(40)
            .textAlign(TextAlign.Center)
            .layoutWeight(1)
            .borderRadius(12)
            .backgroundColor($r('app.color.paper_surface'))
            .stateStyles({
              pressed: {
                .backgroundColor($r("app.color.paper_secondary"))
              },
              normal: {
                .backgroundColor($r("app.color.paper_surface"))
              }
            })
            .gesture(
              GestureGroup(GestureMode.Parallel, LongPressGesture()
                .onAction(() => {
                  //检查是否有录音权限
                  this.checkPermission()
                })
                .onActionEnd(() => {
                  // this.anshuShowVoice = false
                  this.stopCollectVoice()
                  this.voiceState = VoiceRecordEnum.RecordIng
                }),
                PanGesture()
                  .onActionUpdate((event) => {
                    if (event.fingerList[0].globalY > this.screenHeight - 100) {
                      this.voiceState = VoiceRecordEnum.RecordIng
                    } else {
                      if (event.fingerList[0].globalX > this.screenWidth / 2) {
                        this.voiceState = VoiceRecordEnum.Transfer
                        //开始识别
                        VoiceTranslate.voiceToText(this.tempAudioPath,(res)=>{
                          this.VoiceTrans=res//识别出来的文本
                        })
                      } else {
                        this.voiceState = VoiceRecordEnum.Cancel
                      }
                    }
                  })

              )

            )
        } else {
          TextInput({ text: $$this.messageText, controller: this.textInputCotroller })
            .maxLines(5)
            .fontSize(15)
            .fontColor($r('app.color.ink_primary'))
            .layoutWeight(1)
            .borderRadius(12)
            .backgroundColor($r('app.color.paper_surface'))
            .onSubmit(() => {
              if (this.messageText) {
                this.sendMessage(this.messageText)
                this.messageText = ""
              }
            })// .onFocus()不能用因为只能触发一次
            .onClick(() => {
              if (this.showBottomCard) {
                animateTo({ duration: 150 }, () => {
                  this.showBottomCard = false
                })
              }
            })
        }
        if (this.messageText) {
          Text("发送")
            .animation({
              duration: 100
            })
            .width(48)
            .height(36)
            .textAlign(TextAlign.Center)
            .backgroundColor($r("app.color.brand"))
            .borderRadius(10)
            .fontColor(Color.White)
            .fontSize(13)
            .onClick(() => {
              if (this.messageText) {
                this.sendMessage(this.messageText)
                this.messageText = ""
              }
            })
        } else {
          Image("/assesst/wechect/addBottom.svg")
            .width(30)
            .aspectRatio(1)
            .onClick(() => {
              animateTo({ duration: 150 }, () => {
                this.showBottomCard = !this.showBottomCard
                this.textInputCotroller.stopEditing() //控制文本输入为停止输入
              })
            })
        }
      }
      .justifyContent(FlexAlign.SpaceBetween)
      .width("100%")
      .height(60)
      .padding({
        top: 5,
        bottom: 5,
        left: 10,
        right: 10
      })
      .backgroundColor($r('app.color.paper_surface'))
      .borderWidth({ top: 1 })
      .borderColor($r('app.color.divider'))
      .bindContentCover($$this.anshuShowVoice, this.getVoiceInput(), {
        modalTransition: ModalTransition.NONE
      })

      if (this.showBottomCard) {
        // 底部结构
        GridRow({ columns: 4 }) {
          ForEach(this.bottomList, (item: popupItem) => {
            GridCol() {
              this.getBottomCard(item)
            }.height(100)
          })
        }
        .backgroundColor($r('app.color.paper_secondary'))
        .width('100%')
      }
    }
    .bindContentCover($$this.showMap,this.getLocation())
  }
}