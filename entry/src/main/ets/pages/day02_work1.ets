@Entry
@Component
struct day02_work {
/*
 * 容器名称（）{
 *  子组件
 * }
 * .属性名称（参数）
 * column
 * */
  build() {
   Column(){
     Column(){

     }
     .width('90%')
     .height('30%')
     .borderRadius(20)
     .margin({top:200})
     .shadow({offsetX:20,offsetY:6,color:"#ff130d0d",radius:20})
     .backgroundColor("#66ece8e8")
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.SpaceBetween)
    .backgroundImage($r('app.media.img_sdwulogo2'))
    .backgroundImageSize(ImageSize.Contain)
  }
}