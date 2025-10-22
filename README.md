# Chrome 扩展本地测试指南

## 项目结构

```
src/
├── manifest.json          # 扩展配置文件 (Manifest V3)
├── popup.html            # 弹窗 UI
├── popup.js              # 弹窗交互逻辑
└── icons/
    ├── 16.png            # 工具栏小图标
    ├── 48.png            # 中等大小图标
    └── 128.png           # 大图标
```

## 功能说明

- **Hello World 弹窗**: 点击扩展图标会显示一个 Hello World 页面
- **访问官网按钮**: 点击按钮会在新标签页打开 `https://example.com/`
- **Manifest V3**: 使用最新的 Chrome 扩展规范

## 在 Chrome 中加载扩展

### 方法一：加载未打包的扩展（推荐用于开发）

1. 打开 Chrome 浏览器
2. 访问 `chrome://extensions`
3. 在右上角打开 **开发者模式** (Developer mode)
4. 点击 **加载已解压的扩展程序** (Load unpacked)
5. 选择项目中的 `src` 文件夹
6. 扩展将被加载到 Chrome 中

### 方法二：加载打包后的扩展

1. 运行打包脚本:
   ```bash
   bash scripts/pack.sh
   ```

2. 这会在 `build/` 目录生成一个 ZIP 文件

3. 在 `chrome://extensions` 中：
   - 启用开发者模式
   - 将 ZIP 文件拖放到页面中（或点击"选择文件"）

## 测试步骤

1. **验证图标显示**: 在工具栏中找到扩展图标（紫色圆形）
2. **点击打开弹窗**: 点击图标，应该显示 "Hello World!" 页面
3. **测试按钮功能**: 点击 "Visit Official Website" 按钮，应该在新标签页打开 example.com
4. **检查 manifest**: 确认 `homepage_url` 字段指向 https://example.com/

## 文件修改建议

### 更换目标网站

编辑 `src/manifest.json`，修改 `homepage_url`:
```json
"homepage_url": "https://your-website.com/"
```

编辑 `src/popup.js`，修改打开的 URL:
```javascript
chrome.tabs.create({url: 'https://your-website.com/'});
```

### 自定义扩展名称和说明

编辑 `src/manifest.json`:
```json
"name": "Your Extension Name",
"description": "Your extension description"
```

## 调试

- 在 Chrome DevTools 中调试: 访问 `chrome://extensions` 中找到扩展，点击 "Service Worker" 或 "Inspect views" popup
- 查看控制台: 右键 > 检查 (Inspect)

## 打包脚本使用

```bash
# 生成 ZIP 文件用于上架
bash scripts/pack.sh
```

输出的 ZIP 文件位于 `build/` 目录，可用于上传到 Chrome Web Store

## 下一步

- [Chrome Web Store 上架指南](https://developer.chrome.com/docs/webstore/publish/)
- 修改 manifest.json 中的 `homepage_url` 为真实网站
- 准备上架所需的素材（截图、图标等）
- 编写隐私政策（如有数据收集需求）

## 常见问题

**Q: 扩展不显示怎么办？**
A: 检查 `src/manifest.json` 是否有语法错误，使用 `chrome://extensions` 检查错误信息

**Q: 如何重新加载扩展？**
A: 在 `chrome://extensions` 找到扩展，点击刷新按钮即可

**Q: 如何卸载扩展？**
A: 在 `chrome://extensions` 找到扩展，点击移除按钮即可
