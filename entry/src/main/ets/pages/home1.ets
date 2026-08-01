import { promptAction } from '@kit.ArkUI';
import router from '@ohos.router';
import {user} from './Index'
import {AIAssistantPage2} from './AIAssistantPage2'
import {fanzhuan} from './fanzhuan'

class shopping{
  Img:ResourceStr = ''
  name:string = ''
  // 出生就带着 构造函数
  // 空参构造
  constructor(img:ResourceStr,name:string) {
    this.Img = img
    this.name = name
  }
}
let sho:shopping = new shopping($r('app.media.img_top'),"")
let arrSH:shopping[] = [
  new shopping($r('app.media.img_ddj_lb1'),"草莓鸡"),
  new shopping($r('app.media.img_ddj_lb2'),"西兰花鸡"),
  new shopping($r('app.media.img_ddj_lb3'),"汉堡鸡"),
  new shopping($r('app.media.img_ddj_lb4'),"螃蟹鸡"),
  new shopping($r('app.media.img_ddj_lb5'),"章鱼鸡"),
  new shopping($r('app.media.img_ddj_lb6'),"香蕉鸡"),
]

@Entry
@Component
struct home1 {
  //登录页面传递参数
  @State resultRouter:user | undefined = router.getParams() as user
  @State Mindex:number = 0
  @State showListDialog:boolean = false

  build() {
    Column(){
      Tabs({barPosition:BarPosition.End}){
        TabContent(){
          Column(){
            this.homeOne()
          }
          .width('100%')
          .height('100%')
          .backgroundImage($r('app.media.img_background4'))
          .backgroundImageSize(ImageSize.Cover)
        }
        .tabBar(this.tabsStyles("首页",$r('app.media.img_d3_house_l'),$r('app.media.img_d3_house_h'),0))
        TabContent(){
          Column(){
            fanzhuan()
          }
        }
        .tabBar(this.tabsStyles("空间",$r('app.media.img_d3_sun_l'),$r('app.media.img_d3_sun_h'),1))
        TabContent(){
          Column(){
            AIAssistantPage2()
          }
        }
        .tabBar(this.tabsStyles("助手",$r('app.media.img_d3_worldclock_l'),$r('app.media.img_d3_worldclock_h'),2))
        TabContent(){
          Column(){
            this.HomeFour(this.resultRouter)
          }
          .width('100%')
          .height('100%')
        }
        .tabBar(this.tabsStyles("个人",$r('app.media.img_d3_person_l'),$r('app.media.img_d3_person_h'),3))
      }
      .onChange((index:number) => {
        this.Mindex = index
      })

      if (this.showListDialog){
        Column(){
        }
        .width('100%')
        .height('100%')
        .backgroundColor('rgba(0,0,0,0.5)')
        .position({x:0,y:0})
        .onClick(() => {
          this.showListDialog = false
        })
        Column(){
          Column(){
            Text('墩墩鸡大王')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .margin({bottom:15})
              .fontColor('#333333')
            Column() {
              Text('1. 原味鸡')
                .fontSize(16)
                .margin({bottom:8})
                .fontColor('#555555')
              Text('2. 炸鸡')
                .fontSize(16)
                .margin({bottom:8})
                .fontColor('#555555')
              Text('3. 鸡腿鸡')
                .fontSize(16)
                .margin({bottom:8})
                .fontColor('#555555')
              Text('4. 墩墩狐')
                .fontSize(16)
                .margin({bottom:8})
                .fontColor('#555555')
              Text('5. 乌骨鸡')
                .fontSize(16)
                .margin({bottom:8})
                .fontColor('#555555')
              Text('6. 椰子鸡')
                .fontSize(16)
                .fontColor('#555555')
            }
            .width('100%')
            .padding({left:20})
            Button('关闭')
              .width('80%')
              .height(40)
              .backgroundColor('#ffffda00')
              .borderRadius(8)
              .margin({top:20})
              .onClick(() => {
                this.showListDialog = false
              })
          }
          .width('80%')
          .padding(20)
          .backgroundColor(Color.White)
          .borderRadius(20)
          .justifyContent(FlexAlign.Center)
        }
        .width('100%')
        .height('100%')
        .justifyContent(FlexAlign.Center)
        .position({x:0, y:0})
      }
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  tabsStyles(tabsName:string,ImageLanse:ResourceStr,ImageHuise:ResourceStr,DIndex:number){
    Column(){
      Image(this.Mindex == DIndex ? ImageLanse : ImageHuise)
        .width(20)
      Text(tabsName)
        .fontColor(this.Mindex == DIndex ? "#ff3738ff" : "#000")
        .fontSize(12)
    }
  }

  @Builder
  homeOne(){
    Row(){
      Image($r('app.media.img_top'))
        .width(50)
        .borderRadius(25)
      TextInput({placeholder:"搜索"})
        .width('65%')
        .backgroundColor("#3c7e7d7d")
      Button("列表")
        .width('15%')
        .backgroundColor("#ff12abfd")
        .onClick(() => {
          this.showListDialog = true
        })
    }
    .width('100%')
    .margin({top:5})
    .justifyContent(FlexAlign.SpaceEvenly)

    Stack(){
      Swiper(){
        Image($r('app.media.img_ddj_lunbo1'))
        Image($r('app.media.img_ddj_lunbo2'))
        Image($r('app.media.img_ddj_lunbo3'))
        Image($r('app.media.img_ddj_lunbo4'))
        Image($r('app.media.img_ddj_lunbo5'))
        Image($r('app.media.img_ddj_lunbo6'))
        Image($r('app.media.img_ddj_lunbo7'))
      }
      .width('100%')
      .height('100%')
      .borderRadius(20)
      .margin({top: 10})
      .autoPlay(true)

      Row(){
        Column(){
          Row(){
            Text("墩")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
          Row(){
            Text("墩")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
          Row(){
            Text("驾")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
          Row(){
            Text("到")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
        }
        .width('25%')
        Image($r('app.media.img_ddj_qian1'))
          .width('50%')
          .height('100%')
        Column(){
          Row(){
            Text("通")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
          Row(){
            Text("通")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
          Row(){
            Text("闪")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
          Row(){
            Text("开")
              .fontSize(24)
              .fontColor(Color.White)
          }
          .height('25%')
        }
        .width('25%')
      }
      .width('90%')
      .height('40%')
      .backgroundColor("#fffccb0b")
      .position({x:18,y:202})
    }
    .width('95%')
    .height('50%')

    Column(){
      Text("墩墩鸡图鉴")
        .fontSize(30)
        .fontColor("#ff63afff")
        .fontWeight(FontWeight.Bold)
    }
    .width(200)
    .height(35)
    .backgroundColor("#fffff969")
    .borderRadius(10)
    .margin({top: 10})

    Scroll(){
      Column(){
        Grid(){
          GridItem(){
            Column(){
              Image($r('app.media.img_ddj_wg1'))
                .width('100%')
                .height('80%')
              Text("原味鸡")
                .fontSize(15)
            }
          }
          .width(100)
          .height(100)
          GridItem(){
            Column(){
              Image($r('app.media.img_ddj_wg2'))
                .width('100%')
                .height('80%')
              Text("炸鸡")
                .fontSize(15)
            }
          }
          .width(100)
          .height(100)
          GridItem(){
            Column(){
              Image($r('app.media.img_ddj_wg3'))
                .width('100%')
                .height('80%')
              Text("鸡腿鸡")
                .fontSize(15)
            }
          }
          .width(100)
          .height(100)
          GridItem(){
            Column(){
              Image($r('app.media.img_ddj_wg4'))
                .width('100%')
                .height('80%')
              Text("墩墩狐")
                .fontSize(15)
            }
          }
          .width(115)
          .height(100)
          GridItem(){
            Column(){
              Image($r('app.media.img_ddj_wg5'))
                .width('100%')
                .height('80%')
              Text("乌骨鸡")
                .fontSize(15)
            }
          }
          .width(100)
          .height(100)
          GridItem(){
            Column(){
              Image($r('app.media.img_ddj_wg6'))
                .width('100%')
                .height('80%')
              Text("椰子鸡")
                .fontSize(15)
            }
          }
          .width(100)
          .height(100)
        }
        .width('90%')
        .height(220)
        .margin({top: 10})
        .borderRadius(20)
        .backgroundColor(Color.White)
        .columnsTemplate('1fr 1fr 1fr')
        .rowsTemplate('1fr 1fr')
        ForEach(arrSH, (a:shopping,index:number)=>{
          Row(){
            Image(a.Img)
              .width(60)
            Blank()
              .width(90)
            Text(a.name)
          }
          .width('90%')
          .height(70)
          .shadow({offsetX:12,offsetY:5,color:"#ff999797",radius:8})
        })
      }
    }
    .height('30%')
  }

  @Builder
  HomeFour(name:user | undefined){
    if (name == undefined){
      Column(){
        Button("请登录")
          .width('70%')
          .position({x:55,y:200})
          .backgroundColor('#b30187fd')
          .onClick(()=>{
            router.pushUrl({url:"pages/Index",params:200})
          })
      }
      .width('100%')
      .height('100%')
      .backgroundImage($r('app.media.img_background5'))
      .backgroundImageSize(ImageSize.Cover)
    }else {
      Column(){
        Column(){
          Text("我的")
            .fontSize(30)
            .fontWeight(FontWeight.Bold)
            .margin({left:-250})
        }
        .width('90%')
        .height('8%')
        .margin({top:10})
        Column(){
          Row(){
            Row(){
              Image($r('app.media.img_top1'))
                .width(60)
                .height(60)
                .borderRadius(30)
            }
            .width('28%')
            .height('100%')
            Column(){
              Row(){
                Text(name.name)
                  .fontSize(25)
                  .margin({top:12})
              }
              .width('100%')
              .height('60%')
              Row(){
                Text("种自己的花，爱自己的宇宙")
                  .fontSize(15)
              }
              .width('100%')
              .height('35%')
            }
            .width('72%')
            .height('100%')
          }
          .width('90%')
          .height('100%')
        }
        .width('90%')
        .height('13%')
        .backgroundColor("#ccffde96")
        .shadow({offsetX:20,offsetY:6,color: "#fdffaa82",radius:20})
        .borderRadius(30)
        .margin({bottom:10})
        Column(){
          Image($r('app.media.img_ddj_gr'))
            .width('85%')
            .height('70%')
            .margin({top:25})
            .borderRadius(10)
          Column(){
            Text("           我们是\n 超级无敌宇宙霹雳\n   南波万小鸡仔队")
              .fontSize(22)
          }
          .width('85%')
        }
        .width('90%')
        .height('60%')
        .borderRadius(30)
        .backgroundColor("#ccffdf96")
        .shadow({offsetX:20,offsetY:6,color: "#fdffaa82",radius:20})
        Button("退出登录")
          .width('60%')
          .margin({top:20})
          .onClick(()=>{
            router.pushUrl({url:"pages/Index",params:200})
          })
      }
      .width('100%')
      .height('100%')
      .backgroundImage($r('app.media.img_background5'))
    }

  }
}
