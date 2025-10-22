下面是一个尽量完整、可直接交给 Claude 去实现的 README / 任务清单（中文）。目的：通过把网站主页在 Chrome Web Store 插件信息里写上并上架，从 chrome.google.com 及被抓取/转载的第三方站点获得指向自己站点的外链。文档包含目标、前提、详细执行步骤、技术规格、上架材料清单、合规与测试、自动化可选项、交付物与验收标准以及注意事项。

一、项目目标（简述）

开发并在 Google Chrome Web Store 上架一个功能合规的 Chrome 扩展（Manifest V3）。
在扩展的 listing 中填写并展示目标网站的“主页 / Homepage / Website”链接，生成来自 chrome.google.com（及可能转载页面）的外链。
提供上架所需的所有素材、文案、打包脚本、自动化发布流程（可选）以及上架后的监测与维护建议。
二、成功判断标准（验收标准）

Chrome 开发者账号已注册并完成 5 美元付费（由项目负责人执行或由我方给出步骤）。
扩展在 Chrome Web Store 上架并状态为“Public”或“Unlisted”（按需求）。
扩展的 listing 明确显示目标网站链接（Homepage / Website 字段可点击）。
交付物包含：源码（可运行的最小可用扩展）、manifest.json、icons、截图、隐私政策页面 URL、上架文案、上架步骤文档、可选的自动化部署脚本。
上架后 7 天内确认 chrome.google.com 页面可访问且包含目标链接；记录至少一次第三方站点抓取（可选）。
三、前提条件（由客户或负责人准备）

要放到 listing 的目标网站域名（例如 https://example.com/）。
Google 帐号（用于注册开发者帐号）与支付能力（$5）。
如果需要自动化发布：一个 Google Cloud Project，以及 OAuth2 客户端信息（client_id / client_secret）或服务账号信息（由负责人提供或协助创建）。
域名可用于放置隐私政策页（https://example.com/privacy 或等同 URL）。
四、总体任务清单（高阶）

注册与准备
指导或确认 Google 开发者帐号注册并付费 5 USD。
确认使用哪个 Google 帐号上架（保留联系方式 & 支付凭证）。
开发最小可用扩展（满足商店政策）
选择 Manifest V3。
实现最小功能（例如：浏览器工具栏按钮，弹出页显示简介和指向网站的按钮，或在新标签打开官网）。
包含必要图标、manifest、popup 页面、背景 service worker（可选）或 content script（如不需要可省）。
准备上架素材与文案
标题、短描述、详细描述（英文 + 如需可提供中文翻译）。
主页 URL（写入 listing 与 manifest 中的 homepage_url 字段）。
支持/联系邮箱、隐私政策 URL、截图、展示图、128x128 图标等。
合规检查
隐私合规（是否收集数据？若收集，则编写隐私政策并在 listing 提供链接）。
不含恶意代码、不误导、不含爬虫/自动化采集功能。
打包与上架
打包 ZIP（根目录包含 manifest.json 与资源）。
在 Chrome Web Store Developer Dashboard 创建新的 item，上传包与素材，填写信息并提交审核。
审核通过后确认
验证 listing 页面是否显示 homepage 链接。
记录发布版本、发布时间、listing URL。
（可选）自动化发布
配置 Chrome Web Store API 或使用现成 CLI（说明如何取得 OAuth token 并进行自动上传/发布）。
监测与维护
设置 7/30/90 天监控项：链接是否存在、第三方站点抓取、流量变化（在 Google Analytics / server log 中查看）、SEO 指标（Moz/Ahrefs/SEMrush）。
风险说明与应对
列出上架被拒、账号封禁、nofollow 情况等，并给出缓解方案。
五、详细任务与子任务（可直接分配给工程师） A. 环境与项目初始化

new repo: /chrome-extension-backlink
建议文件结构：
/src
manifest.json
popup.html
popup.js
background.js (MV3 service_worker)
icons/ (16.png, 48.png, 128.png)
/build (打包产物)
privacy-policy.html (或外部 URL)
README.md (本说明)
package.json（如使用构建工具）
scripts/
build.sh
pack.sh（生成 zip）
publish.sh（可选，调用 Web Store API） B. 开发最小可用扩展（明确技术规格）
使用 Manifest V3（必须）。
manifest.json 必要字段示例（简化）： { "manifest_version": 3, "name": "Example Backlink Helper", "version": "1.0.0", "description": "Simple extension that links to example.com", "icons": { "16": "icons/16.png", "48": "icons/48.png", "128": "icons/128.png" }, "action": { "default_popup": "popup.html", "default_icon": { "48": "icons/48.png" } }, "homepage_url": "https://example.com/", "permissions": [] }
popup.html: 显示扩展名、一个“访问官网”按钮（打开目标网站，在新标签打开）。
不请求多余权限；若无需访问网页内容则不要使用 content_scripts 或 host permissions。
禁止在扩展内嵌入或自动执行爬虫/SEO 操作。 C. 图像 & 素材规格（必备）
扩展图标：16x16, 48x48, 128x128 PNG（透明背景）。
Chrome Web Store listing 要求的一般素材（请准备）：
128x128 图标（用于商店）。
至少 1 张截图（建议 640x400 或更高，按现行控制台提示上传；可做 1280x800 以防需要）。
展示图片 / 横幅（若需要，按控制台提示）。
文案：标题（短）、一句话的短描述、详细描述（包含官网链接、功能、隐私说明）。 D. 隐私政策与支持联系方式
如果扩展不收集任何用户数据，隐私政策需声明“不收集用户个人数据”。仍需提供隐私政策页面 URL。
支持邮箱或支持页面 URL（格式 example: support@example.com / https://example.com/support）。 E. 打包、上传与发布步骤（手动）
本地打包：压缩 src 下文件（manifest.json 在根，包含 icons、html、js）。
登录 Chrome Web Store Developer Dashboard（https://chrome.google.com/webstore/developer/dashboard）。
创建项目 -> 上传 zip -> 填写 listing 信息（包括 homepage_url/website 字段）-> 上传素材 -> 提交审核。
选择发布类型（public / unlisted / private）。 F. 自动化发布（可选）
说明（任务给 Claude）：
使用 npm 包 chrome-webstore-upload (或 chrome-webstore-upload-cli) / 或直接使用 Chrome Web Store Publish API。
需创建 Google Cloud OAuth2 客户端以生成 refresh_token（手动一次），并把 client_id & client_secret & refresh_token 保存在 CI secret。
scripts/publish.sh：打包 zip -> 调用上传 API -> 发布。
提供示例环境变量名：CWS_CLIENT_ID, CWS_CLIENT_SECRET, CWS_REFRESH_TOKEN, EXTENSION_ID。 G. 测试用例（交付验收必须通过）
安装本地未打包扩展（开发者模式）并验证：
点击工具栏图标能打开 popup。
popup 的“访问官网”按钮能在新 tab 打开 target homepage。
manifest 中的 homepage_url 存在且指向正确 URL。
打包后上传到商店并检查预览（截图、图标、描述是否显示）。
审核通过后访问 chrome.google.com/webstore/detail/<extension-id> 验证 homepage 链接显示。 H. 发布后监测与验证
记录上架后的 listing URL、发布时间与版本号。
使用 Moz/Ahrefs/SEMrush（或免费的 backlink 检测工具）监测是否被识别为外链（并记录 rel 属性）。
在 Google Analytics / server logs 中观察来自 chrome.google.com 的流量情况（若有）。
每周/每月检查是否有第三方站点转载或抓取该 listing（可用 site:chrome.google.com “extension name” 或搜索 extension ID）。 I. 风险与限制（要在 README 明确提示）
链接可能带 rel="nofollow" 或 rel="ugc"，对 Google 搜索权重传递有限。
被大量用作链接农场或纯“留链接”用途可能违反平台政策并导致下架或账号封禁。
如果扩展功能太单薄、误导性强或收集数据未告知，可能被拒绝或移除。
只能视为一种补充策略，不应作为大规模操纵外链的长期策略。 J. 后续优化（可选任务）
支持多语言 listing（提高被抓取/转载概率）。
增加真实有用功能以降低被下架风险（例如将官网内容以简洁卡片方式展示、加入站内消息、收藏功能等）。
自动化监控脚本：每周抓取 listing 页面并保存快照、检测 homepage 链接是否存在与 rel 属性。
六、交付物清单（交付给客户 / 由 Claude 完成）

源代码（git 仓库链接或压缩包）包含 manifest、popup、icons、build 脚本等。
上架素材包（图标、截图、展示图、文案 txt）。
privacy-policy 页面文件或 URL（放在目标网站）。
上架操作手册（包含账号登录、上传、填写字段的逐步截图或步骤）。
（可选）自动化发布脚本 + 使用说明（CI secrets 列表、如何生成 refresh_token）。
上架后验证报告（包含 listing URL、截图、是否显示 homepage link、检查日期时间、是否被第三方转载的初步记录）。
风险与合规说明文档（短版）。
七、时间评估（示例）

最小可用扩展开发（含基本图标与 popup）：0.5 — 1 个工作日。
准备素材与隐私政策文案：0.5 — 1 个工作日。
打包、上传、初次提交：0.5 天（提交审核）。
审核时间：通常数小时到数天（不在开发方控制）。
自动化脚本与 CI 集成（可选）：1 — 2 天（含 OAuth 配置与安全说明）。
八、给 Claude 的具体任务指令（可以直接复制给 Claude）

在仓库根目录创建完整扩展源码，使用 Manifest V3，最小实现 popup 打开官网的功能；manifest 包含 homepage_url 指向目标站点（由项目负责人提供 URL）。
生成并放入 icons/（16/48/128 PNG），写好 popup.html 和 popup.js，使其在点击按钮时在新标签页打开目标网站。
编写 privacy-policy.html（如果不能放到目标站点，请在仓库提供 markdown 文档，最后由负责人部署到网站）。
准备上架素材：title、short description、detailed description（英文），并给出中文翻译版本；准备至少一张 1280x800（或 640x400）截图和 128x128 图标文件。
编写打包脚本 scripts/pack.sh（生成 zip），并测试本地开发者模式安装 OK。
提供 step-by-step 上架文档：如何登录 developer console、如何填写 Homepage/Website 字段、如何上传（含截图）。
（可选）实现自动化发布脚本 scripts/publish.sh 并在 README 中写明如何配置 Google OAuth credentials，以便 CI 自动上传与发布。
通过 basic checklist（见验收标准）自测并把自测结果写进 release-notes.txt。
将所有交付物打包并提交到指定 git 仓库（或 zip 文件）。
九、注意事项与合规建议（务必遵守）

不要在扩展内嵌自动跳转/重定向或隐藏链接行为来欺骗用户或搜索引擎。
如果扩展收集任何用户数据（包括 Analytics、错误日志等），必须在隐私政策中披露并在 listing 中标注。
若使用第三方库/图标，请确保授权许可（建议使用自绘或开源许可明确的素材）。
不要进行任何会导致用户被误导点击的行为（如伪造浏览器权限提示等）。
如果目标是“提高外链指标”，请警告业务方这类方法效果有限且可能为短期策略。
十、常见问题与回答（交付时可包含）

Q: homepage_url 还需写在 manifest 吗？ A: 建议同时在 manifest 的 homepage_url 字段写上目标站点（即使控制台也有独立字段），以提高一致性；商店的 listing homepage 链接主要由控制台填写决定。
Q: 链接会是 follow 还是 nofollow？ A: 这由 chrome.google.com 决定，常见是带 rel 属性（可能为 nofollow/ugc），无法强制为 follow。
Q: 上架被拒怎么办？ A: 检查被拒理由，补充隐私/功能/描述、去掉可疑代码，重新提交。若被封禁账号须联系客服申诉。
十一、示例 manifest.json（可直接用作模板） { "manifest_version": 3, "name": "Site Shortcut to example.com", "version": "1.0.0", "description": "A minimal extension that links to example.com", "icons": { "16": "icons/16.png", "48": "icons/48.png", "128": "icons/128.png" }, "action": { "default_popup": "popup.html", "default_icon": { "48": "icons/48.png" } }, "homepage_url": "https://example.com/" }

popup.html 简要逻辑：显示扩展名与一个“访问官网”按钮，点击时调用 chrome.tabs.create({url: "https://example.com/"});

十二、最终交付与沟通

请 Claude 在完成每一步（源码、素材、打包、上架文档）后在仓库里提交，并在 PR 描述中标注“已自测：popup 功能正常 / 已打包 / 上架文案已完成”。
上架需要真实 Google 账号操作与支付，若需要我方代操作需提前沟通并明确责任。
