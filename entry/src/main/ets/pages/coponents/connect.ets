import { promptAction, router } from '@kit.ArkUI'
import { userInfo } from '../../modles/UserInfo'
import { WeChectStore } from '../../utils/chat_store'

@Component
export struct connect {
  @State list: userInfo[] = []
  @State filterList: userInfo[] = []
  @State searchStr:string=""
  aboutToAppear(): void {
    this.getPersons()
    // AlertDialog.show({message:JSON.stringify(this.list)})
  }

  getPersons() {
    this.list = [...WeChectStore.getWeChectPer()]
    this.filterList = [...WeChectStore.getWeChectPer()]
  }
  searchPer(){
    this.filterList=this.list.filter(p=>p.userName.includes(this.searchStr))
  }

  build() {
    Column() {
      Row() {
        Search({ placeholder: "搜索",value:$$this.searchStr})
          .width("100%")
          .borderRadius(5)
          .backgroundColor($r("app.color.white"))
          .onChange(()=>{
            this.searchPer()
          })
      }
      .padding({
        left: 20,
        right: 20
      })
      .width("100%")

      Column() {
        List() {
          ForEach(this.filterList, (item: userInfo, index: number) => {
            ListItem() {
              Row({space:10}) {
                Image(item.avatar)
                  .width(30)
                  .aspectRatio(1)
                  .borderRadius(4)
                Text(item.userName)
                  .fontSize(14)
              }
              .padding({
                left:20
              })
              .width("100%")
              .height(60)
            }
            .onClick(()=>{
              router.pushUrl({
                url:"pages/chatDetail/Detail",
                params:item
              })
            })
            .stateStyles({
              pressed:{
                .backgroundColor($r("app.color.back_color"))
              },
              normal:{
                .backgroundColor($r("app.color.white"))
              }
            })
          })
        }
        .divider({
          strokeWidth:1,
          color:$r("app.color.border_color")
        })
      }
      .backgroundColor($r("app.color.white"))
      .width("100%")
      .layoutWeight(1)
      .margin({
        top: 10,
        bottom:10
      })
    }
    .width("100%")
    .height("100%")
    .backgroundColor($r("app.color.back_color"))
  }
}