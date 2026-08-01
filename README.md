# 🐤 墩墩鸡 (DunDunJi) — HarmonyOS 多合一应用

基于 **HarmonyOS** 平台开发的综合学习实践项目，以萌趣卡通 IP「**墩墩鸡**」为主题，集成了**登录认证、多标签主页、AI 智能助手、抽卡互动、占卜翻牌**等多种功能。

---

## 📱 功能概览

| 功能模块             | 说明                                              |
| ---------------- | ----------------------------------------------- |
| 🔐 **登录页**       | 用户名 / 密码登录，带表单验证，登录后跳转主页并传递用户参数                 |
| 🏠 **主页（4 Tab）** | 首页展示（轮播图 + 网格 + 列表）、空间（抽卡游戏）、助手（AI 对话）、我的（用户信息） |
| 🤖 **AI 墩墩鸡大师**  | 对接 **DeepSeek API**，打造墩墩鸡专属知识库，支持 SSE 流式与非流式对话  |
| 🎴 **墩墩鸡抽抽乐**    | 点击翻牌随机抽取墩墩鸡角色，搭配励志语录的互动小游戏                      |
| 🔮 **占卜翻牌**      | 魔法卡牌翻转动画，随机抽取运势签文                               |
| 🎨 **动画练习**      | 旋转动画、阴影布局等 ArkUI 基础练习页面                         |

---

## 🛠 技术栈

| 层级           | 技术                                     |
| ------------ | -------------------------------------- |
| **操作系统**     | HarmonyOS (API 6.0.2 / SDK 22)         |
| **开发语言**     | ArkTS（HarmonyOS 版 TypeScript）          |
| **UI 框架**    | ArkUI（声明式 UI）                          |
| **构建工具**     | Hvigor（鸿蒙原生构建）                         |
| **包管理器**     | ohpm (OpenHarmony Package Manager)     |
| **IDE**      | DevEco Studio                          |
| **HTTP 客户端** | `@kit.NetworkKit`（系统内置）                |
| **AI 后端**    | DeepSeek API (`deepseek-chat` 模型)      |
| **路由**       | `@ohos.router`（系统内置）                   |
| **测试**       | `@ohos/hypium` + `@ohos/hamock`        |
| **代码检查**     | code-linter (TypeScript-ESLint + 安全规则) |

---

## 📁 项目结构

```
Project/
├── AppScope/                         # App 全局资源（图标、应用名称）
│   └── resources/base/
│       ├── element/string.json       # App 名称
│       └── media/                    # 应用图标
├── entry/                            # 主模块
│   └── src/main/
│       ├── ets/
│       │   ├── api/
│       │   │   └── AiService.ets              # DeepSeek API 服务（SSE + 非流式）
│       │   ├── components/
│       │   │   ├── ChatBubble.ets             # 聊天气泡组件（用户/AI）
│       │   │   └── TypingIndicator.ets        # AI 输入中动画指示器
│       │   ├── entryability/
│       │   │   └── EntryAbility.ets           # App 入口 Ability
│       │   ├── models/
│       │   │   └── ChatMessage.ets            # 数据模型（ChatMessage、枚举）
│       │   └── pages/
│       │       ├── Index.ets                  # 登录页（入口页面）
│       │       ├── home1.ets                  # 主页（4 Tab 容器）
│       │       ├── AIAssistantPage.ets        # AI 对话页 v1（影视推荐）
│       │       ├── AIAssistantPage2.ets       # AI 对话页 v2（墩墩鸡知识库）
│       │       ├── fanzhuan.ets               # 墩墩鸡抽抽乐翻牌游戏
│       │       ├── day02_work1.ets            # 练习：背景/阴影布局
│       │       ├── day02_work2.ets            # 练习：占卜翻牌
│       │       └── day03_work1.ets            # 练习：旋转动画
│       ├── module.json5                       # 模块清单（Ability、权限、页面）
│       └── resources/                         # 资源文件（图片、字符串、颜色）
├── hvigor/                                     # Hvigor 构建配置
├── build-profile.json5                         # 应用级构建配置
├── hvigorfile.ts                               # Hvigor 入口文件
├── oh-package.json5                            # ohpm 包清单
└── code-linter.json5                           # 代码检查规则
```

---

## 🚀 快速开始

### 环境要求

- **DevEco Studio**（[华为开发者官网下载](https://developer.huawei.com/consumer/cn/deveco-studio/)）
- **HarmonyOS SDK** API 6.0.2(22) 及以上
- 支持设备类型：手机 (phone)、平板 (tablet)

### 构建与运行

1. 使用 DevEco Studio 打开本项目：
   
   ```
   File → Open → 选择 E:\Cyue\HarmonyOS\Code\Project
   ```

2. 等待 Hvigor 依赖同步完成。

3. 选择目标设备（HarmonyOS 模拟器或真机）。

4. 点击 **Run** 运行，或使用命令行构建：
   
   ```bash
   hvigorw assembleHap
   ```

5. 默认入口页面为 **登录页** (`pages/Index`)。

### 应用权限

| 权限                                 | 用途                |
| ---------------------------------- | ----------------- |
| `ohos.permission.INTERNET`         | DeepSeek API 网络请求 |
| `ohos.permission.GET_NETWORK_INFO` | 网络状态检测            |

---

## 🏗 架构设计

- **声明式 UI**：采用 ArkUI `@Component` / `@Entry` 装饰器模式，所有页面通过 `build()` 方法构建 UI
- **状态管理**：使用 `@State` 管理组件局部响应式状态，`@Prop` 实现父子组件数据传递
- **自定义构建器**：`@Builder` 函数封装可复用 UI 片段（Tab 样式、快捷提问区等）
- **单例服务**：`AiService` 以单例实例导出，统一管理 API 调用
- **路由导航**：基于 `@ohos.router` 的 `pushUrl` 实现页面跳转，支持参数传递
- **SSE 流式解析**：`SseParser` 类逐块处理服务端事件流

---

## 📦 页面注册

在 `entry/src/main/resources/base/profile/main_pages.json` 中注册的页面：

- `pages/Index` — 登录页
- `pages/home1` — 主页

其他页面（如 `AIAssistantPage2`、`fanzhuan` 等）以内嵌子组件形式集成在 `home1.ets` 的 Tab 中。

---

## ⚠️ 注意事项

- **API 密钥配置**：`AiService.ets` 中的 `API_KEY` 已替换为占位符 `YOUR_DEEPSEEK_API_KEY`，使用前请在 [DeepSeek 开放平台](https://platform.deepseek.com) 获取自己的 API Key 并填入。
- **项目演进**：代码库展示了从基础 ArkUI 练习（`day02_work1`、`day02_work2`、`day03_work1`）逐步升级到完整应用的过程。`AIAssistantPage.ets`（影视推荐 v1）→ `AIAssistantPage2.ets`（墩墩鸡知识库 v2）。
- **暗色模式**：`resources/dark/element/color.json` 中提供部分暗色模式颜色覆盖。

---

## 📄 版本信息

- **版本号**：1.0.0 (versionCode: 1000000)
- **Bundle Name**：`com.huawei.day01_work01`
- **目标 SDK**：HarmonyOS API 6.0.2(22)

---

> 本项目为 HarmonyOS 学习实践项目，仅供学习和参考。
