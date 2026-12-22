import { CommonTitle } from './UIComponent'
import picker from '@ohos.file.picker';
import { promptAction } from '@kit.ArkUI';

@Builder
function PersonalProfilebuilder() {
  PersonalProfile();
}

@Component
export struct PersonalProfile {
  @Consume pageInfos: NavPathStack;

  @State nickname: string = '墨客闲人';
  @State bio: string = '中庸之道，与书为伴';
  @State readingPreferences: string[] = ['文学', '历史', '哲学', '科技', '其他'];
  @State isEditing: boolean = false;
  @State avatar: Resource = $r('app.media.user_avatar');
  @State avatarUri: string = '';

  async selectImage() {
    try {
      const photoSelectOptions = new picker.PhotoSelectOptions();
      photoSelectOptions.MIMEType = picker.PhotoViewMIMETypes.IMAGE_TYPE;
      photoSelectOptions.maxSelectNumber = 1;

      const photoPicker = new picker.PhotoViewPicker();
      const photoSelectResult = await photoPicker.select(photoSelectOptions);

      if (photoSelectResult && photoSelectResult.photoUris && photoSelectResult.photoUris.length > 0) {
        this.avatarUri = photoSelectResult.photoUris[0];
      }
    } catch (err) {
      console.error(`Failed to select photo. Code is ${err.code}, message is ${err.message}`);
    }
  }

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true,
          title: '个人资料',
          onBack: () => {
            this.pageInfos.pop()
          }
        })

        Scroll() {
          Column({ space: 16 }) {
            Row({ space: 14 }) {
              if (this.avatarUri) {
                Image(this.avatarUri)
                  .width(72)
                  .height(72)
                  .borderRadius(36)
                  .objectFit(ImageFit.Cover)
                  .onClick(() => {
                    this.selectImage()
                  })
              } else {
                Image(this.avatar)
                  .width(72)
                  .height(72)
                  .borderRadius(36)
                  .objectFit(ImageFit.Cover)
                  .onClick(() => {
                    this.selectImage()
                  })
              }

              Column({ space: 5 }) {
                Text(this.nickname)
                  .fontSize(19)
                  .fontWeight(FontWeight.Medium)
                  .fontColor($r('app.color.ink_primary'))

                Text(this.bio)
                  .fontSize(13)
                  .fontColor($r('app.color.ink_secondary'))
                  .maxLines(2)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })

                Text('点击头像可更换')
                  .fontSize(11)
                  .fontColor($r('app.color.ink_muted'))
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)
            }
            .width('100%')
            .padding(18)
            .backgroundColor($r('app.color.paper_surface'))
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })

            Column({ space: 14 }) {
              Text('基本信息')
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.ink_primary'))
                .width('100%')

              if (this.isEditing) {
                Column({ space: 6 }) {
                  Text('昵称')
                    .fontSize(12)
                    .fontColor($r('app.color.ink_secondary'))
                    .width('100%')

                  TextInput({ text: this.nickname, placeholder: '请输入昵称' })
                    .width('100%')
                    .height(44)
                    .fontSize(15)
                    .fontColor($r('app.color.ink_primary'))
                    .backgroundColor($r('app.color.paper_bg'))
                    .borderRadius(10)
                    .onChange((value: string) => {
                      this.nickname = value
                    })
                }

                Column({ space: 6 }) {
                  Text('个人简介')
                    .fontSize(12)
                    .fontColor($r('app.color.ink_secondary'))
                    .width('100%')

                  TextInput({ text: this.bio, placeholder: '写下一句话介绍自己' })
                    .width('100%')
                    .height(44)
                    .fontSize(15)
                    .fontColor($r('app.color.ink_primary'))
                    .backgroundColor($r('app.color.paper_bg'))
                    .borderRadius(10)
                    .onChange((value: string) => {
                      this.bio = value
                    })
                }
              } else {
                Row() {
                  Text('昵称')
                    .fontSize(14)
                    .fontColor($r('app.color.ink_secondary'))
                    .width(76)

                  Text(this.nickname)
                    .fontSize(15)
                    .fontColor($r('app.color.ink_primary'))
                    .layoutWeight(1)
                }
                .width('100%')
                .padding({ top: 10, bottom: 10 })
                .borderWidth({ bottom: 1 })
                .borderColor($r('app.color.divider'))

                Row() {
                  Text('个人简介')
                    .fontSize(14)
                    .fontColor($r('app.color.ink_secondary'))
                    .width(76)

                  Text(this.bio)
                    .fontSize(15)
                    .fontColor($r('app.color.ink_primary'))
                    .layoutWeight(1)
                }
                .width('100%')
                .padding({ top: 10, bottom: 10 })
                .borderWidth({ bottom: 1 })
                .borderColor($r('app.color.divider'))
              }
            }
            .width('100%')
            .padding(18)
            .backgroundColor($r('app.color.paper_surface'))
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })

            Column({ space: 12 }) {
              Text('阅读偏好')
                .fontSize(16)
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.ink_primary'))
                .width('100%')

              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(this.readingPreferences, (item: string) => {
                  Text(item)
                    .fontSize(13)
                    .padding({ left: 12, right: 12, top: 6, bottom: 6 })
                    .backgroundColor($r('app.color.brand_light'))
                    .fontColor($r('app.color.brand'))
                    .borderRadius(16)
                    .margin({ right: 8, bottom: 8 })
                })
              }
            }
            .width('100%')
            .padding(18)
            .backgroundColor($r('app.color.paper_surface'))
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })
            .alignItems(HorizontalAlign.Start)

            Button(this.isEditing ? '保存资料' : '编辑资料', { type: ButtonType.Normal, stateEffect: true })
              .width('100%')
              .height(48)
              .backgroundColor($r('app.color.brand'))
              .fontColor(Color.White)
              .fontSize(16)
              .borderRadius(12)
              .onClick(() => {
                if (this.isEditing) {
                  promptAction.showToast({ message: '资料已保存' })
                }
                this.isEditing = !this.isEditing
              })
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 12, bottom: 24 })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.paper_bg'))
    }.hideTitleBar(true)
  }
}
