import { CommonTitle, PrimaryButton } from './UIComponent';

import axios, { AxiosResponse } from '@ohos/axios'
import { IUser, IUserDao, IUserInfo, ResponseDao } from "../model/APImodel";
import { userInfoModel } from '../modles/UserInfo';
import { AuthStore } from '../utils/auth_store';
import { promptAction } from "@kit.ArkUI";

@Builder
function Loginbuilder() {
  login()
}

function toLocalUser(info: IUserInfo): userInfoModel {
  const parsedId = Number(info.id)
  return new userInfoModel({
    userName: info.nickname ? info.nickname : (info.email ? info.email : '书友'),
    avatar: info.avatar ? info.avatar : '',
    userId: Number.isNaN(parsedId) ? 0 : parsedId
  })
}

@Component
export struct login {
  @State username: string = '';
  @State password: string = '';
  @State rememberMe: boolean = false;
  @State isLoading: boolean = false;
  @Consume pageInfos: NavPathStack

  build() {
    NavDestination() {
      Column() {
        CommonTitle({ title: '登录' })

        Scroll() {
          Column({ space: 16 }) {
            Column({ space: 10 }) {
              Image($r('app.media.logo'))
                .width(72)
                .height(72)
                .borderRadius(20)
                .objectFit(ImageFit.Cover)

              Text('云书叙')
                .fontSize(30)
                .fontWeight(FontWeight.Bold)
                .fontColor($r('app.color.ink_primary'))
                .letterSpacing(2)

              Text('云中谁寄锦书来，月满西楼')
                .fontSize(14)
                .fontColor($r('app.color.ink_secondary'))
            }
            .width('100%')
            .margin({ top: 16, bottom: 8 })
            .alignItems(HorizontalAlign.Center)

            Column({ space: 14 }) {
              Text('欢迎回来')
                .fontSize(20)
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.ink_primary'))
                .width('100%')

              Column({ space: 6 }) {
                Text('邮箱')
                  .fontSize(12)
                  .fontColor($r('app.color.ink_secondary'))
                  .width('100%')

                TextInput({ placeholder: '请输入邮箱', text: this.username })
                  .width('100%')
                  .height(46)
                  .fontSize(15)
                  .fontColor($r('app.color.ink_primary'))
                  .placeholderColor($r('app.color.ink_muted'))
                  .backgroundColor($r('app.color.paper_bg'))
                  .borderRadius(10)
                  .padding({ left: 12, right: 12 })
                  .onChange((value: string) => {
                    this.username = value
                  })
              }

              Column({ space: 6 }) {
                Text('密码')
                  .fontSize(12)
                  .fontColor($r('app.color.ink_secondary'))
                  .width('100%')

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

              Row() {
                Row() {
                  Checkbox()
                    .selectedColor($r('app.color.brand'))
                    .select(this.rememberMe)
                    .onChange((value: boolean) => {
                      this.rememberMe = value
                    })
                    .margin({ right: 4 })

                  Text('记住我')
                    .fontSize(13)
                    .fontColor($r('app.color.ink_secondary'))
                }

                Blank()

                Text('忘记密码？')
                  .fontSize(13)
                  .fontColor($r('app.color.brand'))
                  .onClick(() => {
                    promptAction.showToast({ message: '请联系管理员重置密码' })
                  })
              }
              .width('100%')
              .alignItems(VerticalAlign.Center)

              PrimaryButton({
                text: this.isLoading ? '登录中...' : '登录',
                enabled: !this.isLoading && this.username.length > 0 && this.password.length > 0,
                onTap: () => {
                  this.onLogin()
                }
              })
                .margin({ top: 4 })
            }
            .width('100%')
            .padding(20)
            .backgroundColor($r('app.color.paper_surface'))
            .borderRadius(16)
            .border({ width: 1, color: $r('app.color.divider') })

            Row() {
              Text('还没有账号？')
                .fontSize(13)
                .fontColor($r('app.color.ink_secondary'))

              Text('立即注册')
                .fontSize(13)
                .fontColor($r('app.color.brand'))
                .fontWeight(FontWeight.Medium)
                .margin({ left: 4 })
                .onClick(() => {
                  this.pageInfos.pushPathByName('Register', null, false)
                })
            }

            Row() {
              Text('登录即表示同意')
                .fontSize(11)
                .fontColor($r('app.color.ink_muted'))

              Text('用户协议')
                .fontSize(11)
                .fontColor($r('app.color.brand'))
                .margin({ left: 4, right: 4 })
                .onClick(() => {
                  this.pageInfos.pushPathByName('UserAgreements', null, false)
                })

              Text('和')
                .fontSize(11)
                .fontColor($r('app.color.ink_muted'))

              Text('隐私政策')
                .fontSize(11)
                .fontColor($r('app.color.brand'))
                .margin({ left: 4 })
                .onClick(() => {
                  this.pageInfos.pushPathByName('PrivacyPolicy', null, false)
                })
            }
            .margin({ top: 4, bottom: 16 })
          }
          .padding({ left: 20, right: 20, top: 8, bottom: 16 })
          .width('100%')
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

  onLogin() {
    if (this.isLoading) {
      return
    }
    this.isLoading = true
    const user: IUser = {
      email: this.username,
      password: this.password
    }
    axios({
      method: "POST",
      url: "http://47.109.74.84:9999/ddchat/index/login",
      data: user
    }).then((res: AxiosResponse<ResponseDao<IUserDao>>) => {
      this.isLoading = false
      const data: ResponseDao<IUserDao> = res.data
      if (data.code === "S1" && data.data) {
        AuthStore.saveSession(data.data.token, toLocalUser(data.data.userInfo))
        this.pageInfos.pushPathByName("main", null, false)
      } else {
        promptAction.showToast({ message: data.message ? data.message : '登录失败，请检查账号密码' })
      }
    }).catch(() => {
      this.isLoading = false
      promptAction.showToast({ message: '网络异常，请稍后重试' })
    })
  }
}
