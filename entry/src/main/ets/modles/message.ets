import { userInfo, userInfoModel } from './UserInfo'
import { util } from '@kit.ArkTS'

export interface MessageInfo {
  id:string//标识
  sendUser:userInfo//这条信息的发送者
  connectUser:userInfo//这条信息的归属者
  messageContent:string//消息内容 文本信息 [图片] [语音‘7]
  sendTime:number//发生时间
  // 消息类型
  messageType:messageTypeEnum
  sourceFilePath:string //音频、图片、视频地址
  // 当前音频或者视频的长度
  duration:number
}

export enum messageTypeEnum{
  TEXT,//文本
  IMAGE,//图片
  VIDEO,//视频
  AUDIO,//音频
  LOCATION,//定位
  LINK//链接
}

export class MessageInfoModel implements MessageInfo {
  id: string = ''
  sendUser: userInfo = new userInfoModel({} as userInfo)
  connectUser: userInfo = new userInfoModel({} as userInfo)
  messageContent: string = ''
  sendTime: number = 0
  messageType: messageTypeEnum = messageTypeEnum.TEXT
  sourceFilePath: string = ''
  duration: number = 0

  constructor(model: MessageInfo) {
    this.id = model.id || util.generateRandomUUID() //生成id
    this.sendUser = model.sendUser
    this.connectUser = model.connectUser
    this.messageContent = model.messageContent
    this.sendTime = model.sendTime || Date.now()
    this.messageType = model.messageType || messageTypeEnum.TEXT
    this.sourceFilePath = model.sourceFilePath
    this.duration = model.duration
  }
}
