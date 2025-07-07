@Builder
function welcomebuilder()
{
  welcome()
}


@Component
struct welcome {
  @State private scaleValue: number = 0.8;  // 初始缩放值
  @State private opacityValue: number = 0;  // 初始透明度
  @Consume pageInfos: NavPathStack;

  private readonly splashImage = $r('app.media.wel');

  // 生命周期函数，组件显示时触发
  aboutToAppear() {
    // 启动动画序列
    setTimeout(() => {
      // 第一阶段：淡入和放大动画 (1秒)
      animateTo({
        duration: 1000,
        curve: Curve.EaseOut
      }, () => {
        this.scaleValue = 1.2;  // 放大到1.2倍
        this.opacityValue = 1;  // 完全不透明
      });

      // 第二阶段：保持1秒后跳转
      setTimeout(() => {
        // 这里添加你的页面跳转逻辑
        this.pageInfos.pushPathByName("Login", null, false); //
      }, 2000); // 总共3秒 = 1秒动画 + 2秒延迟
    }, 300); // 延迟300ms确保布局完成
  }

  build() {
    NavDestination() {
      Stack() {
        // 背景层
        Column() {

        }
        .width('100%')
        .height('100%')
        .linearGradient({
          angle: 180,
          colors: [['#e6f7ff', 0.0], ['#ffffff', 1.0]]
        })
        // 内容层
        Column() {
          Image(this.splashImage)
            .objectFit(ImageFit.Contain)
            .width('100%')
            .height('100%')

            .scale({ x: this.scaleValue, y: this.scaleValue })
            .opacity(this.opacityValue)

          Text('让美好相遇在云端')
            .fontSize(24)
            .fontColor('#4A5568')
            .margin({ top: 40 })
            .opacity(this.opacityValue)

          Text('Version 1.0.0')
            .fontSize(16)
            .fontColor('#718096')
            .margin({ top: 100 })
            .opacity(this.opacityValue)
        }
        .width('100%')
        .height('100%')
        .alignItems(HorizontalAlign.Center)
      }
      .width('100%')
      .height('100%')
    }
    .hideTitleBar(true)
  }
}
