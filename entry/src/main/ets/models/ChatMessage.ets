// ==========================================
// AI助手 - 聊天消息数据模型
// 文件: entry/src/main/ets/models/ChatMessage.ets
// ==========================================

// 消息角色枚举
export enum MessageRole {
  USER = 'user',       // 用户消息
  ASSISTANT = 'assistant', // AI回复
  SYSTEM = 'system'    // 系统提示
}

// 消息状态枚举
export enum MessageStatus {
  SENDING = 'sending',   // 发送中
  STREAMING = 'streaming', // AI流式回复中
  DONE = 'done',         // 完成
  ERROR = 'error'        // 错误
}

// 聊天消息模型
export class ChatMessage {
  id: string = '';
  role: MessageRole = MessageRole.USER;
  content: string = '';
  status: MessageStatus = MessageStatus.DONE;
  timestamp: number = Date.now();
  // AI推荐可能关联的电影列表
  recommendedMovies: MovieRecommend[] = [];

  constructor(
    role: MessageRole,
    content: string,
    status: MessageStatus = MessageStatus.DONE
  ) {
    this.id = `msg_${Date.now()}_${Math.floor(Math.random() * 10000)}`;
    this.role = role;
    this.content = content;
    this.status = status;
    this.timestamp = Date.now();
  }
}

// AI推荐的电影信息
export class MovieRecommend {
  title: string = '';
  reason: string = '';  // 推荐理由
  tmdbId: number = 0;   // TMDB电影ID（可选，用于跳转详情）

  constructor(title: string, reason: string, tmdbId: number = 0) {
    this.title = title;
    this.reason = reason;
    this.tmdbId = tmdbId;
  }
}

// AI对话上下文
export interface ChatContext {
  messages: ChatMessage[];
  maxHistory: number;  // 最大历史消息数
}

// 预设场景快捷入口
// export const QUICK_PROMPTS: string[] = [
//   '🎭 推荐几部烧脑的悬疑电影',
//   '😂 想看轻松搞笑的喜剧片',
//   '💕 适合情侣一起看的爱情电影',
//   '🎬 豆瓣评分9.0以上的经典电影',
//   '🚀 视觉效果震撼的科幻大片',
//   '😢 让人感动落泪的催泪电影'
// ];

// 墩墩鸡快捷提问词
export const QUICK_PROMPTS: string[] = [
  "墩墩鸡完整角色设定是什么",
  "墩墩鸡有哪些系列盲盒周边",
  "墩墩鸡经典表情包大全",
  "墩墩鸡漫画主线剧情介绍",
  "墩墩鸡联名合作产品有哪些",
  "墩墩鸡隐藏彩蛋和冷知识",
  "墩墩鸡的伙伴角色介绍"
];
