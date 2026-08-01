// ==========================================
// AI助手 - 智能电影推荐对话页
// 文件: entry/src/main/ets/pages/AIAssistantPage.ets
// ==========================================

import { router } from '@kit.ArkUI';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { ChatMessage, MessageRole, MessageStatus, MovieRecommend, QUICK_PROMPTS } from '../models/ChatMessage';
import { aiService } from '../api/AiService';
import { ChatBubble } from '../components/ChatBubble';

const DOMAIN = 0x0001;

@Entry
@Component
export struct AIAssistantPage {
  @State chatHistory: ChatMessage[] = [];
  @State inputText: string = '';
  @State isAiTyping: boolean = false;
  @State showQuickPrompts: boolean = true;
  private scroller: Scroller = new Scroller();

  // 欢迎消息
  aboutToAppear(): void {
    const welcomeMsg = new ChatMessage(
      MessageRole.ASSISTANT,
      '嗨！我是你的AI电影推荐助手 🎬\n\n告诉我你此刻的心情、想看的类型，或者让给我一个描述，我会为你推荐最适合的电影～\n\n你可以试试下面这些快捷入口 👇',
      MessageStatus.DONE
    );
    this.chatHistory.push(welcomeMsg);
  }

  // 发送消息
  async sendMessage(): Promise<void> {
    const text = this.inputText.trim();
    if (text.length === 0 || this.isAiTyping) {
      return;
    }

    // 1. 添加用户消息
    const userMsg = new ChatMessage(MessageRole.USER, text, MessageStatus.DONE);
    this.chatHistory.push(userMsg);
    this.inputText = '';
    this.showQuickPrompts = false;

    // 2. 添加AI占位消息
    const aiMsg = new ChatMessage(MessageRole.ASSISTANT, '', MessageStatus.STREAMING);
    this.chatHistory.push(aiMsg);
    const aiMsgIndex = this.chatHistory.length - 1;
    this.isAiTyping = true;

    // 3. 滚动到底部
    this.scrollToBottom();

    // 4. 调用AI服务
    hilog.info(DOMAIN, 'AiPage', '调用 aiService.sendMessage...');
    try {
      const result = await aiService.sendMessage(text, this.chatHistory.slice(0, -1));
      hilog.info(DOMAIN, 'AiPage', '收到结果, text: %{public}s', result.fullText);

      // 5. 更新AI消息（全新 id 触发 ForEach 重建）
      const newMsg = new ChatMessage(MessageRole.ASSISTANT, result.fullText, MessageStatus.DONE);
      newMsg.recommendedMovies = result.recommendations;
      this.chatHistory[aiMsgIndex] = newMsg;
      this.chatHistory = [...this.chatHistory];

    } catch (error) {
      hilog.error(DOMAIN, 'AiPage', 'sendMessage 失败: %{public}s', JSON.stringify(error));
      // 6. 错误处理
      const errMsg = new ChatMessage(MessageRole.ASSISTANT, '抱歉，我暂时无法回复，请检查网络后重试 😢', MessageStatus.ERROR);
      this.chatHistory[aiMsgIndex] = errMsg;
      this.chatHistory = [...this.chatHistory];
    } finally {
      this.isAiTyping = false;
      this.scrollToBottom();
    }
  }

  // 快捷提示点击
  onQuickPromptClick(prompt: string): void {
    this.inputText = prompt;
    this.sendMessage();
  }

  // 推荐电影点击 - 跳转搜索
  onMovieRecommendClick(movie: MovieRecommend): void {
    router.pushUrl({
      url: 'pages/SearchPage',
      params: {
        keyword: movie.title
      }
    });
  }

  // 滚动到底部
  private scrollToBottom(): void {
    setTimeout(() => {
      this.scroller.scrollEdge(Edge.Bottom);
    }, 100);
  }

  build() {
    Column() {
      // ====== 顶部标题栏 ======
      Row() {
        Image($r('app.media.startIcon'))
          .width(24)
          .height(24)
          .onClick(() => router.back())

        Text('🤖 AI电影推荐')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
          .margin({ left: 8 })
          .layoutWeight(1)

        // 清空对话按钮
        Text('清空')
          .fontSize(14)
          .fontColor('#FF4444')
          .onClick(() => {
            this.chatHistory = [];
            this.showQuickPrompts = true;
            this.aboutToAppear();
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 10 })
      .backgroundColor('#FFFFFF')

      Divider().color('#F0F0F0').height(1)

      // ====== 聊天记录区域 ======
      Scroll(this.scroller) {
        Column({ space: 0 }) {
          // 时间标签
          Text(this.getCurrentTime())
            .fontSize(12)
            .fontColor('#CCCCCC')
            .margin({ top: 16, bottom: 8 })
            .width('100%')
            .textAlign(TextAlign.Center)

          // 消息列表
          ForEach(this.chatHistory, (msg: ChatMessage, index: number) => {
            ChatBubble({
              message: msg,
              onMovieClick: (movie: MovieRecommend) => {
                this.onMovieRecommendClick(movie);
              }
            })
          }, (msg: ChatMessage) => msg.id)

          // 快捷提示（初始显示）
          if (this.showQuickPrompts && this.chatHistory.length <= 1) {
            this.QuickPromptsSection()
          }
        }
        .width('100%')
      }
      .layoutWeight(1)
      .width('100%')
      .backgroundColor('#FAFAFA')
      .scrollBar(BarState.Off)

      // ====== 底部输入栏 ======
      Row({ space: 10 }) {
        // 输入框
        TextInput({ placeholder: '描述你想看的电影...', text: this.inputText })
          .layoutWeight(1)
          .height(44)
          .backgroundColor('#F0F0F0')
          .borderRadius(22)
          .padding({ left: 18, right: 18 })
          .fontSize(14)
          .onChange((value: string) => {
            this.inputText = value;
          })
          .onSubmit(() => {
            this.sendMessage();
          })

        // 发送按钮
        Button() {
          Image($r('app.media.startIcon'))
            .width(20)
            .height(20)
            .fillColor('#FFFFFF')
        }
        .width(44)
        .height(44)
        .borderRadius(22)
        .backgroundColor(this.inputText.trim().length > 0 ? '#FF4444' : '#CCCCCC')
        .enabled(this.inputText.trim().length > 0 && !this.isAiTyping)
        .onClick(() => {
          this.sendMessage();
        })
      }
      .width('100%')
      .padding({ left: 12, right: 12, top: 8, bottom: 8 })
      .backgroundColor('#FFFFFF')
      .shadow({ radius: 8, color: '#10000000', offsetX: 0, offsetY: -2 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FAFAFA')
  }

  // 快捷提示区域
  @Builder
  QuickPromptsSection() {
    Column({ space: 10 }) {
      Text('💡 试试这样说')
        .fontSize(13)
        .fontColor('#AAAAAA')
        .margin({ left: 12, top: 8 })

      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start }) {
        ForEach(QUICK_PROMPTS, (prompt: string) => {
          Text(prompt)
            .fontSize(13)
            .fontColor('#555555')
            .backgroundColor('#FFFFFF')
            .padding({ left: 14, right: 14, top: 8, bottom: 8 })
            .borderRadius(20)
            .border({ width: 1, color: '#EEEEEE' })
            .margin(6)
            .shadow({ radius: 1, color: '#08000000', offsetX: 0, offsetY: 1 })
            .onClick(() => {
              this.onQuickPromptClick(prompt);
            })
        })
      }
      .padding({ left: 12, right: 12, bottom: 16 })
      .width('100%')
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }

  // 获取当前时间字符串
  private getCurrentTime(): string {
    const now = new Date();
    const h = now.getHours().toString().padStart(2, '0');
    const m = now.getMinutes().toString().padStart(2, '0');
    return `今天 ${h}:${m}`;
  }
}
