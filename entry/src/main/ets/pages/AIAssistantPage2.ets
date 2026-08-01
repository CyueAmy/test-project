// ==========================================
// AI助手 - 墩墩鸡大师IP问答对话页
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
export struct AIAssistantPage2 {
  @State chatHistory: ChatMessage[] = [];
  @State inputText: string = '';
  @State isAiTyping: boolean = false;
  @State showQuickPrompts: boolean = true;
  private scroller: Scroller = new Scroller();

  aboutToAppear(): void {
    const welcomeMsg = new ChatMessage(
      MessageRole.ASSISTANT,
      '咕咕咕！我是墩墩鸡大王 🐥\n\n全网最全墩墩鸡IP知识库在这里！不管是墩墩鸡角色设定、系列周边、漫画剧情、表情包、联名产品、衍生小故事，还是隐藏彩蛋我全都知道～\n\n你可以试试下方快捷提问快速了解墩墩鸡👇',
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

    // 4. 调用AI服务（墩墩鸡问答专用）
    hilog.info(DOMAIN, 'DunJiPage', '调用墩墩鸡知识库 aiService.sendMessage...');
    try {
      const result = await aiService.sendMessage(text, this.chatHistory.slice(0, -1));
      hilog.info(DOMAIN, 'DunJiPage', '墩墩鸡知识库返回内容, text: %{public}s', result.fullText);

      // 5. 更新AI消息（全新 id 触发 ForEach 重建）
      const newMsg = new ChatMessage(MessageRole.ASSISTANT, result.fullText, MessageStatus.DONE);
      newMsg.recommendedMovies = result.recommendations;
      this.chatHistory[aiMsgIndex] = newMsg;
      this.chatHistory = [...this.chatHistory];

    } catch (error) {
      hilog.error(DOMAIN, 'DunJiPage', '墩墩鸡问答请求失败: %{public}s', JSON.stringify(error));
      // 6. 错误处理 - 墩墩鸡可爱报错文案
      const errMsg = new ChatMessage(MessageRole.ASSISTANT, '啾啾~墩墩鸡知识库暂时掉线啦，检查网络再问问我墩墩鸡的事情吧🥺', MessageStatus.ERROR);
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

  // 推荐卡片点击（此处可改为墩墩鸡周边/系列跳转，保留原有逻辑兼容）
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

        Text('🐥 墩墩鸡大师知识库')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFB344')
          .margin({ left: 8 })
          .layoutWeight(1)

        // 清空对话按钮
        Text('清空对话')
          .fontSize(14)
          .fontColor('#FF8822')
          .onClick(() => {
            this.chatHistory = [];
            this.showQuickPrompts = true;
            this.aboutToAppear();
          })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 10 })
      .backgroundColor('#FFF9E8')

      Divider().color('#FFE9C2').height(1)

      // ====== 聊天记录区域 ======
      Scroll(this.scroller) {
        Column({ space: 0 }) {
          // 时间标签
          Text(this.getCurrentTime())
            .fontSize(12)
            .fontColor('#DDC899')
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
      .backgroundColor('#FFFDF5')
      .scrollBar(BarState.Off)

      // ====== 底部输入栏 ======
      Row({ space: 10 }) {
        // 输入框
        TextInput({ placeholder: '输入你想了解的墩墩鸡相关问题...', text: this.inputText })
          .layoutWeight(1)
          .height(44)
          .backgroundColor('#FFF2D9')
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
        .backgroundColor(this.inputText.trim().length > 0 ? '#FFB344' : '#E8D6B0')
        .enabled(this.inputText.trim().length > 0 && !this.isAiTyping)
        .onClick(() => {
          this.sendMessage();
        })
      }
      .width('100%')
      .padding({ left: 12, right: 12, top: 8, bottom: 8 })
      .backgroundColor('#FFFFFF')
      .shadow({ radius: 8, color: '#10FFBB22', offsetX: 0, offsetY: -2 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFDF5')
  }

  // 快捷提示区域 - 墩墩鸡专属提问模板
  @Builder
  QuickPromptsSection() {
    Column({ space: 10 }) {
      Text('🐥 快速提问墩墩鸡')
        .fontSize(13)
        .fontColor('#CCAA66')
        .margin({ left: 12, top: 8 })

      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start }) {
        ForEach(QUICK_PROMPTS, (prompt: string) => {
          Text(prompt)
            .fontSize(13)
            .fontColor('#664422')
            .backgroundColor('#FFF9E8')
            .padding({ left: 14, right: 14, top: 8, bottom: 8 })
            .borderRadius(20)
            .border({ width: 1, color: '#FFE0B0' })
            .margin(6)
            .shadow({ radius: 1, color: '#08FFAA22', offsetX: 0, offsetY: 1 })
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
    return `咕咕 今天 ${h}:${m}`;
  }
}