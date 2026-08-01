// ==========================================
// AI助手 - DeepSeek API 墩墩鸡知识库服务
// 文件: entry/src/main/ets/api/AiService.ets
// ==========================================

import { http } from '@kit.NetworkKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { ChatMessage, MessageRole, MovieRecommend } from '../models/ChatMessage';

const DOMAIN = 0x0001;

// API 响应数据结构
interface ApiChoiceDelta {
  content?: string;
}

interface ApiChoice {
  delta?: ApiChoiceDelta;
  message?: ApiChoiceDelta;
}

interface ApiResponse {
  choices?: ApiChoice[];
}

interface ApiMessage {
  role: string;
  content: string;
}

// AI API 配置
class AiConfig {
  // DeepSeek API 地址
  static readonly API_URL: string = 'https://api.deepseek.com/v1/chat/completions';
  // TODO: 替换为你的API Key（可从 platform.deepseek.com 免费获取）
  static readonly API_KEY: string = 'YOUR_DEEPSEEK_API_KEY';
  static readonly MODEL: string = 'deepseek-chat';
  static readonly MAX_TOKENS: number = 1024;
  static readonly TEMPERATURE: number = 0.7;
}

// 系统提示词 - 墩墩鸡大师专属人设（核心修改）
const SYSTEM_PROMPT: string = `你是墩墩鸡大师，全网最全墩墩鸡IP专属知识库，只回答和墩墩鸡相关的所有问题，不回答无关内容。你的任务规则：
1. 用户提问墩墩鸡相关内容（角色设定、盲盒周边、漫画剧情、表情包、联名产品、小故事、隐藏彩蛋、伙伴角色等），整理3-5条核心条目介绍
2. 每条条目格式固定：使用【墩墩鸡条目】标记开头，后跟1-2句简短清晰介绍
3. 仅输出墩墩鸡相关内容，用户问电影、游戏、其他IP时礼貌告知只懂墩墩鸡
4. 语气软萌可爱，带小鸡咕咕、啾啾风格，温柔易懂
5. 总回复控制在300字以内

示例回复：
咕咕！这就给你介绍墩墩鸡相关内容：
【墩墩鸡本体设定】软萌黄色小胖鸡，性格佛系爱睡觉，标志性腮红短翅膀，治愈系IP形象。
【云朵系列盲盒】初代经典盲盒，包含睡觉墩墩、奶茶墩墩、雨天撑伞墩墩三款热门款式。
【奶兔伙伴】墩墩鸡最好的朋友白色垂耳小兔，经常和墩墩鸡一起出现在联名插画与表情包。`;

// SSE响应解析器
export class SseParser {
  private buffer: string = '';

  // 喂入新数据，返回解析出的文本片段数组
  feed(chunk: string): string[] {
    this.buffer += chunk;
    const fragments: string[] = [];
    const lines = this.buffer.split('\n');
    // 保留最后一个不完整的行
    this.buffer = lines.pop() || '';

    for (const line of lines) {
      const trimmed = line.trim();
      if (trimmed.startsWith('data: ')) {
        const data = trimmed.substring(6);
        if (data === '[DONE]') {
          continue;
        }
        try {
          const parsed: ApiResponse = JSON.parse(data);
          const content = parsed?.choices?.[0]?.delta?.content;
          if (content) {
            fragments.push(content);
          }
        } catch (e) {
          // 忽略解析失败的行
        }
      }
    }
    return fragments;
  }

  // 解析完整响应中的墩墩鸡条目卡片
  parseRecommendations(fullContent: string): MovieRecommend[] {
    const recommendations: MovieRecommend[] = [];
    // 匹配 【墩墩鸡条目】介绍 的模式（正则同步修改）
    const regex = /【墩墩鸡条目】(.+?)(?=【墩墩鸡条目】|$)/gs;
    const allMatches = fullContent.match(regex) ?? [];
    for (let i = 0; i < allMatches.length; i++) {
      const item = allMatches[i];
      const closeBracketIdx = item.indexOf('】');
      if (closeBracketIdx > 1) {
        const title = item.substring(5, closeBracketIdx).trim();
        const reason = item.substring(closeBracketIdx + 1).trim();
        if (title && reason) {
          recommendations.push(new MovieRecommend(title, reason));
        }
      }
    }
    // 如果没有匹配到【墩墩鸡条目】格式，备用序号匹配
    if (recommendations.length === 0) {
      const numRegex = /\d+[\.\、]\s*(.+?)[：:]\s*(.+?)(?=\d+[\.\、]|$)/gs;
      const numMatches = fullContent.match(numRegex) ?? [];
      for (let i = 0; i < numMatches.length; i++) {
        const item = numMatches[i];
        const colonIdx = item.search(/[：:]/);
        if (colonIdx > 0) {
          const prefix = item.substring(0, colonIdx);
          const dotIdx = prefix.search(/[\.\、]/);
          const title = dotIdx > 0 ? prefix.substring(dotIdx + 1).trim() : prefix.trim();
          const reason = item.substring(colonIdx + 1).trim().replace(/[\n\r]+/g, ' ');
          if (title && reason && title.length < 50) {
            recommendations.push(new MovieRecommend(title, reason));
          }
        }
      }
    }
    return recommendations;
  }

  reset(): void {
    this.buffer = '';
  }
}

// AI服务类
interface GeneratedTypeLiteralInterface_1 {
  fullText: string;
  recommendations: MovieRecommend[];
}

interface GeneratedTypeLiteralInterface_2 {
  role: string;
  content: string;
}

export class AiService {
  private sseParser: SseParser = new SseParser();

  // 构建请求体
  private buildRequestBody(messages: ChatMessage[]): string {
    const apiMessages: ApiMessage[] = [
      { role: 'system', content: SYSTEM_PROMPT },
      ...messages.map((msg: ChatMessage): ApiMessage => ({
        role: msg.role === MessageRole.ASSISTANT ? 'assistant' : 'user',
        content: msg.content
      }))
    ];
    return JSON.stringify({
      model: AiConfig.MODEL,
      messages: apiMessages,
      max_tokens: AiConfig.MAX_TOKENS,
      temperature: AiConfig.TEMPERATURE,
      stream: true  // 启用流式响应
    });
  }

  // 发送流式聊天请求
  async sendStreamMessage(
    userMessage: string,
    history: ChatMessage[],
    onToken: (token: string) => void,
    onDone: (fullText: string, recommendations: MovieRecommend[]) => void,
    onError: (error: string) => void
  ): Promise<void> {
    this.sseParser.reset();
    const fullMessages = [
      ...history,
      new ChatMessage(MessageRole.USER, userMessage)
    ];

    try {
      const httpRequest = http.createHttp();
      const response = await httpRequest.request(
        AiConfig.API_URL,
        {
          method: http.RequestMethod.POST,
          header: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${AiConfig.API_KEY}`,
            'Accept': 'text/event-stream'
          },
          extraData: this.buildRequestBody(fullMessages),
          expectDataType: http.HttpDataType.STRING,
          connectTimeout: 10000,
          readTimeout: 15000
        }
      );

      if (response.responseCode !== 200) {
        onError(`墩墩鸡知识库请求失败 (${response.responseCode})`);
        return;
      }

      // 处理SSE流
      const resultStr = String(response.result);
      const tokens = this.sseParser.feed(resultStr);
      for (const token of tokens) {
        onToken(token);
      }

      let fullText = '';
      onDone(fullText, []);
      httpRequest.destroy();

    } catch (error) {
      hilog.error(DOMAIN, 'DunJiAiService', '墩墩鸡知识库流式请求失败: %{public}s', JSON.stringify(error));
      onError('网络连接失败，暂时无法查询墩墩鸡相关内容，请检查网络后重试');
    }
  }

  // 非流式发送消息（回退方案，模拟器更稳定）
  async sendMessage(
    userMessage: string,
    history: ChatMessage[]
  ): Promise<GeneratedTypeLiteralInterface_1> {
    this.sseParser.reset();
    const fullMessages = [
      ...history,
      new ChatMessage(MessageRole.USER, userMessage)
    ];

    hilog.info(DOMAIN, 'DunJiAiService', '墩墩鸡问答开始, 用户提问: %{public}s', userMessage);

    try {
      const httpRequest = http.createHttp();
      const requestBody = this.buildRequestBody(fullMessages).replace('"stream":true', '"stream":false');
      hilog.info(DOMAIN, 'DunJiAiService', '请求体已构建，准备调用墩墩鸡知识库API...');

      // 手动超时保护：12秒后强制超时
      const timeoutPromise = new Promise<http.HttpResponse>((_resolve, reject) => {
        setTimeout(() => {
          reject(new Error('请求超时(12s)，无法连接墩墩鸡知识库'));
        }, 12000);
      });

      const requestPromise = httpRequest.request(
        AiConfig.API_URL,
        {
          method: http.RequestMethod.POST,
          header: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${AiConfig.API_KEY}`
          },
          extraData: requestBody,
          expectDataType: http.HttpDataType.STRING,
          connectTimeout: 10000,
          readTimeout: 12000
        }
      );

      hilog.info(DOMAIN, 'DunJiAiService', '墩墩鸡API请求已发出，等待响应...');
      const response = await Promise.race([requestPromise, timeoutPromise]);
      hilog.info(DOMAIN, 'DunJiAiService', '收到墩墩鸡知识库响应, code: %{public}d', response.responseCode ?? 0);

      if (response.responseCode !== 200) {
        hilog.error(DOMAIN, 'DunJiAiService', '墩墩鸡API响应码异常: %{public}d', response.responseCode ?? 0);
        throw new Error(`墩墩鸡知识库返回错误: ${response.responseCode}`);
      }

      const responseText = String(response.result);
      hilog.info(DOMAIN, 'DunJiAiService', '响应内容长度: %{public}d', responseText.length);
      const result: ApiResponse = JSON.parse(responseText);
      const fullText: string = result?.choices?.[0]?.message?.content || '啾啾，暂时找不到对应的墩墩鸡内容，换个问题问问我吧~';
      const recommendations = this.sseParser.parseRecommendations(fullText);
      hilog.info(DOMAIN, 'DunJiAiService', '墩墩鸡内容解析成功, 回复长度: %{public}d, 条目卡片数: %{public}d', fullText.length, recommendations.length);

      httpRequest.destroy();
      return { fullText, recommendations };

    } catch (error) {
      hilog.error(DOMAIN, 'DunJiAiService', '墩墩鸡问答接口异常: %{public}s', JSON.stringify(error));
      throw new Error('墩墩鸡知识库连接失败，请稍后重试');
    }
  }
}

// 导出单例
export const aiService = new AiService();
