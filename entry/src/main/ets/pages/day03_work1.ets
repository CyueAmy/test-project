@Entry
@Component
struct day03_work1 {
  //自定义构建函数
  //入口或普通组件内部
  //有单独的声明周期：无法被其他文件使用
  //随入口组件加载 而加载
  //随入口组件消失
  @Builder
  method(){

  }
  @State a:number = 0
  build() {
    Column(){
      Row(){
        Text("hello")
      }
      .width(200)
      .height(200)
      .borderRadius(100)
      .backgroundColor(Color.Red)
      .rotate({
        x:0,
        y:0,
        z:1,
        angle:this.a
      })
      .animation({
        duration:1000,
        curve:Curve.EaseIn,
        iterations:-1
      })
      Button("点击开始旋转")
        .onClick(()=>{
          this.a = 360
        })
    }
  }
}

//位置 组件外部
@Builder
function  method1(){
  Text("鸿蒙全栈开发第三天")
}