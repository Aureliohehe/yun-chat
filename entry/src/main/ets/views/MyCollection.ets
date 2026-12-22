import { CommonTitle, EmptyState, SearchField, TagChip } from './UIComponent'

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

  getFilteredBooks(): Book[] {
    const keyword = this.searchText.trim().toLowerCase();
    return this.books.filter(book =>
    (this.selectedCategory === '全部' || book.category === this.selectedCategory) &&
    (keyword === '' || book.title.toLowerCase().includes(keyword) || book.author.toLowerCase().includes(keyword))
    )
  }

  build() {
    NavDestination() {
      Column() {
        CommonTitle({
          isShowBack: true,
          title: '我的收藏',
          onBack: () => {
            this.pageInfos.pop()
          }
        })

        Column({ space: 12 }) {
          SearchField({
            placeholder: '搜索收藏的书籍',
            value: this.searchText,
            onChange: (value: string) => {
              this.searchText = value
            }
          })

          Scroll() {
            Row({ space: 8 }) {
              ForEach(this.categories, (category: string) => {
                TagChip({
                  label: category,
                  selected: this.selectedCategory === category,
                  onTap: () => {
                    this.selectedCategory = category
                  }
                })
              })
            }
          }
          .scrollable(ScrollDirection.Horizontal)
          .scrollBar(BarState.Off)
        }
        .width('100%')
        .padding({ left: 20, right: 20, top: 8, bottom: 8 })

        if (this.getFilteredBooks().length > 0) {
          List({ space: 10 }) {
            ForEach(this.getFilteredBooks(), (book: Book) => {
              ListItem() {
                Row({ space: 14 }) {
                  Image(book.cover)
                    .width(64)
                    .height(88)
                    .borderRadius(10)
                    .objectFit(ImageFit.Cover)

                  Column({ space: 6 }) {
                    Text(book.title)
                      .fontSize(16)
                      .fontWeight(FontWeight.Medium)
                      .fontColor($r('app.color.ink_primary'))
                      .maxLines(1)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    Text(book.author)
                      .fontSize(13)
                      .fontColor($r('app.color.ink_secondary'))
                      .maxLines(1)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })

                    Row({ space: 6 }) {
                      Text('★ ' + book.rating.toString())
                        .fontSize(12)
                        .fontColor($r('app.color.accent_gold'))

                      Text(book.category)
                        .fontSize(11)
                        .fontColor($r('app.color.brand'))
                        .backgroundColor($r('app.color.brand_light'))
                        .padding({ left: 8, right: 8, top: 3, bottom: 3 })
                        .borderRadius(10)
                    }
                  }
                  .alignItems(HorizontalAlign.Start)
                  .layoutWeight(1)
                }
                .width('100%')
                .padding(14)
                .backgroundColor($r('app.color.paper_surface'))
                .borderRadius(14)
                .border({ width: 1, color: $r('app.color.divider') })
              }
            })
          }
          .width('100%')
          .layoutWeight(1)
          .padding({ left: 20, right: 20, bottom: 20 })
          .scrollBar(BarState.Off)
        } else {
          Column() {
            EmptyState({
              title: '收藏夹里还没有这本书',
              description: '换个分类或关键词试试',
              icon: $r('app.media.book_bainian')
            })
          }
          .width('100%')
          .layoutWeight(1)
        }
      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.paper_bg'))
    }.hideTitleBar(true)
  }
}
