import { CommonTitle } from './UIComponent';

import axios, { AxiosResponse } from '@ohos/axios'
import { IUser, IUserDao, ResponseDao } from "../model/APImodel";
import { promptAction } from "@kit.ArkUI";


@Builder
function Loginbuilder()
{
  login()
}


@Component
export struct login {
  @State username: string = '';
  @State password: string = '';
  @State rememberMe: boolean = false;
  @Consume pageInfos:NavPathStack


  build() {
    NavDestination() {
      Column({ space: 16 }) {
        CommonTitle({title: '登录界面'})
        // 顶部标题区域
        Column() {

          Text('云书叙')
            .fontSize(36)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3748') // 深蓝灰色
            .margin({ bottom: 8 })

          Text('云中谁寄锦书来，月满西楼')
            .fontSize(16)
            .fontColor('#4A5568') // 中蓝灰色
        }
        .margin({ top: 80, bottom: 60 })
        .alignItems(HorizontalAlign.Center)

        // 登录卡片区域 - 白色背景
        Column() {
          // 欢迎文本
          Text('欢迎回来')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D3748') // 深灰色
            .width('90%')
            .textAlign(TextAlign.Start)
            .margin({ top: 30, bottom: 20, left: 16 })

          // 用户名/邮箱输入框
          TextInput({ placeholder: '手机号码/邮箱' ,text:$$this.username})
            .width('90%')
            .height(50)
            .placeholderColor('#A0AEC0') // 浅灰色
            .backgroundColor('#FFFFFF')
            .borderRadius(12) // 更大的圆角
            .padding(10)
            .margin({ bottom: 16 })
            .onChange((value) => {
              this.username = value
            })

          // 密码输入框
          TextInput({ placeholder: '密码' ,text:$$this.password})
            .type(InputType.Password)
            .width('90%')
            .height(50)
            .placeholderColor('#A0AEC0')
            .backgroundColor('#FFFFFF')
            .borderRadius(12) // 更大的圆角
            .padding(10)
            .margin({ bottom: 16 })
            .onChange((value) => {
              this.password = value
            })

          // 记住我和忘记密码区域
          Row() {
            // 记住我
            Row() {
              Checkbox()
                .selectedColor('#4FD1C5')
                .select(this.rememberMe)
                .onChange((value: boolean) => {
                  this.rememberMe = value
                })
                .margin({ right: 8 })

              Text('记住我')
                .fontSize(14)
                .fontColor('#4A5568') // 深蓝灰色
            }
            .layoutWeight(1)

            // 忘记密码
            Text('忘记密码？')
              .fontSize(14)
              .fontColor('#4FD1C5') // 主题绿色
              .fontWeight(FontWeight.Medium)
          }
          .width('90%')
          .margin({ bottom: 30 })

          // 登录按钮
          Button('登录', { type: ButtonType.Normal, stateEffect: true })
            .width('90%')
            .height(50)
            .backgroundColor('#4FD1C5') // 主题绿色
            .opacity(this.username && this.password ? 1 : 0.7)
            .borderRadius(12) // 更大的圆角
            .fontSize(18)
            .fontColor('#FFFFFF') // 白色文字
            .fontWeight(FontWeight.Medium)
            .margin({ bottom: 30 })
            .onClick(() => {
              // 登录逻辑
              this.onLogin()


            })
        }
        .width('100%')
        .backgroundColor('#FFFFFF') // 卡片背景白色
        .borderRadius(20) // 更大的圆角
        .padding({ bottom: 20 })
        .shadow({
          // 添加微妙阴影
          radius: 16,
          color: '#4A556822',
          offsetX: 0,
          offsetY: 6
        })


        // 注册提示区域
        Row() {
          Text('还没有账号？')
            .fontSize(14)
            .fontColor('#4A5568') // 深蓝灰色

          Text('立即注册')
            .fontSize(14)
            .fontColor('#4FD1C5') // 主题绿色
            .fontWeight(FontWeight.Medium)
            .margin({ left: 4 })
            .onClick(() => {
              this.pageInfos.pushPathByName("Register",null,false)
            })
        }
        .margin({ bottom: 20 })

        // 用户协议区域
        Row() {
          Text('登录即表示同意')
            .fontSize(12)
            .fontColor('#4A5568') // 深蓝灰色

          Text('用户协议')
            .fontSize(12)
            .fontColor('#4FD1C5') // 主题绿色
            .margin({ left: 4, right: 4 })
            .onClick(() => {
              this.pageInfos.pushPathByName("UserAgreements",null,false)
              // 打开用户协议
            })

          Text('和')
            .fontSize(12)
            .fontColor('#4A5568')

          Text('隐私政策')
            .fontSize(12)
            .fontColor('#4FD1C5')
            .onClick(() => {
              this.pageInfos.pushPathByName("PrivacyPolicy",null,false)
              // 打开隐私政策
            })
        }
      }
      .width('100%')
      .height('100%')
      .padding(16)
      .backgroundColor('#E6F7FF') // 整体背景改为淡蓝色
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
    }.hideTitleBar(true)
  }
  onLogin() {
    const user:IUser = {
      email: this.username,
      password: this.password
    }
    axios({
      method: "POST",
      url: "http://47.109.74.84:9999/ddchat/index/login",
      data: user
    }).then((res: AxiosResponse<ResponseDao<IUserDao>>) => {
      console.log(JSON.stringify(res))
      const data: ResponseDao<IUserDao> = res.data
      if (data.code === "S1") {
        // 如果登录成功，则跳转到主页
        this.pageInfos.pushPathByName("main", null, false)
      } else {
        promptAction.showToast({ message: data.message })
      }
    })
  }
}

