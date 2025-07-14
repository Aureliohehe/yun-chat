import { router } from '@kit.ArkUI'
import generateBarcode from '@hms.core.scan.generateBarcode'
import scanCore from '@hms.core.scan.scanCore'

@Entry
@Component
struct PayQrCode {
  @State payKey:string=Math.random().toString()
  @State loadEWM:number=-1
  @State barCodeImage:PixelMap | null=null
  aboutToAppear(): void {
    this.autoLoadewm()//生成二维码
    this.creatBarcode()//生成条形码
  }
  creatBarcode(){
    // 生成条形码
    generateBarcode.createBarcode(this.payKey,{
      scanType:scanCore.ScanType.CODE128_CODE,
      height:200,//px单位
      width:800
    })
  }
   autoLoadewm(){
    this.loadEWM=setInterval(()=>{
      this.payKey=Math.random().toString()
    },1000*10)
  }
  aboutToDisappear(): void {
    clearInterval(this.loadEWM)
  }
  shoudongLoad(){
    clearInterval(this.loadEWM)
    this.payKey=Math.random().toString()
    this.loadEWM=setInterval(()=>{
      this.payKey=Math.random().toString()
    },1000*10)
  }
  build() {
    Column() {
      Row() {
        Stack({ alignContent: Alignment.Start }) {
          Image("/assesst/wechect/返回.svg")
            .width(30)
            .height(30)
            .fillColor($r("app.color.white"))
            .onClick(() => {
              router.back()
            })
            .zIndex(2)

          Text("收付款")
            .width('100%')
            .textAlign(TextAlign.Center)
            .fontSize(16)
            .fontColor($r('app.color.white'))
        }
        .height(50)
      }
      .padding({
        left: 10,
        right: 10
      })

      Row() {
        Column() {
          Row({ space: 10 }) {
            Image("/assesst/wechect/xiala/扫一扫.svg")
              .width(20)
              .height(20)
              .fillColor($r("app.color.pay_back"))
            Text("付款码")
              .fontColor($r("app.color.pay_back"))
          }
          .width('100%')
          .justifyContent(FlexAlign.Start)
          .height(60)
          .border({
            width: {
              bottom: 0.5
            },
            color: $r("app.color.border_color")
          })
          Image(this.barCodeImage)
            .width(280)
            .height(140)
          // 显示码
          Column({ space: 20 }) {
            Text("优先使用xx银行储蓄卡付款")
              .fontColor($r("app.color.text_second"))
              .fontSize(12)
            QRCode(this.payKey)
              .width(140)
              .height(140)
              .onClick(()=>{
                this.shoudongLoad()
              })
          }
          .margin({
            top: 10,
            bottom: 10
          })
        }
        .padding(10)
        .borderRadius(4)
        .width("100%")
        .backgroundColor($r("app.color.white"))
      }
      .padding({
        left: 10,
        right: 20
      })

    }
    .width('100%')
    .height('100%')
    .backgroundColor($r("app.color.pay_back"))
  }
}
