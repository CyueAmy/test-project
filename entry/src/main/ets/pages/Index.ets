import { hdsEffect } from '@hms.hds.hdsBaseComponent';
import router from '@ohos.router';

export  class user{
  name:string
  age:number
  love?:string
  constructor(name:string,age:number,love?:string) {
    this.name = name
    this.age = age
    this.love = love
  }
}
@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  @State userName:string | undefined = ""
  @State password:string | undefined = ""
  @State buttonColor:string = "#ffbcb6b6"
  @State users:user = new user("🐤Cyue-Amy",20,"墩墩鸡")
  build() {  //构建
    //内部子组件 从上到下排列
    Column(){
      Text("墩门永存")
        .fontSize(40)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.Orange)
        .margin({top:10})
      Column(){
        Image($r('app.media.img_top'))
          .width(160)
          .height(160)
          .borderRadius(80)
          .margin({top:15})
      }
      Column(){
        TextInput({placeholder:"请输入账号",text:"admin"})
          .width('80%')
          .backgroundColor("#33ababab")
          .onChange((item:string)=>{
            this.userName = item
          })
        TextInput({placeholder:"请输入密码"})
          .width('80%')
          .backgroundColor("#33ababab")
          .type(InputType.Password)
          .onChange((item:string)=>{
            if(this.userName != undefined && this.userName.length >= 5){
              if(item.length >= 5){
                this.password = item
                this.buttonColor = "#ff286bff"
              } else{
                this.password = ""
                this.buttonColor = "#ff949292"
              }
            }
            this.password = item
          })
        Button("login")
          .type(ButtonType.Capsule)
          .width('60%')
          .backgroundColor(this.buttonColor)
          .onClick(()=>{
            if(this.password != undefined && this.password.length < 5){
              AlertDialog.show({message:"对不起，账号或密码输入不合法"})
            }
            if(this.password == undefined){
              AlertDialog.show({message:"数据不合法，重新输入"})
            }
            router.pushUrl({
              params:this.users,
              url:"pages/home1"
            })
          })
        Row(){
          Text("邮箱登录")
          Text("立即注册")
        }
        .width('80%')
        .justifyContent(FlexAlign.SpaceBetween)
      }
      .width('85%')
      .height('50%')
      .borderRadius(20)
      .shadow({offsetX:20,offsetY:6,color: "#fdec8655",radius:20})
      .backgroundColor("#b5fffa43")
      .margin({top:15})
      .justifyContent(FlexAlign.SpaceEvenly)
      Row(){
        Image($r('app.media.img_tubiao01'))
          .width(40)
        Image($r('app.media.img_tubiao02'))
          .width(40)
        Image($r('app.media.img_tubiao03'))
          .width(40)
      }
      .width('100%')
      .margin({top:40})
      .justifyContent(FlexAlign.SpaceEvenly)
    }
    .width('100%')
    .height('100%')
    .backgroundImage($r('app.media.img_background1'))
    .backgroundImageSize(ImageSize.Cover)
  }
}