import { hdsEffect } from '@hms.hds.hdsBaseComponent'

@Entry
@Component
struct day2_work2 {
  //-----占卜案例------
  @State userName0:string = ""
  @State textResult:string = ""
  @State rotateCount:number = 0
  @State isFloag:boolean = false
  @State textMessage:string[]=[
    '✨ 大吉大利，今天会有好事发生！',
    '🌟 贵人相助，难题迎刃而解。',
    '🍀 幸运之星正在向你靠近~',
    '🎯 心想事成，所求皆如愿。',
    '💪 精力充沛，适合挑战新事物。',
    '🌈 雨过天晴，一切都会好起来。',
    '🔥 桃花运旺盛，魅力值爆表！',
    '💎 慧眼识珠，发现隐藏的机遇。'
  ]
  //自定义UI构建函数 -- 卡片的正面构建
  @Builder
  method1(){
    Column(){
      Image($r('app.media.img_ddj_fz_z1'))
        .width(200)
        .height(200)
      Text("墩门永存！")
        .fontSize(FontWeight.Bold)
        .fontSize(26)
        .fontColor(Color.White)
        .margin({top:20})
      Text("抽取属于你的墩墩鸡")
        .fontSize(14)
        .fontColor(Color.White)
        .margin({top:20})
      TextInput({placeholder:"在此输入你的名字"})
        .width('80%')
        .height(48)
        .margin({top:20})
        .fontColor(Color.White)
        .backgroundColor("#b0c1bbb5")
        .fontSize(16)
        .border({width:1,color:"#ffefd006"})
        .onChange((item:string)=>{
          this.userName0 = item
        })
    }
    .width('90%')
    .height('90%')
    .justifyContent(FlexAlign.Center)
  }
  //卡片的背面
  @Builder
  method2(){
    Column(){
      Image($r('app.media.img_zb_star_icon'))
        .width(80)
        .height(80)
      Text(`亲爱的 ${this.userName0 || '有缘人'}`)
        .fontSize(20)
        .fontColor(Color.White)
        Text('🔮 你的今日签文 🔮')
          .fontSize(14)
          .fontColor('#CCCCCC')
      Text(this.textResult)
        .width('85%')
        .fontSize(18)
        .fontColor(Color.White)
        .textAlign(TextAlign.Center)
        .lineHeight(28)
    }
    .width('90%')
    .height('90%')
    .justifyContent(FlexAlign.Center)
    //文字镜像翻转 回正
    .scale({x:-1})
  }
  build() {
    //子组件必须是TabContent(){}
    //可以写无数个TabContent(){}
    Tabs(){
      TabContent(){
        Column(){
          Text("⭐魔法占卜卡片⭐")
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .backgroundColor(Color.Yellow)
            .margin({top:40})
            .borderRadius(10)
          //卡片区域
          Stack(){
            if(this.isFloag){
              this.method2()
            } else {
              this.method1()
            }
          }
          .width('80%')
          .height(400)
          .backgroundColor('#c46d1ccb')
          .borderRadius(20)
          .margin({top:30})
          .border({width:2,color:"#fff3b10b",style:BorderStyle.Dashed})
          .rotate({
            x:0,
            y:1,
            z:0,
            angle:this.rotateCount
          })
          .animation({
            duration:1000,
            curve:Curve.Friction,
            playMode:PlayMode.Normal
          })
          Blank()
            .height(30)
          Row(){
            Button("🔮 开始占卜")
              .onClick(()=>{
                if (this.userName0.trim().length == 0) {
                  this.userName0 = "神秘人"
                }
                //核心业务1：随机签文
                //Math.random()  0-1随机数
                const a = Math.floor(Math.random()*this.textMessage.length)
                this.textResult = this.textMessage[a]
                this.isFloag = true
                this.rotateCount = 180
              })
              .linearGradient({
                angle: 90,
                colors: [[0x48D0F0,0.0],[0xC6F048,1.0]]
              })
            Blank()
              .width(49)
            Button("🔄 再来一次")
              .onClick(()=>{
                this.isFloag = false
                this.rotateCount = 0
              })
              .linearGradient({
                angle: 90,
                colors: [[0xF048A7,0.0],[0xAC00D4,1.0]]
              })
          }
        }
        .width('100%')
        .height('100%')

      }
      .tabBar("首页")
      TabContent(){
      }
      .tabBar("我的")
    }
    .barBackgroundColor("#6affffff")
    .backgroundImage($r('app.media.img_background2'))
    .backgroundImageSize(ImageSize.Cover)
  }
}