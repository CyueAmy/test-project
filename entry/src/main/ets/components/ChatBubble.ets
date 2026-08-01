// ==========================================
// AI助手 - 聊天气泡组件
// 文件: entry/src/main/ets/components/ChatBubble.ets
// ==========================================

import { ChatMessage, MessageRole, MessageStatus, MovieRecommend } from '../models/ChatMessage';
import { TypingIndicator } from './TypingIndicator';

@Component
export struct ChatBubble {
  @Prop message: ChatMessage;
  // 点击推荐电影的回调
  onMovieClick?: (movie: MovieRecommend) => void;

  build() {
    Row() {
      if (this.message.role === MessageRole.USER) {
        // 用户消息：靠右
        Blank()
        this.UserBubble()
      } else {
        // AI消息：靠左
        this.AiBubble()
        Blank()
      }
    }
    .width('100%')
    .padding({ left: 12, right: 12, top: 6, bottom: 6 })
  }

  @Builder
  UserBubble() {
    Column({ space: 0 }) {
      Text(this.message.content)
        .fontSize(15)
        .fontColor('#FFFFFF')
        .padding({ left: 16, right: 16, top: 10, bottom: 10 })
    }
    .constraintSize({ maxWidth: '75%' })
    .backgroundColor('#FF4444')
    .borderRadius({ topLeft: 16, topRight: 4, bottomLeft: 16, bottomRight: 16 })
    .shadow({ radius: 2, color: '#10000000', offsetX: 0, offsetY: 1 })
  }

  @Builder
  AiBubble() {
    Column({ space: 8 }) {
      // AI头像标签
      Row({ space: 6 }) {
        Text('🤖')
          .fontSize(16)
        Text('AI推荐')
          .fontSize(12)
          .fontColor('#FF4444')
          .fontWeight(FontWeight.Medium)
      }
      .padding({ bottom: 4 })

      // AI回复内容或打字动画
      if (this.message.status === MessageStatus.STREAMING) {
        Column({ space: 6 }) {
          Text(this.message.content || '思考中...')
            .fontSize(15)
            .fontColor('#333333')
            .padding({ left: 16, right: 16, top: 10, bottom: 6 })

          TypingIndicator()
            .margin({ left: 16, bottom: 10 })
        }
        .backgroundColor('#F8F8F8')
        .borderRadius({ topLeft: 4, topRight: 16, bottomLeft: 16, bottomRight: 16 })
      } else if (this.message.status === MessageStatus.ERROR) {
        Text(this.message.content || '抱歉，出了点问题，请重试')
          .fontSize(15)
          .fontColor('#999999')
          .padding({ left: 16, right: 16, top: 10, bottom: 10 })
          .backgroundColor('#F8F8F8')
          .borderRadius({ topLeft: 4, topRight: 16, bottomLeft: 16, bottomRight: 16 })
      } else {
        Column({ space: 4 }) {
          Text(this.message.content)
            .fontSize(15)
            .fontColor('#333333')
            .lineHeight(22)
            .padding({ left: 16, right: 16, top: 10, bottom: 4 })

          // 推荐电影列表（可点击）
          if (this.message.recommendedMovies.length > 0) {
            Column({ space: 6 }) {
              ForEach(this.message.recommendedMovies, (movie: MovieRecommend) => {
                this.MovieRecommendCard(movie)
              })
            }
            .padding({ left: 12, right: 12, bottom: 10 })
            .width('100%')
          }
        }
        .backgroundColor('#F8F8F8')
        .borderRadius({ topLeft: 4, topRight: 16, bottomLeft: 16, bottomRight: 16 })
        .shadow({ radius: 1, color: '#08000000', offsetX: 0, offsetY: 1 })
      }
    }
    .constraintSize({ maxWidth: '82%' })
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  MovieRecommendCard(movie: MovieRecommend) {
    Row({ space: 8 }) {
      Column({ space: 2 }) {
        Text(movie.title)
          .fontSize(14)
          .fontWeight(FontWeight.Bold)
          .fontColor('#333333')
        Text(movie.reason)
          .fontSize(12)
          .fontColor('#888888')
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      // 查看按钮
      Text('查看 ›')
        .fontSize(12)
        .fontColor('#FF4444')
        .fontWeight(FontWeight.Medium)
    }
    .width('100%')
    .padding(10)
    .backgroundColor('#FFFFFF')
    .borderRadius(8)
    .border({ width: 1, color: '#FFEEEE' })
    .onClick(() => {
      if (this.onMovieClick) {
        this.onMovieClick(movie);
      }
    })
  }
}
