import router from '@ohos.router';
import { CommonTitle } from './UIComponent'
import picker from '@ohos.file.picker';
@Builder
function PersonalProfilebuilder() {
  PersonalProfile();
}


@Component
export struct PersonalProfile {
  @Consume pageInfos: NavPathStack;

  @State nickname: string = '墨客闲人';
  @State bio: string = '中庸之道，与书为伴';
  @State readingPreferences: string[] = ['文学', '历史', '哲学','科技', '其他'];
  @State isEditing: boolean = false;
  //头像区域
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
          isShowBack: true, title: '个人资料', onBack: () => {
            this.pageInfos.pop()
          }
        })
        Scroll() {
          Column() {
            // 头像区域
            Row() {
              // 使用ArkTS的条件渲染语法
              if (this.avatarUri) {
                Image(this.avatarUri)
                  .width(80)
                  .height(80)
                  .borderRadius(40)
                  .margin({ right: 15 })
              } else {
                Image(this.avatar)
                  .width(80)
                  .height(80)
                  .borderRadius(40)
                  .margin({ right: 15 })
              }

              Column() {
                Text('墨客闲人')
                  .fontSize(18)
                  .fontWeight(600)
                Text('中庸之道，与书为伴')
                  .fontSize(14)
                  .fontColor('#6B7280')
              }
            }
            .width('100%')
            .padding(20)
            .backgroundColor('#F9FAFB')
            .onClick(() => {
              this.selectImage();
            })
            // 基本信息
            Column() {
              Text('基本信息')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .margin({ bottom: 16 })
              Row() {
                Text('昵称')
                  .fontSize(16)
                  .width(80)
                Text(this.nickname)
                  .fontSize(16)
                  .flexGrow(1)
              }
              .width('100%')
              .padding({ top: 12, bottom: 12 })
              .borderWidth({ bottom: 1 })
              .borderColor('#eee')
              Row() {
                Text('个人简介')
                  .fontSize(16)
                  .width(80)
                Text(this.bio)
                  .fontSize(16)
                  .flexGrow(1)
              }
              .width('100%')
              .padding({ top: 12, bottom: 12 })
              .borderWidth({ bottom: 1 })
              .borderColor('#eee')
            }
            .padding({ left: 20, right: 20 })
            .margin({ bottom: 20 })
            // 阅读偏好
            Column() {
              Text('阅读偏好')
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
                .margin({ bottom: 16 })
              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(this.readingPreferences, (item: string) => {
                  Text(item)
                    .fontSize(14)
                    .padding({ left: 12, right: 12, top: 6, bottom: 6 })
                    .backgroundColor('#e3f2fd')
                    .borderRadius(16)
                    .margin({ right: 8, bottom: 8 })
                })
              }

            }
            .padding({ left: 20, right: 20 })
            .margin({ bottom: 20 })
            .justifyContent(FlexAlign.Center)
            // 编辑按钮
            Button('编辑资料')
              .width('90%')
              .height(44)
              .backgroundColor('#4CAF50')
              .borderRadius(8)
              .fontColor('#fff')
              .onClick(() => {
                this.isEditing = true;
              })
              .margin({ bottom: 20 })
          }
          .padding({ left: 20, right: 20 })
        }
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.On)
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FA')
    }.hideTitleBar(true)
  }
}

@Component
struct PersonalProfilePage {
  build() {
    PersonalProfile();
  }
}