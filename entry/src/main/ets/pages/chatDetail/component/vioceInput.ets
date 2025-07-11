import { VoiceRecordEnum } from '../../../modles/Voice'
import { emitter } from '@kit.BasicServicesKit'

@Component
export struct vioceInput {
  aboutToAppear(): void {
    emitter.on("onBuffer",(res)=>{
      this.calcHeight( res.data?.buffer)
    })
  }
  aboutToDisappear(): void {
    emitter.off("onBuffer")
  }
  //计算波峰
  calcHeight(buffer:ArrayBuffer){
    // buffer的长度不确定 1280 /30 算出每个份里面的平均值 / 最大值 比例-高度 =》 高度
    //做一个转化 将buffer转化成DateView类型
    const  view =new DataView(buffer)
    const size=Math.floor(buffer.byteLength/20)//分三十份，每份的大小
    let arr:number[]=[]
    for (let index = 0; index < buffer.byteLength; index+=size) {
      //计算每一份里面的振幅的平均值
      let sum=0
      for (let index2 = index; index2 < index+size; index2+=2) {
        // 每个buffer算做两个字节
        // 取16bit值
        const sample = view.getInt16(index2,true)//只是一个样本
        // 我要样本的总和
        sum+=sample
      }
      const height= 20 * sum / (size/2)/3267//比例某一份的高度
      arr.push(height<10? 10:height)
    }
    this.voiceList=arr
  }
  @State voiceList:number[]=[]
  @Consume VoiceTrans:string
  @Consume
  voiceState: VoiceRecordEnum
  @Builder voiceBox(){
    if(this.voiceState==VoiceRecordEnum.Cancel){
      Row(){}
      .width(100)
      .height(80)
      .backgroundColor(Color.Red)
      .borderRadius(4)
    }else if(this.voiceState==VoiceRecordEnum.RecordIng){
      Row({space:2}){
        //正在录音
        ForEach(this.voiceList,(value:number)=>{
          Row()
            .height(value)
            .width(2)
            .backgroundColor(Color.Black)
        })
      }
      .justifyContent(FlexAlign.Center)
      .width(120)
      .height(80)
      .backgroundColor($r("app.color.chat_primary"))
      .borderRadius(4)
    }else{
      Row(){
        Text(this.VoiceTrans)
          .width("100%")
          .height("100%")
      }
      .width(200)
      .height(100)
      .backgroundColor($r("app.color.chat_primary"))
      .borderRadius(4)
    }
  }
  build() {
    // 显示三个不同的内容
    //取消 红色取消区域
    //录音 中间声音波峰-计算buffer
    // 语音转文本 pcm封装音频转文本 speeach
    //显示关闭和文本
    Stack({alignContent:Alignment.Bottom}){
      Column({space:30}){
        Row(){
          this.voiceBox()
        }
        .margin({bottom:30})
        .padding({left:40,right:40})
        .width("100%")
        .justifyContent(this.voiceState===VoiceRecordEnum.Cancel? FlexAlign.Start : FlexAlign.Center)
        .height(100)
        Row(){
          Text("X")
            .fontColor(this.voiceState===VoiceRecordEnum.Cancel? $r("app.color.text_primary") : $r("app.color.voice_round_font_color"))
            .backgroundColor(this.voiceState===VoiceRecordEnum.Cancel? $r("app.color.bottom_color") : $r("app.color.voice_round_color"))
            .width(70)
            .height(70)
            .textAlign(TextAlign.Center)
            .borderRadius(70)
            .fontSize(25)
            .rotate({angle:-30})
            .scale({
              x:this.voiceState===VoiceRecordEnum.Cancel?1.2:1,
              y:this.voiceState===VoiceRecordEnum.Cancel?1.2:1,
            })
          Text("文")
            .fontColor(this.voiceState===VoiceRecordEnum.Transfer? $r("app.color.text_primary") : $r("app.color.voice_round_font_color"))
            .backgroundColor(this.voiceState===VoiceRecordEnum.Transfer? $r("app.color.bottom_color") : $r("app.color.voice_round_color"))
            .scale({
              x:this.voiceState===VoiceRecordEnum.Transfer?1.2:1,
              y:this.voiceState===VoiceRecordEnum.Transfer?1.2:1,
            })
            .width(70)
            .height(70)
            .textAlign(TextAlign.Center)
            .borderRadius(70)
            .fontSize(25)
            .rotate({angle:30})

        }
        .padding({
          left:40,
          right:40
        })
        .width("100%")
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .justifyContent(FlexAlign.Start)
      .height(360)
      .width("100%")
      .zIndex(3)
      Stack(){
        Row(){
          Image("/assesst/wechect/voiceInbottom.svg")
            .width(30)
            .height(30)
            .fillColor(this.voiceState===VoiceRecordEnum.RecordIng? $r("app.color.voice_round_color"):$r("app.color.bottom_voice_color"))
        }
        .justifyContent(FlexAlign.Center)
        .backgroundColor(this.voiceState===VoiceRecordEnum.RecordIng? $r("app.color.bottom_voice_color"):$r("app.color.voice_round_color"))
        .width("100%")
        .height(100)
        .borderRadius({
          topLeft:320,
          topRight:320
        })
      }

    }
    .width("100%")
    .height("100%")
    .backgroundColor($r("app.color.voice_back_color"))
  }
}