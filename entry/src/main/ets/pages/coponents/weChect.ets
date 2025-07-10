import { MessageInfoModel } from '../../modles/message'
import { WeChectStore } from '../../utils/chat_store'
import { JSON } from '@kit.ArkTS'
import { promptAction, router } from '@kit.ArkUI'
import { emitter } from '@kit.BasicServicesKit'
import { Record_Update_EventName } from '../../const'
import { popupItem } from '../../modles/PopupData'
import { scanBarcode } from '@kit.ScanKit'
import { fileIo } from '@kit.CoreFileKit'

@Component
export struct wechect {
  @State lastList: MessageInfoModel[] = []
  @State
  popList: popupItem[] = [
    {
      title: '发起群聊',
      icon: "/assesst/wechect/xiala/发起群聊.svg"
    },
    {
      title: '添加朋友',
      icon: "/assesst/wechect/xiala/添加朋友.svg"
    },
    {
      title: '扫一扫',
      icon: "/assesst/wechect/xiala/扫一扫.svg",
      itemClick:()=>{
        this.scan()
      }
    },
    {
      title: '收付款',
      icon: "/assesst/wechect/xiala/icon_收付款1.svg",
      itemClick:()=>{
        router.pushUrl({
          url:"pages/pay/pay"
        })
      }
    }
  ]
  async  scan(){//扫码方法，只能真机调试
    const res=await scanBarcode.startScanForResult(getContext(),{})
    //判断值 是否是网址 参数
    AlertDialog.show({message:res.originalValue})//获取扫码结果
  }
  aboutToAppear(): void {
    this.getLastList()
  }
  async getLastList() {
    this.lastList = await WeChectStore.getLastPersonMsssages()
    await emitter.on(Record_Update_EventName,()=>{
      this.lastList = WeChectStore.getLastPersonMsssages()
    })
  }
  translateTime(timeNumber:number){
    const timer=new Date(timeNumber)
    if(timer.getDate()===new Date().getDate()){
      // 显示时分
      return timer.getHours().toString().padStart(2,"0")+":"+timer.getMinutes().toString().padStart(2,"0")
    }else{
      // 显示月日
      return (timer.getMonth()+1).toString().padStart(2,"0")+"月"+timer.getDate().toString().padStart(2,"0")+"日"
    }
  }
  @State ifXinjian:boolean=false
  @Builder getXinjian(){
    Column({space:15}){
      ForEach(this.popList,(item:popupItem)=>{
        Row(){
          Image(item.icon)
            .fillColor(Color.White)
            .width(20)
            .height(20)
          Text(item.title)
            .fontColor(Color.White)
            .layoutWeight(1)
            .textAlign(TextAlign.Center)
        }
        .justifyContent(FlexAlign.SpaceBetween)
        .onClick(()=>{
          if(typeof item.itemClick==="function"){}
          item.itemClick && item.itemClick()
        })
      })
    }
    .backgroundColor("#4d4d4d")
    .width(120)
    .padding(10)

  }
  @Builder
  getRightDel(item:MessageInfoModel){
    Row(){
      Text("删除")
        .fontColor(Color.White)
        .width("100%")
        .textAlign(TextAlign.Center)
        .height("100%")
    }
    .onClick(()=>{
      promptAction.showToast({message:"删除"})
      const index =  this.lastList.findIndex(p=>p.id===item.id)
      if(index>-1){
        this.lastList.splice(index,1)//清除页面缓存
        WeChectStore.delWechectMessages(item.connectUser.userId)//删除磁盘数据
      }
    })
    .padding({
      left:10,
      right:10
    })
    .backgroundColor(Color.Red)
    .width(100)
    .height(60)
  }
  build() {
    Column() {
      Stack({ alignContent: Alignment.End }) {
        Text(`微信(${this.lastList.length})`)
          .width("100%")
          .height(60)
          .textAlign(TextAlign.Center)
        Image("/assesst/wechect/xiala/18-新建.svg")
          .width(30)
          .height(30)
          .margin({
            right:20
          })
          .onClick(()=>{
            this.ifXinjian=true
          })
          .bindPopup(this.ifXinjian,{
            builder:this.getXinjian(),
            onStateChange:(eve)=>{
              this.ifXinjian=eve.isVisible
            },
            popupColor:"#4d4d4d"
          })
      }

      Column() {
        List() {
          ForEach(this.lastList, (item:MessageInfoModel,index:number) => {
            ListItem() {
              Row({ space: 10 }) {
                Image(item.connectUser.avatar)
                  .width(50)
                  .aspectRatio(1)
                  .borderRadius(4)
                Column(){
                  Text(item.connectUser.userName)
                    .textAlign(TextAlign.Start)
                    .width("100%")
                    .fontColor($r("app.color.text_primary"))
                  Text(item.messageContent)
                    .textAlign(TextAlign.Start)
                    .width("100%")
                    .fontColor($r("app.color.text_second"))
                    .fontSize(12)
                    .textOverflow({
                      overflow:TextOverflow.Ellipsis
                    })
                    .maxLines(1)
                }
                .padding({
                  top:5,
                  bottom:5
                })
                .justifyContent(FlexAlign.SpaceBetween)
                .height("100%")
                .layoutWeight(1)
                Text(this.translateTime(item.sendTime))
                  .width(100)
                  .height("100%")
                  .fontColor($r("app.color.text_second"))
                  .fontSize(12)
                  .textAlign(TextAlign.End)
              }
              .height(50)
              .width("100%")
              .padding({
                left: 20,
                right: 20,
              })
              .margin({
                top: 10,
                bottom: 10
              })
            }
            .swipeAction({
              end:{
                builder:this.getRightDel(item)
              }
            })
            .onClick(()=>{
              router.pushUrl({
                url:"pages/chatDetail/Detail",
                params:item.connectUser
              })
            })
            .stateStyles({
              pressed:{
                .backgroundColor($r("app.color.back_color"))
              },
              normal:{
                .backgroundColor(Color.White)
              }
            })
          })
        }
        .backgroundColor(Color.White)
        .divider({
          strokeWidth:1,
          color:$r("app.color.border_color")
        })
        .width("100%")
        .layoutWeight(1)
      }
      .width("100%")
      .layoutWeight(1)
    }
    .width("100%")
    .height("100%")
  }
}