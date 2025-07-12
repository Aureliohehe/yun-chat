import router from '@ohos.router';
import { CommonTitle } from './UIComponent'
@Builder
function Settingsbuilder()
{
  Settings()
}
interface ListItem {
  title: string;
  hasDivider?: boolean;
  hasArrow?: boolean;
  targetPage: string;
}

@Component
export struct Settings {
  @Consume pageInfos: NavPathStack;
  private notifyEnabled: boolean = true;
  private items: ListItem[] = [
    {title: '账号', hasDivider: true, hasArrow: true, targetPage: "Account"
    },
    {title: '通知', hasDivider: true,hasArrow: true,targetPage: "Notice"},
    {title: '关于', hasArrow: true,targetPage: "About"}
  ]




  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true, title: '设置', onBack: () => {
            this.pageInfos.pop()
          }
        })
        List({ space: 0 }) {
          ForEach(this.items, (item: ListItem, index: number) => {
            ListItem() {
              Row() {
                Text(item.title)
                  .fontSize(18)
                  .fontWeight(FontWeight.Medium)

                if (item.hasArrow) {
                  Image($r('app.media.right_arrow'))
                    .width(20)
                    .height(20)
                    .margin({ left: 8 })
                }
              }
              .width('100%')
              .height(56)
              .padding({ left: 16, right: 16 })
              .justifyContent(FlexAlign.SpaceBetween)
              .alignItems(VerticalAlign.Center)
            }
            .borderRadius(8)
            .onClick(() => {
              this.pageInfos.pushPathByName(item.targetPage,null,false);
            })

            // 将Divider放在ListItem内部作为最后一项
            if (item.hasDivider && index !== this.items.length - 1) {
              ListItem() {
                Divider()
                  .strokeWidth(1)
                  .color('#F1F1F1')
                  .margin({ left: 16, right: 16 })
              }
              .height(1)  // 设置分割线高度
            }
          })
        }
        .width('100%')
        .height('100%')
        .backgroundColor('#FFFFFF')

      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FA')
    }.hideTitleBar(true)
  }
}

@Component
struct SettingsPage {
  build() {
    Settings();
  }
}