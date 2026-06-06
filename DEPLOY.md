# 电子斗蛐蛐 - 部署上线文档

## 一、项目技术栈

| 层级 | 技术 | 说明 |
|------|------|------|
| 结构 | HTML5 | 单文件 `index.html`（≈89 KB）|
| 样式 | CSS3 | 内嵌，含像素扫描线、铁笼边框、霓虹发光等 |
| 渲染 | Canvas 2D API | 500×600 固定画布，`image-rendering: pixelated` 像素化 |
| 逻辑 | 原生 JavaScript（ES2017+）| 无框架、无构建工具，<script> 直接内嵌 |
| 音频 | Web Audio API | 程序化生成所有音效，零外部音频文件 |
| 字体 | Google Fonts `Press Start 2P` | 8-bit 像素风格 |
| 资源 | 0 张图片 / 0 个音频 | 100% 程序生成 |

**优势**：单文件可双击运行，零依赖，无需 npm install。

## 二、运行要求

- 现代浏览器（Chrome 90+ / Edge 90+ / Firefox 88+ / Safari 14+）
- 启用 JavaScript 与 Web Audio
- 像素字体需联网（首次）加载 Google Fonts（断网可降级到 Courier New）

## 三、本地预览

```powershell
# 方法 1：直接双击 index.html（部分功能因 file:// 协议受限）
# 方法 2：使用项目自带 HTTP 服务器
powershell -ExecutionPolicy Bypass -File .\server.ps1
# 浏览器打开 http://localhost:8000/

# 方法 3：任意静态服务器
npx -y http-server -p 8000 -c-1 .
python -m http.server 8000     # 需已装 Python
```

## 四、上线部署方案

### 方案 A：Vercel（推荐，零配置 + 免费 HTTPS + 全球 CDN）

1. 把项目目录初始化为 Git 仓库
   ```bash
   git init && git add . && git commit -m "init"
   ```
2. 注册 [vercel.com](https://vercel.com)，连接 GitHub 仓库
3. Vercel 自动识别为静态站点，1 分钟上线
4. 绑定自定义域名 → Settings → Domains

**自动部署**：每次 `git push` 自动发布。

### 方案 B：Netlify Drop（最快，30 秒上线）

1. 访问 [app.netlify.com/drop](https://app.netlify.com/drop)
2. 拖拽整个 `电子斗蛐蛐游戏开发2` 文件夹到页面
3. 立即获得 `https://xxx.netlify.app` 域名
4. 后续可在 Netlify 控制台连接 Git 自动部署

### 方案 C：GitHub Pages（免费 + 与代码同源）

1. 推送到 GitHub 仓库
2. Settings → Pages → Source: `main` 分支根目录
3. 等待 1-2 分钟，访问 `https://<user>.github.io/<repo>`

### 方案 D：腾讯云 / 阿里云 OSS + CDN（国内访问快）

1. 开 OSS 静态网站托管，开启默认首页 `index.html`
2. 绑定自定义域名 + CDN 加速
3. ICP 备案（必须）

### 方案 E：自建服务器（Nginx）

```nginx
server {
  listen 80;
  server_name your-domain.com;
  root /var/www/cricket;
  index index.html;
  add_header Cache-Control "public, max-age=3600";
  location / {
    try_files $uri $uri/ /index.html;
  }
}
```

## 五、性能与体积

- 单文件 89 KB（含全部 CSS + JS）
- 首屏 < 200ms（含字体）
- 内存 < 30 MB（4 角色 + 100 粒子）
- 移动端：未做响应式适配，建议封装为 PWA 或限制为桌面端

## 六、SEO 与元数据（可选增强）

在 `<head>` 中加入：
```html
<meta name="description" content="电子斗蛐蛐 - 像素风格的 AI 自动对战游戏">
<meta property="og:title" content="电子斗蛐蛐">
<meta property="og:image" content="封面图URL">
```

## 七、域名与 HTTPS

- 域名注册：阿里云 / Cloudflare / Namecheap
- HTTPS：Vercel / Netlify / Cloudflare 一键签发
- 国内访问：必须 ICP 备案（阿里云/腾讯云均可代办）

## 八、上线检查清单

- [ ] 浏览器控制台无报错
- [ ] 音效在 Safari/Chrome/Firefox 均能播放（含首次点击解锁）
- [ ] 移动端 Safari 触摸事件测试
- [ ] 自定义 404 页面（可选）
- [ ] 添加 favicon（已用 `data:,` 占位，建议替换为 32×32 png）
- [ ] Google Fonts 加载失败时降级方案（已设 `Courier New` 兜底）
- [ ] 域名备案（国内）

## 九、监控与分析（可选）

- Google Analytics / 百度统计：流量与用户行为
- Sentry：JS 异常捕获
- Cloudflare Analytics：CDN 层访问日志
