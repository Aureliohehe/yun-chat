import picker from '@ohos.file.picker';
import { MenuRow } from './UIComponent';
import { current_user } from '../const';
import { userInfo, userInfoModel } from '../modles/UserInfo';

@Component
export struct My {
  @Consume pageInfos: NavPathStack;
  @StorageProp(current_user)
  currentUser: userInfoModel = new userInfoModel({} as userInfo);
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

  @Builder
  statItem(value: string, label: string) {
    Column({ space: 4 }) {
      Text(value)
        .fontSize(20)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.ink_primary'))
      Text(label)
        .fontSize(12)
        .fontColor($r('app.color.ink_muted'))
    }
    .flexGrow(1)
    .alignItems(HorizontalAlign.Center)
  }

  build() {
    NavDestination() {
      Scroll() {
        Column({ space: 14 }) {
          Row({ space: 14 }) {
            if (this.avatarUri) {
              Image(this.avatarUri)
                .width(64)
                .height(64)
                .borderRadius(32)
                .objectFit(ImageFit.Cover)
                .border({ width: 2, color: $r('app.color.paper_surface') })
                .onClick(() => {
                  this.selectImage()
                })
            } else if (this.currentUser.avatar) {
              Image(this.currentUser.avatar)
                .width(64)
                .height(64)
                .borderRadius(32)
                .objectFit(ImageFit.Cover)
                .border({ width: 2, color: $r('app.color.paper_surface') })
                .onClick(() => {
                  this.selectImage()
                })
            } else {
              Image(this.avatar)
                .width(64)
                .height(64)
                .borderRadius(32)
                .objectFit(ImageFit.Cover)
                .border({ width: 2, color: $r('app.color.paper_surface') })
                .onClick(() => {
                  this.selectImage()
                })
            }

            Column({ space: 5 }) {
              Text(this.currentUser.userName ? this.currentUser.userName : '墨客闲人')
                .fontSize(20)
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.ink_primary'))

              Text('中庸之道，与书为伴')
                .fontSize(13)
                .fontColor($r('app.color.ink_secondary'))
                .maxLines(1)
                .textOverflow({ overflow: TextOverflow.Ellipsis })
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Text('编辑')
              .fontSize(12)
              .fontColor($r('app.color.brand'))
              .padding({ left: 10, right: 10, top: 6, bottom: 6 })
              .backgroundColor($r('app.color.brand_light'))
              .borderRadius(12)
              .onClick(() => {
                this.pageInfos.pushPathByName('PersonalProfile', null, false)
              })
          }
          .width('100%')
          .padding(18)
          .backgroundColor($r('app.color.paper_surface'))
          .borderRadius(16)
          .border({ width: 1, color: $r('app.color.divider') })

          Row() {
            this.statItem('238', '关注')
            this.statItem('1,459', '粉丝')
            this.statItem('892', '获赞')
          }
          .width('100%')
          .padding({ top: 16, bottom: 16 })
          .backgroundColor($r('app.color.paper_surface'))
          .borderRadius(16)
          .border({ width: 1, color: $r('app.color.divider') })

          Column() {
            MenuRow({
              title: '个人资料',
              subtitle: '头像、昵称与阅读偏好',
              onTap: () => {
                this.pageInfos.pushPathByName('PersonalProfile', null, false)
              }
            })
            Divider().strokeWidth(1).color($r('app.color.divider')).margin({ left: 16, right: 16 })
            MenuRow({
              title: '我的收藏',
              subtitle: '收藏的书单与书籍',
              onTap: () => {
                this.pageInfos.pushPathByName('MyCollection', null, false)
              }
            })
            Divider().strokeWidth(1).color($r('app.color.divider')).margin({ left: 16, right: 16 })
            MenuRow({
              title: '设置',
              subtitle: '账号、通知与关于',
              onTap: () => {
                this.pageInfos.pushPathByName('Settings', null, false)
              }
            })
          }
          .width('100%')
          .backgroundColor($r('app.color.paper_surface'))
          .borderRadius(16)
          .border({ width: 1, color: $r('app.color.divider') })

          Column({ space: 6 }) {
            Text('“读书是在别人思想的帮助下，建立起自己的思想。”')
              .fontSize(12)
              .fontColor($r('app.color.ink_muted'))
              .textAlign(TextAlign.Center)
              .lineHeight(20)
            Text('—— 鲁巴金')
              .fontSize(11)
              .fontColor($r('app.color.ink_muted'))
          }
          .width('100%')
          .padding({ top: 18, bottom: 20 })
          .alignItems(HorizontalAlign.Center)
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 16, bottom: 20 })
      }
      .width('100%')
      .height('100%')
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.paper_bg'))
    .hideTitleBar(true)
  }
}
