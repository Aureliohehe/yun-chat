//首选项的读取数据
import { preferences } from '@kit.ArkData'
import { current_user, Record_Update_EventName, WeChectKey, WeChectPer, weChect_UserRecordKey } from '../const'
import { CurrentUser, DefaultUserList, userInfoModel } from '../modles/UserInfo'
import { JSON } from '@kit.ArkTS'
import { MessageInfo, MessageInfoModel } from '../modles/message'
import json from '@ohos.util.json'
import { promptAction } from '@kit.ArkUI'
import { emitter } from '@kit.BasicServicesKit'
import { FileCommon } from './files_oprate'

//实现单利
export class WeChectStore{
  static context:Context
  //获取首选项仓库
    static getWeChectStore(){
      return preferences.getPreferencesSync(WeChectStore.context||getContext(),{name:WeChectKey})
    }
    // 获取微信联系人
  static getWeChectPer(){
    const store = WeChectStore.getWeChectStore()
    return JSON.parse(store.getSync(WeChectPer,JSON.stringify(DefaultUserList)) as string)as userInfoModel[]
  }
  //获取当前用户
  static getNowUser(){
    const store = WeChectStore.getWeChectStore()
    return JSON.parse(store.getSync(current_user,JSON.stringify(CurrentUser)) as string)as userInfoModel
  }

  // 获取我和某个人的聊天记录的仓库
  static getWechectMessageStore(userId:number){
    return preferences.getPreferencesSync(getContext(),{
      name:`${weChect_UserRecordKey}_${userId}`
    })
  }

  //获取我和某个人的聊天记录
  static getWechectMessages(userId:number){
    const store = WeChectStore.getWechectMessageStore(userId)
    const allRecord=store.getAllSync() as object
    if(allRecord){
      const list = Object.values(allRecord).map((item:string)=>JSON.parse(item)as MessageInfoModel)
      // AlertDialog.show({message:JSON.stringify(allRecord)})
      list.sort((a,b)=>a.sendTime-b.sendTime)
      return list
    }else{
      return []
    }
  }

  // 删除我和某个人的聊天记录
  static async  delWechectMessages(userId:number){
    const list=WeChectStore.getWechectMessages(userId)
    list.forEach((item)=>{
      if(item.sourceFilePath){
        FileCommon.delFilePath(item.sourceFilePath)
      }
    })
    preferences.deletePreferences(getContext(),{name:`${weChect_UserRecordKey}_${userId}`})
  }


  // 添加一条我和某个人的聊天记录
  static async  addChatMessage(userId:number,message:MessageInfoModel) {
    const store = WeChectStore.getWechectMessageStore(userId)
    store.putSync(`${message.id}`,JSON.stringify(message))
    await store.flush()//写入磁盘
    emitter.emit(Record_Update_EventName)
  }

  // 删除一条我和某个人的聊天记录
  static async  delChatMessage(userId:number,messageId:string) {
    const store =  WeChectStore.getWechectMessageStore(userId)
    store.deleteSync(messageId)
    await store.flush()
    emitter.emit(Record_Update_EventName)
  }

  //获取联系人聊天记录的最后一条
  static getLastPersonMsssages(){
    const users=WeChectStore.getWeChectPer()
    const list:MessageInfoModel[]=[]
    users.forEach((p)=>{
      const user_message=WeChectStore.getWechectMessages(p.userId)
      if(user_message.length>0){
        list.push(user_message[user_message.length-1])
      }
    })
    if(list.length>0){
      list.sort((a:MessageInfoModel,b:MessageInfoModel)=>b.sendTime-a.sendTime)
      return list
    }else {
      return []
    }
  }
}