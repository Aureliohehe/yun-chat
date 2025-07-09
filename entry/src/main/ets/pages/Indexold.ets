@Entry
@Component
struct Wel{
  @Provide pageInfos:NavPathStack=new NavPathStack()
  build() {
    Navigation(this.pageInfos)
      .hideNavBar( true)
      .hideTitleBar( true)
      .onAppear(()=>{
        this.pageInfos.pushPathByName("welcome",null,false)
      })
  }
}