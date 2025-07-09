import { TabBarClass } from '../modles/Tab'
import { connect } from './coponents/connect'
import { wechect } from './coponents/weChect'

@Entry
@Component
struct Index {
  @State tabList: TabBarClass[] = [
    {
      icon: "/assesst/wechect/wechect.svg",
      name: 'wechat',
      title: '微信',
      selectIcon: "/assesst/wechect/wechect2.svg"
    },
    {
      icon: "/assesst/wechect/persons.svg",
      name: 'connect',
      title: '联系人',
      selectIcon: "/assesst/wechect/persons2.svg"
    },
    {
      icon: "/assesst/wechect/discorver.svg",
      name: 'discover',
      title: '发现',
      selectIcon: "/assesst/wechect/discorver2.svg"
    },
    {
      icon: "/assesst/wechect/my.svg",
      name: 'my',
      title: '我的',
      selectIcon: "/assesst/wechect/my2.svg"
    }
  ]
  @State tabIndexx:number=0
  @Builder getBar(item:TabBarClass,index:number){
    Column(){
      Image(this.tabIndexx===index? item.selectIcon:item.icon)
        .width(20)
        .aspectRatio(1)
      Text(item.title)
        .fontColor(this.tabIndexx===index? $r("app.color.primary"):$r("app.color.text_primary"))
    }
  }
  build() {
    Column() {
      Tabs({index:$$this.tabIndexx}){
        ForEach(this.tabList,(item:TabBarClass,index:number)=>{
          TabContent(){
            if(item.name==="connect"){
              connect()
            }
            // else if(item.name==="wechat"){
            //   wechect()
            // }else if(item.name==="discover"){
            //     Text(item.title)
            // }
          }
          .tabBar(this.getBar(item,index))
        })
      }
      .animationDuration(150)
      .barPosition(BarPosition.End)
    }
    .height('100%')
    .width('100%')
  }
}