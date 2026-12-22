import { router } from '@kit.ArkUI'
import { EmptyState, SearchField } from '../views/UIComponent'

class NewsItem {
  image: Resource = $r("app.media.mei06")
  title: string = ""
  content: string = ""
}

@Entry
@Component
export struct NewsList {
  @State newsItems: NewsItem[] = [
    {
      image: $r("app.media.mei01"),
      title: "《红楼梦》",
      content: "《红楼梦》是中国古典四大名著之首，清代作家曹雪芹创作的长篇章回体小说。全书以贾、史、王、薛四大家族的兴衰为背景，以贾宝玉与林黛玉、薛宝钗的爱情婚姻悲剧为主线，描绘了封建社会的世态百相。小说塑造了数百位性格鲜明的人物形象，其中贾宝玉的叛逆、林黛玉的孤傲、薛宝钗的贤淑、王熙凤的精明都成为中国文学史上的经典形象。作品通过细腻的心理描写和丰富的诗词歌赋，展现了封建贵族生活的奢靡与腐朽，深刻揭示了封建社会必然崩溃的历史命运。小说在艺术上达到了中国古典小说的巅峰，其'真事隐去，假语村言'的写作手法开创了中国叙事文学的新境界。"
    },
    {
      image: $r("app.media.mei02"),
      title: "《三国演义》",
      content: "《三国演义》是元末明初小说家罗贯中创作的长篇章回体历史演义小说，描写了从东汉末年到西晋初年之间近百年的历史风云。小说以战争为主线，讲述了魏、蜀、吴三国之间的政治军事斗争，塑造了诸葛亮、关羽、曹操、刘备等众多栩栩如生的英雄形象。其中'桃园三结义'、'三顾茅庐'、'赤壁之战'等经典情节广为流传。作品采用'七实三虚'的创作手法，在历史事实的基础上进行艺术加工，展现了波澜壮阔的历史画卷。小说不仅具有极高的文学价值，还蕴含丰富的军事谋略和处世哲学，对后世影响深远。其'分久必合，合久必分'的历史观和'忠义'价值观成为中国传统文化的重要组成部分。"
    },
    {
      image: $r("app.media.mei03"),
      title: "《西游记》",
      content: "《西游记》是明代小说家吴承恩创作的中国古代第一部浪漫主义章回体长篇神魔小说。全书主要描写了孙悟空、猪八戒、沙僧辅佐唐僧西行取经，历经九九八十一难，最终到达西天取得真经的故事。小说以丰富瑰奇的想象塑造了神通广大的孙悟空、贪吃好色的猪八戒、忠厚老实的沙僧等经典形象。作品通过取经路上的种种磨难，展现了师徒四人克服困难、战胜心魔的成长历程。小说融合了佛道儒三教思想，既有对现实社会的批判，又充满乐观主义精神。其'大闹天宫'、'三打白骨精'、'火焰山'等精彩情节家喻户晓，成为中国文学宝库中最富想象力的作品之一，对后世文学艺术创作产生了深远影响。"
    },
    {
      image: $r("app.media.mei04"),
      title: "《水浒传》",
      content: "《水浒传》是元末明初施耐庵编著的章回体长篇小说，中国四大名著之一。全书描写北宋末年以宋江为首的108位好汉在梁山泊聚义，以及接受招安、四处征战的故事。小说成功塑造了宋江、武松、林冲、鲁智深等众多英雄形象，通过'鲁提辖拳打镇关西'、'林教头风雪山神庙'、'武松打虎'等经典情节，展现了'官逼民反'的社会现实。作品以精湛的白描手法刻画人物，语言生动传神，具有浓厚的生活气息。小说既歌颂了农民起义的英雄气概，又揭示了起义失败的悲剧根源，体现了作者复杂的历史观。其'替天行道'的忠义思想和'大碗喝酒、大块吃肉'的豪侠精神成为中国民间文化的重要符号。"
    },
    {
      image: $r("app.media.mei05"),
      title: "《儒林外史》",
      content: "《儒林外史》是清代吴敬梓创作的长篇讽刺小说，代表着中国古代讽刺小说的高峰。全书由多个相对独立的故事连缀而成，描写了封建社会中各类知识分子的生活和精神状态。小说通过范进中举、严监生临终两根灯草等经典情节，深刻揭露了科举制度对读书人的毒害和封建礼教的虚伪。作品塑造了周进、范进、匡超人、杜少卿等形形色色的儒生形象，展现了'功名富贵'观念下人性的扭曲。作者采用'秉持公心，指摘时弊'的创作态度，以冷静客观的笔调描绘社会百态，开创了中国现实主义文学的先河。其讽刺艺术既辛辣深刻又含蓄幽默，对后世文学创作产生了重要影响，被誉为'中国封建社会的一面镜子'。"
    },
    {
      image: $r("app.media.mei06"),
      title: "《聊斋志异》",
      content: "《聊斋志异》是清代蒲松龄创作的文言短篇小说集，是中国古代志怪小说的巅峰之作。全书共491篇，内容多为花妖狐魅与人的恋爱故事，如《聂小倩》《婴宁》《画皮》等名篇。作品通过人鬼相恋、人妖相爱的奇幻故事，反映了封建社会的黑暗现实和青年男女对自由爱情的追求。小说构思奇特，想象丰富，将超现实的情节与现实生活巧妙结合，具有浓郁的浪漫主义色彩。作者以精湛的文言写作技巧，塑造了许多性格鲜明的女性形象，如善良多情的狐女、刚烈不屈的鬼女等。作品在艺术表现上'写鬼写妖高人一等，刺贪刺虐入骨三分'，既继承了六朝志怪小说的传统，又有所创新突破，对后世文学、戏剧、影视创作产生了深远影响。"
    },
    {
      image: $r("app.media.mei07"),
      title: "《围城》",
      content: "《围城》是钱钟书所著的长篇小说，被誉为中国现代文学史上的经典之作。小说以抗战初期为背景，讲述了主人公方鸿渐留学归国后，在爱情、婚姻与事业上的种种困境。作品通过'围城'这一核心意象，深刻揭示了'城外的人想进去，城里的人想出来'的普遍人生困境。小说塑造了方鸿渐、苏文纨、唐晓芙等鲜活人物形象，其中方鸿渐的优柔寡断与知识分子的软弱性具有典型意义。钱钟书以犀利的讽刺笔调和渊博的学识，对当时的知识分子群体进行了入木三分的刻画。其语言风格独特，充满机智幽默的比喻和反讽，展现了作者非凡的语言才华。小说中关于婚姻、教育、中西文化冲突等问题的思考，至今仍具有深刻的现实意义，被誉为'新儒林外史'。"
    },
    {
      image: $r("app.media.mei08"),
      title: "《平凡的世界》",
      content: "《平凡的世界》是路遥创作的长篇现实主义小说，全景式地展现了中国当代城乡社会生活。全书共三部，以陕北黄土高原双水村孙、田、金三家的命运为中心，刻画了1975年至1985年间中国社会各阶层普通人的形象。小说成功塑造了孙少安、孙少平、田晓霞等一批在苦难中奋斗的青年形象，展现了普通人在大时代历史进程中所走过的艰难曲折的道路。作品以恢宏的气势和史诗般的品格，真实记录了改革开放初期中国农村的巨大变迁。路遥采用朴实的叙述风格和细腻的心理描写，使作品具有强烈的艺术感染力。小说中'苦难哲学'的体现和'奋斗改变命运'的主题激励了无数读者，被誉为'激励亿万青年的不朽经典'，并获得第三届茅盾文学奖。"
    },
    {
      image: $r("app.media.mei09"),
      title: "《白鹿原》",
      content: "《白鹿原》是陈忠实创作的长篇小说，获第四届茅盾文学奖。小说以陕西关中平原上白鹿原为地理背景，通过白、鹿两大家族祖孙三代的恩怨纷争，展现了从清末到新中国成立半个多世纪的历史变迁。作品以白嘉轩七娶六丧开篇，通过'换地''交农''瘟疫''抗日'等重大事件，描绘了中国农村宗法社会的崩溃过程。小说塑造了白嘉轩、鹿子霖、田小娥、黑娃等复杂丰满的人物形象，其中田小娥的悲剧命运尤为震撼人心。陈忠实采用魔幻现实主义手法，将民间传说、历史事件与家族传奇融为一体，展现了中华民族的生存状态和文化心理。作品既有宏大的历史叙事，又有细腻的人性剖析，其关于性、权力、宗法制度的描写突破了当时文学的禁忌，被誉为'一部渭河平原五十年变迁的雄奇史诗'。"
    }
  ]

  @State searchKeyword: string = ""
  @State filteredItems: NewsItem[] = []
  @State isSearching: boolean = false

  aboutToAppear() {
    this.filteredItems = [...this.newsItems]
  }

  searchNews() {
    if (this.searchKeyword.trim() === "") {
      this.filteredItems = [...this.newsItems]
      this.isSearching = false
      return
    }

    this.isSearching = true
    const keyword = this.searchKeyword.trim().toLowerCase()
    this.filteredItems = this.newsItems.filter(item =>
    item.title.toLowerCase().includes(keyword) ||
    item.content.toLowerCase().includes(keyword)
    )
  }

  build() {
    Column() {
      Column({ space: 4 }) {
        Text('卷藏')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.ink_primary'))

        Text('在书页之间，遇见下一本好书')
          .fontSize(13)
          .fontColor($r('app.color.ink_secondary'))
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 16, bottom: 12 })
      .alignItems(HorizontalAlign.Start)

      Row() {
        SearchField({
          placeholder: '搜索书名或简介',
          value: this.searchKeyword,
          onChange: (value: string) => {
            this.searchKeyword = value
            this.searchNews()
          }
        })
      }
      .width('100%')
      .padding({ left: 20, right: 20, bottom: 12 })

      if (this.isSearching) {
        Row() {
          Text(`找到 ${this.filteredItems.length} 本相关书籍`)
            .fontSize(12)
            .fontColor($r('app.color.ink_secondary'))

          Blank()

          if (this.filteredItems.length === 0) {
            Text('显示全部')
              .fontSize(12)
              .fontColor($r('app.color.brand'))
              .onClick(() => {
                this.searchKeyword = ""
                this.searchNews()
              })
          }
        }
        .width('100%')
        .padding({ left: 20, right: 20, bottom: 8 })
        .alignItems(VerticalAlign.Center)
      }

      Scroll() {
        Column({ space: 12 }) {
          if (this.filteredItems.length > 0) {
            ForEach(this.filteredItems, (item: NewsItem) => {
              Row({ space: 14 }) {
                Image(item.image)
                  .width(76)
                  .height(104)
                  .objectFit(ImageFit.Cover)
                  .borderRadius(10)

                Column({ space: 8 }) {
                  Text(item.title)
                    .fontSize(17)
                    .fontWeight(FontWeight.Medium)
                    .fontColor($r('app.color.ink_primary'))
                    .maxLines(1)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })

                  Text(item.content)
                    .fontSize(13)
                    .fontColor($r('app.color.ink_secondary'))
                    .lineHeight(20)
                    .maxLines(3)
                    .textOverflow({ overflow: TextOverflow.Ellipsis })

                  Text('查看详情  →')
                    .fontSize(12)
                    .fontColor($r('app.color.brand'))
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
              }
              .padding(14)
              .width('100%')
              .backgroundColor($r('app.color.paper_surface'))
              .borderRadius(14)
              .border({ width: 1, color: $r('app.color.divider') })
              .onClick(() => {
                router.pushUrl({
                  url: 'pages/NewsDetail',
                  params: { newsItem: JSON.stringify(item) }
                })
              })
            })
          } else {
            EmptyState({
              title: '没有找到相关书籍',
              description: '换一个关键词，或点击上方“显示全部”',
              icon: $r('app.media.book_bainian')
            })
          }
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 4, bottom: 20 })
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.paper_bg'))
  }
}
