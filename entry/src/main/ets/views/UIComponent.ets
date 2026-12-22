/**
 * 公共界面组件：统一顶部栏、搜索框、标签、菜单行、空状态和主按钮。
 * [返回    标题     更多]
 */
@Preview
@Component
export struct CommonTitle {
  @Prop title: string = '标题'
  @Prop isShowMore: boolean = false
  @Prop isShowBack: boolean = false
  onBack: () => void = () => {}
  onMore: () => void = () => {}

  build() {
    Row() {
      Row() {
        if (this.isShowBack) {
          Image($r('app.media.back'))
            .width(24)
            .height(24)
            .fillColor($r('app.color.ink_primary'))
            .onClick(() => {
              this.onBack()
            })
        }
      }
      .width(56)
      .height(44)
      .justifyContent(FlexAlign.Start)
      .alignItems(VerticalAlign.Center)

      Text(this.title)
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.ink_primary'))
        .layoutWeight(1)
        .textAlign(TextAlign.Center)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      Row() {
        if (this.isShowMore) {
          Image($r('app.media.more'))
            .width(24)
            .height(24)
            .fillColor($r('app.color.ink_secondary'))
            .onClick(() => {
              this.onMore()
            })
        }
      }
      .width(56)
      .height(44)
      .justifyContent(FlexAlign.End)
      .alignItems(VerticalAlign.Center)
    }
    .width('100%')
    .height(56)
    .padding({ left: 12, right: 12 })
    .backgroundColor($r('app.color.paper_bg'))
    .alignItems(VerticalAlign.Center)
  }
}

@Component
export struct SearchField {
  @Prop placeholder: string = '搜索'
  @Prop value: string = ''
  onChange: (value: string) => void = () => {}

  build() {
    Row() {
      Image($r('app.media.ic_search'))
        .width(18)
        .height(18)
        .opacity(0.55)

      TextInput({ placeholder: this.placeholder, text: this.value })
        .fontSize(14)
        .fontColor($r('app.color.ink_primary'))
        .placeholderColor($r('app.color.ink_muted'))
        .backgroundColor(Color.Transparent)
        .padding({ left: 8, right: 8 })
        .height(40)
        .layoutWeight(1)
        .onChange((value: string) => {
          this.onChange(value)
        })
    }
    .width('100%')
    .height(44)
    .padding({ left: 12, right: 12 })
    .backgroundColor($r('app.color.paper_surface'))
    .borderRadius(12)
    .border({ width: 1, color: $r('app.color.divider') })
  }
}

@Component
export struct TagChip {
  @Prop label: string = ''
  @Prop selected: boolean = false
  onTap: () => void = () => {}

  build() {
    Text(this.label)
      .fontSize(13)
      .fontColor(this.selected ? Color.White : $r('app.color.ink_secondary'))
      .backgroundColor(this.selected ? $r('app.color.brand') : $r('app.color.paper_secondary'))
      .padding({ left: 14, right: 14, top: 7, bottom: 7 })
      .borderRadius(18)
      .onClick(() => {
        this.onTap()
      })
  }
}

@Component
export struct MenuRow {
  @Prop title: string = ''
  @Prop subtitle: string = ''
  onTap: () => void = () => {}

  build() {
    Row() {
      Column({ space: 3 }) {
        Text(this.title)
          .fontSize(15)
          .fontColor($r('app.color.ink_primary'))
          .fontWeight(FontWeight.Medium)

        if (this.subtitle) {
          Text(this.subtitle)
            .fontSize(12)
            .fontColor($r('app.color.ink_muted'))
        }
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      Image($r('app.media.arrow_right'))
        .width(16)
        .height(16)
        .opacity(0.55)
    }
    .width('100%')
    .minHeight(56)
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .alignItems(VerticalAlign.Center)
    .onClick(() => {
      this.onTap()
    })
  }
}

@Component
export struct EmptyState {
  @Prop title: string = '暂无内容'
  @Prop description: string = ''
  @Prop icon: Resource = $r('app.media.book_bainian')

  build() {
    Column({ space: 10 }) {
      Image(this.icon)
        .width(72)
        .height(96)
        .objectFit(ImageFit.Contain)
        .opacity(0.75)

      Text(this.title)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.ink_secondary'))

      if (this.description) {
        Text(this.description)
          .fontSize(13)
          .fontColor($r('app.color.ink_muted'))
          .textAlign(TextAlign.Center)
      }
    }
    .width('100%')
    .padding({ top: 40, bottom: 40, left: 24, right: 24 })
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}

@Component
export struct PrimaryButton {
  @Prop text: string = ''
  @Prop enabled: boolean = true
  onTap: () => void = () => {}

  build() {
    Button(this.text, { type: ButtonType.Normal, stateEffect: true })
      .width('100%')
      .height(48)
      .backgroundColor($r('app.color.brand'))
      .fontColor(Color.White)
      .fontSize(16)
      .fontWeight(FontWeight.Medium)
      .borderRadius(12)
      .enabled(this.enabled)
      .opacity(this.enabled ? 1 : 0.55)
      .onClick(() => {
        this.onTap()
      })
  }
}
