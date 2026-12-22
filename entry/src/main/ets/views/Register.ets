import { CommonTitle, PrimaryButton } from './UIComponent';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import axios, { AxiosResponse } from '@ohos/axios';
import { promptAction } from "@kit.ArkUI";
import { ResponseDao, IAccount, IUserDao } from "../model/APImodel";

@Builder
function Registerbuilder() {
  Register()
}

@Component
export struct Register {
  @State avatar: string = '';
  @State nickname: string = '';
  @State email: string = '';
  @State password: string = '';
  @State confirmPwd: string = '';
  @State gender: string = '';
  @State isSelect: boolean = false;
  @State isLoading: boolean = false;
  @Consume pageInfos: NavPathStack;

  hasSelector(): boolean {
    return this.isSelect;
  }

  selectOption: photoAccessHelper.PhotoSelectOptions = {
    MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
    maxSelectNumber: 1,
    isPhotoTakingSupported: true
  }

  onRegister() {
    if (!this.isSelect) {
      promptAction.showToast({ message: '请同意服务协议' });
      return;
    }

    if (this.password !== this.confirmPwd) {
      promptAction.showToast({ message: '两次密码输入不一致' });
      return;
    }

    if (!this.nickname || !this.email || !this.password || !this.gender) {
      promptAction.showToast({ message: '请填写完整信息' });
      return;
    }

    const user: IAccount = {
      email: this.email,
      nickname: this.nickname,
      gender: this.gender,
      password1: this.password,
      password2: this.confirmPwd,
      avatar: this.avatar
    };

    if (this.isLoading) {
      return;
    }
    this.isLoading = true;
    axios({
      method: "POST",
      url: "http://47.109.74.84:9999/ddchat/index/register",
      data: user
    }).then((res: AxiosResponse<ResponseDao<IUserDao>>) => {
      this.isLoading = false;
      const data: ResponseDao<IUserDao> = res.data;
      if (data.code === "S1") {
        promptAction.showToast({ message: '注册成功' });
        this.pageInfos.pushPathByName("Login", null, false);
      } else {
        promptAction.showToast({ message: data.message ? data.message : '注册失败' });
      }
    }).catch(() => {
      this.isLoading = false;
      promptAction.showToast({ message: '网络异常，请稍后重试' });
    })
  }

  @Builder
  formLabel(text: string) {
    Text(text)
      .fontSize(12)
      .fontColor($r('app.color.ink_secondary'))
      .width('100%')
  }

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true,
          title: '创建账号',
          onBack: () => {
            this.pageInfos.pop()
          }
        })

        Scroll() {
          Column({ space: 16 }) {
            Column({ space: 10 }) {
              Stack({ alignContent: Alignment.BottomEnd }) {
                if (this.avatar === '') {
                  Column() {
                    Image($r('app.media.camera'))
                      .width(28)
                      .height(28)
                      .fillColor($r('app.color.ink_muted'))
                  }
                  .width(92)
                  .height(92)
                  .borderRadius(46)
                  .backgroundColor($r('app.color.paper_secondary'))
                  .justifyContent(FlexAlign.Center)
                  .alignItems(HorizontalAlign.Center)
                } else {
                  Image(this.avatar)
                    .width(92)
                    .height(92)
                    .borderRadius(46)
                    .objectFit(ImageFit.Cover)
                }

                Text('+')
                  .fontSize(20)
                  .fontColor(Color.White)
                  .width(28)
                  .height(28)
                  .textAlign(TextAlign.Center)
                  .backgroundColor($r('app.color.brand'))
                  .borderRadius(14)
                  .margin({ right: 2, bottom: 2 })
              }
              .width(92)
              .height(92)
              .onClick(() => {
                const photoPicker = new photoAccessHelper.PhotoViewPicker()
                photoPicker.select(this.selectOption).then((result) => {
                  if (result.photoUris.length > 0) {
                    this.avatar = result.photoUris[0]
                  }
                })
              })

              Text('添加头像，让书友认识你')
                .fontSize(12)
                .fontColor($r('app.color.ink_muted'))
            }
            .width('100%')
            .margin({ top: 8 })
            .alignItems(HorizontalAlign.Center)

            Column({ space: 14 }) {
              Column({ space: 6 }) {
                this.formLabel('昵称')
                TextInput({ placeholder: '请输入昵称', text: this.nickname })
                  .width('100%')
                  .height(46)
                  .fontSize(15)
                  .fontColor($r('app.color.ink_primary'))
                  .placeholderColor($r('app.color.ink_muted'))
                  .backgroundColor($r('app.color.paper_bg'))
                  .borderRadius(10)
                  .padding({ left: 12, right: 12 })
                  .onChange((value: string) => {
                    this.nickname = value
                  })
              }

              Column({ space: 6 }) {
                this.formLabel('性别')
                Row({ space: 10 }) {
                  Button('男生', { type: ButtonType.Normal })
                    .layoutWeight(1)
                    .height(42)
                    .fontSize(14)
                    .fontColor(this.gender === '男' ? Color.White : $r('app.color.ink_secondary'))
                    .backgroundColor(this.gender === '男' ? $r('app.color.brand') : $r('app.color.paper_bg'))
                    .borderRadius(10)
                    .border({ width: 1, color: this.gender === '男' ? $r('app.color.brand') : $r('app.color.divider') })
                    .onClick(() => {
                      this.gender = '男';
                    })

                  Button('女生', { type: ButtonType.Normal })
                    .layoutWeight(1)
                    .height(42)
                    .fontSize(14)
                    .fontColor(this.gender === '女' ? Color.White : $r('app.color.ink_secondary'))
                    .backgroundColor(this.gender === '女' ? $r('app.color.brand') : $r('app.color.paper_bg'))
                    .borderRadius(10)
                    .border({ width: 1, color: this.gender === '女' ? $r('app.color.brand') : $r('app.color.divider') })
                    .onClick(() => {
                      this.gender = '女';
                    })
                }
                .width('100%')
              }

              Column({ space: 6 }) {
                this.formLabel('邮箱')
                TextInput({ placeholder: '请输入邮箱', text: this.email })
                  .width('100%')
                  .height(46)
                  .fontSize(15)
                  .fontColor($r('app.color.ink_primary'))
                  .placeholderColor($r('app.color.ink_muted'))
                  .backgroundColor($r('app.color.paper_bg'))
                  .borderRadius(10)
                  .padding({ left: 12, right: 12 })
                  .onChange((value: string) => {
                    this.email = value
                  })
              }

              Column({ space: 6 }) {
                this.formLabel('密码')
                TextInput({ placeholder: '请输入密码', text: this.password })
                  .type(InputType.Password)
                  .width('100%')
                  .height(46)
                  .fontSize(15)
                  .fontColor($r('app.color.ink_primary'))
                  .placeholderColor($r('app.color.ink_muted'))
                  .backgroundColor($r('app.color.paper_bg'))
                  .borderRadius(10)
                  .padding({ left: 12, right: 12 })
                  .onChange((value: string) => {
                    this.password = value
                  })
              }

              Column({ space: 6 }) {
                this.formLabel('确认密码')
                TextInput({ placeholder: '请再次输入密码', text: this.confirmPwd })
                  .type(InputType.Password)
                  .width('100%')
                  .height(46)
                  .fontSize(15)
                  .fontColor($r('app.color.ink_primary'))
                  .placeholderColor($r('app.color.ink_muted'))
                  .backgroundColor($r('app.color.paper_bg'))
                  .borderRadius(10)
                  .padding({ left: 12, right: 12 })
                  .onChange((value: string) => {
                    this.confirmPwd = value
                  })
              }
            }
            .width('100%')
            .padding(18)
            .backgroundColor($r('app.color.paper_surface'))
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })

            Row({ space: 6 }) {
              Checkbox()
                .selectedColor($r('app.color.brand'))
                .select(this.isSelect)
                .width(18)
                .height(18)
                .onChange((value: boolean) => {
                  this.isSelect = value
                })

              Text('我已阅读并同意《云书叙用户协议》和《隐私政策》')
                .fontSize(12)
                .fontColor($r('app.color.ink_secondary'))
                .lineHeight(18)
                .layoutWeight(1)
            }
            .width('100%')
            .alignItems(VerticalAlign.Center)

            PrimaryButton({
              text: this.isLoading ? '注册中...' : '同意并注册',
              enabled: this.hasSelector() && !this.isLoading,
              onTap: () => {
                this.onRegister()
              }
            })

            Row() {
              Text('已有账号？')
                .fontSize(13)
                .fontColor($r('app.color.ink_secondary'))

              Text('返回登录')
                .fontSize(13)
                .fontColor($r('app.color.brand'))
                .fontWeight(FontWeight.Medium)
                .margin({ left: 4 })
                .onClick(() => {
                  this.pageInfos.pushPathByName('Login', null, false)
                })
            }
            .margin({ bottom: 20 })
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 8, bottom: 16 })
        }
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
        .layoutWeight(1)
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.paper_bg'))
    }.hideTitleBar(true)
  }
}
