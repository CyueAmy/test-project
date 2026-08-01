interface FortuneItem{
  image: Resource,
  text: string
}

@Entry
@Component
export struct fanzhuan{
  @State userName0: string = ""
  @State rotateCount: number = 0
  @State isFloag: boolean = false
  @State fortuneData: FortuneItem[] = []
  @State currentItem: FortuneItem = {
    image: $r('app.media.img_ddj_fz_z1'),
    text: ''
  }
  @State luckText: string = ""
  private luckTextList: string[] = [
    "活的足够真实，才能够得到自由",
    "希望自己是自由洒脱的",
    "永远和自己在一起，做自己的远方和归途",
    "我在喜欢我自己的过程中，我相信别人一定喜欢那个我",
    "我们要允许自己有时候做不到",
    "我们总是会努力的，实在做不到也没关系",
    "困难来了就来了，时间过去就克服了",
    "我们不恐惧外部的空间，只是更习惯自己的空间",
    "你只要不停在那里，做什么都可以的",
    "于风起处相会，在自己的宇宙，发自己的光",
    "从自己的热爱出发，成为应该更耀眼的人",
    "活成你自己，活成你自己，活成你自己"
  ]

  aboutToAppear(){
    this.fortuneData = [
      { image: $r('app.media.img_ddj_wg1'), text: '🐤 可爱的原味鸡！' },
      { image: $r('app.media.img_ddj_wg2'), text: '🐤 美味的炸鸡！' },
      { image: $r('app.media.img_ddj_wg3'), text: '🍗 好吃的鸡腿鸡！' },
      { image: $r('app.media.img_ddj_wg4'), text: '🦊 帅气的墩墩狐' },
      { image: $r('app.media.img_ddj_wg5'), text: '💪 强壮的乌骨鸡！' },
      { image: $r('app.media.img_ddj_wg6'), text: '🥥 呆萌的椰子鸡！' },
      { image: $r('app.media.img_ddj_lb1'), text: '🍓 粉嫩的草莓鸡！' },
      { image: $r('app.media.img_ddj_lb2'), text: '🥦 抽象的西兰花鸡！' },
      { image: $r('app.media.img_ddj_lb3'), text: '🍔 快乐的汉堡鸡！' },
      { image: $r('app.media.img_ddj_lb4'), text: '🦀 活泼的螃蟹鸡！' },
      { image: $r('app.media.img_ddj_lb5'), text: '🐙 灵活的章鱼鸡！' },
      { image: $r('app.media.img_ddj_lb6'), text: '🍌 软萌的香蕉鸡！' },
    ]
  }

  //自定义UI构建函数-----卡片的正面构建
  @Builder
  method1(){
    Column(){
      Text("墩门永存！")
        .fontWeight(FontWeight.Bold)
        .fontSize(26)
        .fontColor(Color.White)
      Image($r('app.media.img_ddj_fz_z1'))
        .width(250)
        .height(250)
        .borderRadius(10)
        .margin({top:20})
      Text("请抽取属于你的墩墩鸡")
        .fontSize(22)
        .fontColor(Color.White)
        .margin({top:25})
    }
    .width('90%')
    .height('90%')
    .justifyContent(FlexAlign.Center)
  }

  //卡片背面
  @Builder
  method2(){
    Column(){
      Text('你的幸运之鸡是：')
        .fontSize(28)
        .fontColor('#ffff4000')
        .margin({top:10,bottom:10})
      Image(this.currentItem.image)
        .width(200)
        .height(200)
        .borderRadius(12)
        .margin({bottom:20})
      Text(this.currentItem.text)
        .width('85%')
        .fontSize(22)
        .fontColor(Color.White)
        .textAlign(TextAlign.Center)
        .lineHeight(28)
      Text(this.luckText)
        .width('90%')
        .fontSize(20)
        .fontColor(Color.White)
        .textAlign(TextAlign.Center)
        .margin({top:15})
        .lineHeight(26)
    }
    .width('90%')
    .height('90%')
    .justifyContent(FlexAlign.Center)
    .scale({x:-1})
  }

  build(){
    Column(){
      Text("🐤墩墩鸡抽抽乐🐤")
        .fontSize(34)
        .fontColor(Color.Orange)
        .fontWeight(FontWeight.Bold)
        .backgroundColor(Color.Yellow)
        .margin({top:40})
        .borderRadius(10)
      Stack(){
        if (this.isFloag){
          this.method2()
        } else {
          this.method1()
        }
      }
      .width('85%')
      .height(450)
      .backgroundColor('#c1ffc900')
      .borderRadius(20)
      .margin({top:30})
      .border({width:2,color:"#ffffab00",style:BorderStyle.Dashed})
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
      Blank().height(30)
      Row(){
        Button("🐤 开始抽取")
          .onClick(()=>{
            this.rotateCount=180
            setTimeout(()=>{
              const randomIndex = Math.floor(Math.random() * this.fortuneData.length)
              this.currentItem = this.fortuneData[randomIndex]
              const luckIdx = Math.floor(Math.random() * this.luckTextList.length)
              this.luckText = this.luckTextList[luckIdx]
              this.isFloag = true
            },500)
          })
          .linearGradient({
            angle:90,
            colors:[["#fffabc01",0.0],["#fffa0202",1.0]]
          })
        Blank()
          .width(49)
        Button("✌ 再来一次")
          .onClick(()=>{
            this.rotateCount = 0
            setTimeout(()=>{
              this.isFloag = false
            },500)
          })
          .linearGradient({
            angle:90,
            colors:[["#ff8cfa10",0.0],["#ff00c4ff",1.0]]
          })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.img_background3'))
    .backgroundImageSize(ImageSize.Cover)
  }
}