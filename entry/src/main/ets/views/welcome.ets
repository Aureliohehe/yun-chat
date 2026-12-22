import { AuthStore } from '../utils/auth_store'

@Builder
function welcomebuilder() {
  welcome()
}

@Component
struct welcome {
  @State private scaleValue: number = 0.9
  @State private opacityValue: number = 0
  @Consume pageInfos: NavPathStack

  aboutToAppear() {
    setTimeout(() => {
      animateTo({
        duration: 900,
        curve: Curve.EaseOut
      }, () => {
        this.scaleValue = 1
        this.opacityValue = 1
      })

      setTimeout(() => {
        if (AuthStore.getToken().length > 0) {
          this.pageInfos.pushPathByName('main', null, false)
        } else {
          this.pageInfos.pushPathByName('Login', null, false)
        }
      }, 1900)
    }, 200)
  }

  build() {
    NavDestination() {
      Column() {
        Column({ space: 14 }) {
          Stack({ alignContent: Alignment.Center }) {
            Column()
              .width(160)
              .height(160)
              .borderRadius(80)
              .backgroundColor($r('app.color.brand_light'))
              .opacity(0.8)

            Image($r('app.media.logo'))
              .width(112)
              .height(112)
              .borderRadius(28)
              .objectFit(ImageFit.Cover)
          }
          .width(180)
          .height(180)
          .scale({ x: this.scaleValue, y: this.scaleValue })
          .opacity(this.opacityValue)

          Text('云书叙')
            .fontSize(32)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.ink_primary'))
            .letterSpacing(2)
            .opacity(this.opacityValue)

          Text('让美好相遇在云端')
            .fontSize(16)
            .fontColor($r('app.color.brand'))
            .letterSpacing(1)
            .opacity(this.opacityValue)

          Text('以书会友 · 深度交流')
            .fontSize(13)
            .fontColor($r('app.color.ink_muted'))
            .margin({ top: 4 })
            .opacity(this.opacityValue)
        }
        .layoutWeight(1)
        .width('100%')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)

        Text('Version 1.0.0')
          .fontSize(12)
          .fontColor($r('app.color.ink_muted'))
          .margin({ bottom: 28 })
      }
      .width('100%')
      .height('100%')
      .linearGradient({
        angle: 180,
        colors: [
          ['#E8F2ED', 0.0],
          ['#F7F5EF', 0.55],
          ['#F7F5EF', 1.0]
        ]
      })
    }
    .hideTitleBar(true)
  }
}
