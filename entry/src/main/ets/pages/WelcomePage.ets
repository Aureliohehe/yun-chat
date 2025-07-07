@Entry
@Component
struct SplashPage {
  private readonly splashImage = $r('app.media.wel'); // 替换为实际图片资源名，假设图片放在media目录

  build() {
    Stack() {
      Image(this.splashImage)
        .objectFit(ImageFit.Cover) // 让图片覆盖整个容器，保持比例，超出部分裁剪
        .width('100%')
        .height('100%')
    }
    .width('100%')
    .height('100%')
  }
}