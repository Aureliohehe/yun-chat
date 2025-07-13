import { CommonTitle } from './UIComponent'

interface Book {
  id: string;
  title: string;
  author: string;
  cover: Resource;
  category: string;
  rating: number;
}

@Builder
function MyCollectionbuilder() {
  MyCollection();
}

@Component
export struct MyCollection {
  @Consume pageInfos: NavPathStack;
  @State searchText: string = '';
  @State selectedCategory: string = '全部';
  private categories: string[] = ['全部', '文学', '历史', '科技', '哲学'];
  private books: Book[] = [
    {
      id: '1',
      title: '百年孤独',
      author: '加西亚·马尔克斯',
      cover: $r('app.media.book_bainian'),
      category: '文学',
      rating: 4.8
    },
    {
      id: '2',
      title: '活着',
      author: '余华',
      cover: $r('app.media.book_huozhe'),
      category: '历史',
      rating: 4.6
    },
    {
      id: '3',
      title: '三体',
      author: '刘慈欣',
      cover: $r('app.media.book_santi'),
      category: '科技',
      rating: 4.9
    }
  ];

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true, title: '我的收藏', onBack: () => {
            this.pageInfos.pop()
          }
        })
        // 搜索栏
        Row() {
          TextInput({ placeholder: '搜索收藏的书籍...' })
            .width('80%')
            .height(40)
            .backgroundColor('#fff')
            .borderRadius(20)
            .padding({ left: 16, right: 16 })
            .onChange((value: string) => {
              this.searchText = value;
            })
        }
        .width('100%')
        .padding({ left: 16, right: 16 })
        .margin({ top: 16, bottom: 16 })
        .justifyContent(FlexAlign.Center)
        // 分类标签
        Scroll() {
          Row() {
            ForEach(this.categories, (category: string) => {
              Text(category)
                .fontSize(14)
                .padding({ left: 12, right: 12, top: 6, bottom: 6 })
                .backgroundColor(this.selectedCategory === category ? '#4CAF50' : '#f0f0f0')
                .fontColor(this.selectedCategory === category ? '#fff' : '#333')
                .borderRadius(16)
                .margin({ right: 8 })
                .onClick(() => {
                  this.selectedCategory = category;
                })
            })
          }
        }
        .scrollable(ScrollDirection.Horizontal)
        .scrollBar(BarState.Off)
        .padding({ left: 16, right: 16 })
        .margin({ bottom: 16 })
        // 书籍列表
        List() {
          ForEach(this.books.filter(book =>
          (this.selectedCategory === '全部' || book.category === this.selectedCategory) &&
            (this.searchText === '' || book.title.includes(this.searchText) || book.author.includes(this.searchText))
          ), (book: Book) => {
            ListItem() {
              Row() {
                Image(book.cover)
                  .width(60)
                  .height(80)
                  .borderRadius(8)
                  .margin({ right: 16 })
                Column() {
                  Text(book.title)
                    .fontSize(16)
                    .fontWeight(FontWeight.Medium)
                    .margin({ bottom: 4 })
                  Text(book.author)
                    .fontSize(14)
                    .fontColor('#666')
                    .margin({ bottom: 4 })
                  Row() {
                    Text('评分：')
                      .fontSize(12)
                      .fontColor('#999')
                    Text(book.rating.toString())
                      .fontSize(12)
                      .fontColor('#ff6b35')
                  }
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Start)
              }
              .width('100%')
              .padding(16)
              .backgroundColor('#fff')
              .borderRadius(8)
              .margin({ bottom: 8 })
            }
          })
        }
        .width('100%')
        .height('100%')
        .padding({ left: 16, right: 16 })
      }
      .width('100%')
      .height('100%')
      .backgroundColor('#F5F7FA')
    }.hideTitleBar(true)
  }
}

@Component
struct MyCollectionPage {
  build() {
    MyCollection();
  }
}