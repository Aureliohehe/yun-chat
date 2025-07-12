import router from '@ohos.router';
import { MyCollection } from './MyCollection';
import picker from '@ohos.file.picker';

@Component
export struct My {
  @Consume pageInfos: NavPathStack;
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

        // 统计数据区域
        Row() {
          Column() {
            Text('238')
              .fontSize(20)
              .fontWeight(600)
            Text('关注')
              .fontSize(14)
              .fontColor('#6B7280')
          }
          .flexGrow(1)
          .alignItems(HorizontalAlign.Center)

          Column() {
            Text('1,459')
              .fontSize(20)
              .fontWeight(600)
            Text('粉丝')
              .fontSize(14)
              .fontColor('#6B7280')
          }
          .flexGrow(1)
          .alignItems(HorizontalAlign.Center)

          Column() {
            Text('892')
              .fontSize(20)
              .fontWeight(600)
            Text('获赞')
              .fontSize(14)
              .fontColor('#6B7280')
          }
          .flexGrow(1)
          .alignItems(HorizontalAlign.Center)
        }
        .width('100%')
        .padding(20)
        .backgroundColor('#FFFFFF')
        .margin({ top: 10 })

        // 功能选项区域
        Column() {
          Row() {
            Text('个人资料')
              .fontSize(16)
              .flexGrow(1)
            Image($r('app.media.arrow_right'))
              .width(20)
              .height(20)
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#FFFFFF')
          .onClick(() => {
            this.pageInfos.pushPathByName("PersonalProfile", null, false)
          })

          Row() {
            Text('我的收藏')
              .fontSize(16)
              .flexGrow(1)
            Image($r('app.media.arrow_right'))
              .width(20)
              .height(20)
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#FFFFFF')
          .margin({ top: 10 })
          .onClick(() => {
            this.pageInfos.pushPathByName("MyCollection", null, false)
          })

          Row() {
            Text('设置')
              .fontSize(16)
              .flexGrow(1)
            Image($r('app.media.arrow_right'))
              .width(20)
              .height(20)
          }
          .width('100%')
          .padding(20)
          .backgroundColor('#FFFFFF')
          .margin({ top: 10 })
          .onClick(() => {
            this.pageInfos.pushPathByName("Settings", null, false)
          })
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#F5F7FA')
      }
    }
  }
}