import { messageTypeEnum } from '../../modles/message'

@CustomDialog
@Component
export struct preViewImg {
  controller:CustomDialogController
  url:string=""
  showType:messageTypeEnum=messageTypeEnum.IMAGE
  build() {
    Column(){
      if(this.showType===messageTypeEnum.IMAGE){
        Image(this.url)
          .width("100%")
      }else if(this.showType===messageTypeEnum.VIDEO){
        Video({src:this.url})
          .width("100%")
          .height("100%")
          .controls(true)
          .loop(true)
          .autoPlay(true)
      }

    }
    .justifyContent(FlexAlign.Center)
    .width("100%")
    .height("100%")
    .backgroundColor($r("app.color.black"))
    .onClick(()=>{
      this.controller.close()
    })
  }
}