import { CommonTitle } from './UIComponent'

@Builder
function Noticebuilder() {
  Notice();
}

@Component
export struct Notice {
  @Consume pageInfos: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true, title: '通知公告', onBack: () => {
            this.pageInfos.pop()
          }
        })
        // 公告正文
        Scroll() {
          Column() {
            Text('关于 “云书叙” 平台上线筹备及功能征集的通知')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.ink_primary'))
              .margin({  bottom: 16 })
            Text('各位书友、合作伙伴：')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ bottom: 12 })
            Text('为打造专注于书籍与阅读爱好者的纯净社交空间，实现 “以书会友、深度交流” 的核心愿景，“云书叙” 平台（以下简称 “平台”）即将启动开发筹备工作。现将平台核心定位、特色功能及前期筹备事项通知如下，诚邀各位关注并参与功能建议征集。')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('一、平台核心定位与愿景')
              .fontSize(17)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 10, bottom: 6 })
            Text('“云书叙” 是专为热爱阅读的个体书友、读书会成员、作者、出版社编辑及书店从业者打造的即时通讯与社交平台。我们以 “书籍” 为核心载体，致力于连接因书而聚的灵魂，让每一次阅读的感悟都能找到共鸣，最终构建一个以书为媒的深度交流空间。')
              .fontSize(15)
              .margin({ bottom: 12 })
            Text('二、核心特色功能预告')
              .fontSize(17)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 10, bottom: 6 })
            // 特色功能分点
            Text('1.书籍化身份与社交载体')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ top: 8, bottom: 2 })
            Text('个人书籍名片：个人资料页展示 “我的书架”（在读、想读、已读）及 “最爱书籍”，信息自动关联豆瓣读书等权威数据库，呈现书籍封面、作者、简介及评分。')
              .fontSize(15)
            Text('阅读状态实时共享：支持更新 “正在读《三体》第5章”"已读完《黑暗森林》" 等状态，可选择在头像旁、动态流或聊天界面向好友展示。')
              .fontSize(15)
            Text('阅读偏好标签化：个人资料页融入 "阅读偏好"（文学/科幻/历史等）、"年度阅读报告" 及 "我的书评" 集合，凸显书籍关联的身份特质。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('2.深度书籍讨论与分享')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ top: 8, bottom: 2 })
            Text('结构化书评与书摘：发布动态时可关联书籍，生成含封面、标题的 "读书卡片"，支持长书评、短评及章节 / 段落批注分享，一键发起针对性讨论。')
              .fontSize(15)
            Text('主题讨论室：围绕单本书籍或特定主题（如 "科幻小说中的 AI 伦理"）创建临时 / 长期聊天室，支持设置讨论进度（如 "本周讨论第一章"）。')
              .fontSize(15)
            Text('书单协作与共享：创建公开 / 私密书单（如 "2025 年度科幻 TOP10"），支持好友收藏、评论及协作共建。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('3.基于阅读的智能社交')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ top: 8, bottom: 2 })
            Text('同读推荐：标记 "在读" 书籍后，系统推荐同读此书或发表过精彩评论的书友，便捷发起交流。')
              .fontSize(15)
            Text('书缘匹配：根据书架、阅读偏好及书评，智能推荐兴趣相投的书友，清晰展示匹配理由（如 "你们都给《挪威的森林》打了 5 星"）。')
              .fontSize(15)
            Text('读书会专属空间：支持创建线上读书会，设置主题、时间及参与人数，提供专属群聊、资料共享、讨论总结生成等功能。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('4.书籍化互动场景')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ top: 8, bottom: 2 })
            Text('特色聊天功能：单聊/群聊中可发送书籍分享卡片、书摘批注，聊天窗口展示对方阅读状态（需对方授权），支持以经典书籍封面为聊天背景。')
              .fontSize(15)
            Text('书籍漂流/借阅：基于地理位置或好友关系，实现实体书籍的线上登记、出借请求与归还记录管理（可选功能）。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('三、前期筹备事项')
              .fontSize(17)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 10, bottom: 6 })
            Text('功能建议征集')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ top: 8, bottom: 2 })
            Text('为更贴合书友需求，现公开征集功能优化建议。如有关于书籍数据库关联、阅读状态展示形式、讨论室互动功能等方面的想法，可通过以下方式反馈：')
              .fontSize(15)
            Text('邮件：yunshuxu@example.com（主题注明 "功能建议"）')
              .fontSize(15)
            Text('问卷：点击填写（截止日期：2025年 7月 18日）')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('合作意向对接')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ top: 8, bottom: 2 })
            Text('诚邀出版社、读书会组织、独立书店等机构合作，共同丰富平台书籍资源与线下活动联动。合作咨询请联系：hezuo@qq.com。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('上线时间预告')
              .fontSize(16)
              .fontWeight(FontWeight.Medium)
              .margin({ top: 8, bottom: 2 })
            Text('平台预计于 2025年7月启动内测，2025年8月正式上线。关注官方公众号 "云书叙" 可获取最新进展及内测资格申请通道。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('四、结语')
              .fontSize(17)
              .fontWeight(FontWeight.Bold)
              .margin({ top: 10, bottom: 6 })
            Text('"云书叙" 的诞生，源于对 "以书会友" 的信念 —— 我们相信，每本书都是一座桥梁，每个阅读者都值得被理解。期待与各位携手，让这个专注于书籍与灵魂的空间，成为连接热爱的纽带。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text('如有任何疑问，可关注官方公众号留言或发送邮件至 contact@yunshuxu.com 咨询。')
              .fontSize(15)
              .margin({ bottom: 8 })
            Text("'云书叙' 项目组")
              .fontSize(15)
              .margin({ top: 16 })
            Text('2025年7月20日')
              .fontSize(15)
              .margin({ bottom: 32 })
          }
          .padding({ left: 20, right: 20 })
        }
        .width('100%')
        .height('100%')
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.paper_bg'))
    }.hideTitleBar(true)
  }
}

@Component
struct NoticePage {
  build() {
    Notice();
  }
}
