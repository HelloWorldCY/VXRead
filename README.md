# 微信读书 PC 客户端

![预览截图](images/preview.png)

基于 Tauri 2.x 的微信读书轻量级桌面客户端，将微信读书网页版嵌套到桌面应用中，提供更干净整洁的阅读体验。

## 功能特性

- 基于 Tauri 2.x 构建，安装包仅 5-15MB
- 使用 WebView2 渲染引擎，无需额外安装运行时
- 嵌套微信读书网页版 (`https://weread.qq.com/`)
- 干净整洁的界面，去除网页工具栏和边框
- 自动保存登录状态，无需每次启动重新登录
- 支持 Windows 10/11 平台

## 环境要求

- Windows 10 或更高版本
- Node.js 16+
- Rust 工具链（通过 rustup 安装）

## 安装说明

1. 克隆项目后，安装依赖
   ```bash
   npm install
   ```

2. 安装 Rust 工具链（如未安装）
   ```bash
   # 通过 rustup 安装
   rustup default stable
   ```

3. 开发模式启动
   ```bash
   npm run dev
   ```

4. 构建生产版本
   ```bash
   npm run build:tauri
   ```
   构建产物位于 `src-tauri/target/release/` 目录下

## 目录结构

```
WXRead/
├── public/              # 前端静态资源
│   └── index.html       # 主页面
├── src-tauri/           # Tauri Rust 后端
│   ├── src/             # Rust 源代码
│   │   └── main.rs      # 主入口
│   ├── icons/           # 应用图标
│   ├── Cargo.toml       # Rust 依赖配置
│   └── tauri.conf.json  # Tauri 配置文件
├── package.json         # Node.js 项目配置
├── build-tauri.bat      # Windows 构建脚本
└── README.md            # 说明文档
```

## 技术实现

- **Tauri 2.x**: 轻量级跨平台桌面框架
- **WebView2**: Windows 原生渲染引擎
- **Rust**: 后端核心，提升性能与安全性
- **JavaScript/HTML/CSS**: 前端界面

## 注意事项

- 首次启动需要登录微信读书
- 登录后，应用会自动保存登录状态
- 如遇登录状态丢失，可重新登录一次
- 确保系统已安装 WebView2 运行时（Windows 10/11 通常已预装）

## 未来计划

- 增加托盘图标支持
- 优化窗口大小和布局
- 添加快捷键支持
- 实现更多自定义功能
- AI 代理功能集成

作者邮箱：1215379215@qq.com
