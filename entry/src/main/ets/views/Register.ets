import curves from '@ohos.curves';
import { CommonTitle } from './UIComponent';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import axios, { AxiosResponse } from '@ohos/axios'; // 确保正确导入axios
import { promptAction } from "@kit.ArkUI";
import { ResponseDao, IAccount, IUserDao } from "../model/APImodel"; // 导入接口定义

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
  @State gender: string = ''; // 添加性别状态
  @State isSelect: boolean = false;
  @Consume pageInfos: NavPathStack;

  hasSelector(): boolean {
    return this.isSelect;
  }

  selectOption: photoAccessHelper.PhotoSelectOptions = {
    MIMEType: photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE,
    maxSelectNumber: 1,
    isPhotoTakingSupported: true
  }

  // 添加注册方法
  onRegister() {
    // 表单验证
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

    // 构建符合接口要求的用户对象
    const user: IAccount = {
      email: this.email,
      nickname: this.nickname,
      gender: this.gender,
      password1: this.password,
      password2: this.confirmPwd,
      avatar: this.avatar // 可选字段
    };

    // 发送注册请求
    axios({
      method: "POST",
      url: "http://47.109.74.84:9999/ddchat/index/register",
      data: user
    }).then((res: AxiosResponse<ResponseDao<IUserDao>>) => {
      console.log('注册响应:', JSON.stringify(res));
      const data: ResponseDao<IUserDao> = res.data;

      if (data.code === "S1") {
        promptAction.showToast({ message: '注册成功' });
        // 注册成功后跳转到登录页面
        this.pageInfos.pushPathByName("Login", null, false);
      } else {
        promptAction.showToast({ message: data.message });
      }
    })
  }

  build() {
    NavDestination() {
      Column({ space: 16 }) {
        CommonTitle({
          isShowBack: true,
          title: '注册',
          onBack: () => { this.pageInfos.pop() }
        })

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
        .onClick(() => {
          const photoPicker = new photoAccessHelper.PhotoViewPicker()
          photoPicker.select(this.selectOption).then((result) => {
            console.log('result', JSON.stringify(result))
            if (result.photoUris.length > 0) {
              this.avatar = result.photoUris[0]
            }
          })
        })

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

        // 性别选择（添加状态绑定）
        Row({ space: 16 }) {
          Button('男生')
            .width(80)
            .height(40)
            .backgroundColor(this.gender === '男' ? '#4FD1C5' : '#92dec5')
            .borderRadius(4)
            .onClick(() => {
              this.gender = '男';
            })

          Button('女生')
            .width(80)
            .height(40)
            .backgroundColor(this.gender === '女' ? '#4FD1C5' : '#92dec5')
            .border({ width: 1, color: '#92dec5' })
            .borderRadius(4)
            .onClick(() => {
              this.gender = '女';
            })
        }

        TextInput({ text: this.email, placeholder: '请输入邮箱' })
          .width('90%')
          .height(47)
          .placeholderColor('#9CA3AF')
          .backgroundColor('#FFFFFF')
          .borderRadius(4)
          .onChange((value) => {
            this.email = value
          })

        TextInput({ text: this.password, placeholder: '请输入密码' })
          .type(InputType.Password)
          .width('90%')
          .height(47)
          .placeholderColor('#9CA3AF')
          .backgroundColor('#FFFFFF')
          .borderRadius(4)
          .onChange((value) => {
            this.password = value
          })

        TextInput({ text: this.confirmPwd, placeholder: '请输入确认密码' })
          .type(InputType.Password)
          .width('90%')
          .height(47)
          .placeholderColor('#9CA3AF')
          .backgroundColor('#FFFFFF')
          .borderRadius(4)
          .onChange((value) => {
            this.confirmPwd = value
          })

        Row({ space: 8 }) {
          Checkbox()
            .selectedColor('#4FD1C5')
            .select(this.isSelect)
            .onChange((value: boolean) => {
              this.isSelect = value
            })

          Text('我已经阅读并同意《软件许可及服务协议》')
            .fontSize(14)
            .fontColor('#485563')
            .fontWeight(FontWeight.Normal)
            .lineHeight(20)
            .maxLines(1)
        }
        .margin({ top: 16 })
        .width('90%')
        .alignItems(VerticalAlign.Center)

        // 修改注册按钮点击事件
        Button('同意并注册', { type: ButtonType.Normal, stateEffect: true })
          .width('90%')
          .height(47)
          .backgroundColor(this.hasSelector() ? '#4FD1C5' : '#92DEC5')
          .borderRadius(4)
          .fontWeight(500)
          .margin({ top: 20 })
          .enabled(this.hasSelector())
          .onClick(() => {
            this.onRegister(); // 调用注册方法
          })
      }
      .width('100%')
      .height('100%')
      .padding(16)
      .backgroundColor('#E8F5E9')
      .alignItems(HorizontalAlign.Center)
    }
  }
}

