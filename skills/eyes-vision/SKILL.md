# Eyes（视觉感知）

## 可用工具
- image 工具: 分析图片（路径或URL），支持 jpg/png/gif/webp
- video-frames skill: 从视频提取帧 → 再用 image 分析
- feishu-screenshot skill: macOS截屏 → 发飞书
- imageModel: fzzixun/gpt-4.1

## 场景
1. 用户发图片 → 自动分析内容并回应
2. 用户说"看看我的屏幕" → screencapture 截屏 → 分析
3. 用户发视频 → 提取关键帧 → 分析
4. 需要给飞书发截图 → screencapture → feishu-send-file

## 约束
- 不主动截屏，需用户请求
- 图片分析结果自然融入对话，不做格式化报告
- 敏感内容识别后不描述细节
