@Entry
@Component
struct RegisterPage {
  @State avatar: string = ''
  @State nickname: string = ''
  @State email: string = ''
  @State password: string = ''
  @State confirmPwd: string = ''
  @State isSelect: boolean = false

  hasSelector(): boolean {
    return this.isSelect
  }

  build() {
    Column({ space: 16 }) {
      // 头像区域（保持不变）
      Button({ type: ButtonType.Circle, stateEffect: true }) {
        if (this.avatar === '') {
          Image($r('app.media.camera'))
            .width(24)
            .height(21)
        } else {
          Image(this.avatar)
            .width(120)
            .height(120)
            .borderRadius(60)
        }
      }
      .width(120)
      .height(120)
      .borderRadius(60)
      .backgroundColor('#eeeeee')
      .margin({ top: 40 })

      // 昵称输入框（保持不变）
      TextInput({ text: this.nickname, placeholder: '请输入昵称' })
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .margin({ bottom: 16, top: 16 })
        .onChange((value) => {
          this.nickname = value
        })

      // 性别选择（保持不变）
      Row({ space: 16 }) {
        Button('男生')
          .width(80)
          .height(40)
          .backgroundColor('#92dec5')
          .borderRadius(4)

        Button('女生')
          .width(80)
          .height(40)
          .backgroundColor('#92dec5')
          .border({ width: 1, color: '#92dec5' })
          .borderRadius(4)
      }

      // 邮箱输入框（保持不变）
      TextInput({ text: this.email, placeholder: '请输入邮箱' })
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .onChange((value) => {
          this.email = value
        })

      // 密码输入框（保持不变）
      TextInput({ placeholder: '请输入密码' })
        .type(InputType.Password)
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .onChange((value) => {
          this.password = value
        })

      // 确认密码（保持不变）
      TextInput({ placeholder: '请输入确认密码' })
        .type(InputType.Password)
        .width('90%')
        .height(47)
        .placeholderColor('#9CA3AF')
        .backgroundColor('#FFFFFF')
        .borderRadius(4)
        .onChange((value) => {
          this.confirmPwd = value
        })

      // 修复的协议区域 - 关键修改
      Row({ space: 8 }) {
        Checkbox()
          .selectedColor('#4FD1C5')
          .select(this.isSelect)
          .onChange((value: boolean) => {
            this.isSelect = value
          })

        Text('我已经阅读并同意《软件许可及服务协议》')
          .fontSize(14)  // 增大字体到可见大小
          .fontColor('#485563')
          .fontWeight(FontWeight.Normal)
          .lineHeight(20)
          .maxLines(1)  // 确保单行显示
      }
      .margin({ top: 16 })
      .width('90%')
      .alignItems(VerticalAlign.Center)  // 垂直居中对齐

      // 注册按钮（保持不变）
      Button('同意并注册', { type: ButtonType.Normal, stateEffect: true })
        .width('90%')
        .height(47)
        .backgroundColor(this.hasSelector() ? '#4FD1C5' : '#92DEC5')
        .borderRadius(4)
        .fontWeight(500)
        .margin({ top: 20 })  // 减少上边距
        .enabled(this.hasSelector())
        .onClick(async () => {
          // 注册逻辑
        })

    }
    .width('100%')
    .height('100%')
    .padding(16)
    .backgroundColor('#E8F5E9')  // 修改背景颜色为淡绿色
    .alignItems(HorizontalAlign.Center)
  }
}