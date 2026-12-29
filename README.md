# 🐟 DS Pet · 蓝色大肥鱼桌面宠物

<p align="center">
  <img src="assets/app-icon.png" width="140" alt="DS Pet 图标"/>
</p>

<p align="center">
  <b>一款运行在 Android 手机上的桌面宠物。</b><br/>
  以可爱的<b>蓝色大肥鱼</b>为形象，悬浮在你的桌面上，陪你逛街、发呆、摸鱼。
</p>

<p align="center">
  <a href="https://pet.lorelai.cn"><b>🌐 官网 / 展示页</b></a> ·
  <a href="https://github.com/1537678520/ds_pet"><b>🐙 GitHub 仓库</b></a> ·
  <a href="https://github.com/1537678520/ds_pet/releases/tag/v2.1"><b>⬇️ 下载 APK</b></a> ·
  <a href="https://pet.lorelai.cn/privacy.html">隐私政策</a>
</p>

---

## ✨ 这是什么

**DS Pet** 是一个轻巧的 Android 桌面悬浮宠物。

它是一位**蓝色大肥鱼**少女：蓝头发、白色女仆头饰、鲸鱼围裙，安静地显示在你的手机屏幕上。
获得「显示在其他应用上层」权限后，它就能悬浮在任何应用上方，陪你一起操作手机。

> 你不需要打开 DS Pet 才能看见它 —— 设置好之后，它会自己待在桌面上。

---

## 🖼️ 图片展示

### 悬浮效果

<p align="center">
  <img src="assets/pet-03.png" width="180" alt="蓝色大肥鱼桌面宠物"/>
  <img src="assets/pet-04.png" width="180" alt="蓝色大肥鱼动作帧"/>
  <img src="assets/pet-05.png" width="180" alt="蓝色大肥鱼动作帧"/>
  <img src="assets/pet-07.png" width="180" alt="蓝色大肥鱼动作帧"/>
</p>

### 不同状态

| 安静休息 | 开心互动 | 进入梦乡 | 闪亮时刻 |
| :---: | :---: | :---: | :---: |
| <img src="assets/pet-00.png" width="110" /> | <img src="assets/pet-06.png" width="110" /> | <img src="assets/pet-sleepy.png" width="110" /> | <img src="assets/pet-sparkle.png" width="110" /> |
| RESTING | HAPPY | SLEEPY | SPARKLE |

### 更多表情

<p align="center">
  <img src="assets/pet-01.png" width="100" />
  <img src="assets/pet-02.png" width="100" />
  <img src="assets/pet-08.png" width="100" />
  <img src="assets/pet-09.png" width="100" />
  <img src="assets/pet-sleepy.png" width="100" />
  <img src="assets/pet-sparkle.png" width="100" />
</p>

---

## 🎮 它有哪些玩法

- **🪟 全屏悬浮陪伴**  
  获得悬浮窗权限后，宠物会显示在其他应用上方，成为手机桌面上的小伙伴。

- **🖐️ 自由拖动与互动**  
  可以把宠物拖到屏幕任意位置；点击宠物，它会四处走动、切换动作。

- **🎞️ 轻量动画表现**  
  内置多组逐帧动画，原版默认约 **12 FPS**，动画节奏由宠物表现控制。

- **✋ 长按停止**  
  长按正在运行的宠物即可停止，让桌面保持清爽。

- **🎨 主题与语言**  
  支持浅色、深色、跟随系统主题；界面语言支持中文、英文和跟随系统。

- **⚙️ 运行状态管理**  
  可以管理悬浮权限、启动与停止宠物，以及启动后的状态提示。

- **🔇 本地运行**  
  不联网、不收集个人信息；动画、音效、位置与设置都在手机本地完成。

---

## 📱 下载安装

### 当前版本：v2.1

| 项目 | 内容 |
| --- | --- |
| 文件名 | `DS_pet_2.1.apk` |
| 大小 | 26.7 MB |
| 系统 | Android |
| 包名 | `com.dsfish.pet` |
| SHA-256 | `86af911c0b84d43a9270de204886a803b13ad4b1036becb9c0ee76983e96f75b` |

**下载地址：**

- 官网页面：<https://pet.lorelai.cn>
- GitHub Release：<https://github.com/1537678520/ds_pet/releases/tag/v2.1>

> 本仓库目前只保留 **v2.1** 一个正式版。

### 安装步骤

1. 打开 [官网](https://pet.lorelai.cn) 或 [GitHub Release](https://github.com/1537678520/ds_pet/releases/tag/v2.1)，下载 `DS_pet_2.1.apk`。
2. 在手机中点击 APK 文件并允许安装来自此来源的应用。
3. 首次启动会先阅读并同意隐私政策。
4. 按提示开启「悬浮窗权限」，宠物就会出现在桌面上。
5. 点击宠物互动、拖动换位置，长按可停止。

---

## 📸 官网展示页

官网是 [`index.html`](index.html) 的静态展示页，部署在：

**<https://pet.lorelai.cn>**

页面特点：

- 展示蓝色大肥鱼的动画与静态形象
- 说明主要功能和控制面板
- 提供 v2.1 APK 下载按钮
- 通过 GitHub Pages 页面同样可以访问
- 隐私政策页面：[打开隐私政策](https://pet.lorelai.cn/privacy.html)

---

## 🧩 项目结构

```text
ds_pet/
├── index.html                # 官网首页
├── privacy.html              # 隐私政策页面
├── assets/                   # 宠物图片、图标、动画素材
│   ├── anim/                 # 逐帧动画 GIF
│   ├── still/                # 静态帧
│   └── pet-*.png             # 宠物动作/表情
├── privacy/                  # 隐私政策独立目录
├── web/                      # 网页构建/备份资源
├── src/decoded/              # Apktool 反编译快照（Smali/资源）
└── README.md                 # 本说明
```

> `src/decoded/` 是 Apktool 对 APK 的反编译快照，包含 Smali 与资源，**不是完整的 Android Studio / Gradle 工程**。  
> 签名密钥、密码、私密备份不会公开。

---

## 🛡️ 权限与隐私

- DS Pet 在本地运行，不联网、不收集、不上传你的个人信息。
- 悬浮窗权限仅用于把宠物显示在其他应用上方。
- 前台服务用于保持宠物运行，通知用于显示运行状态。
- 首次启动需要阅读并同意隐私政策。
- 具体说明见：[隐私政策](https://pet.lorelai.cn/privacy.html)

---

## 🐛 反馈与联系

- 开发者：**lorelai**
- 官网：<https://pet.lorelai.cn>
- GitHub：<https://github.com/1537678520/ds_pet>

如有问题，欢迎在 GitHub 仓库提交 Issue。

---

<p align="center">
  <sub>© 2025 lorelai · DS Pet · 蓝色大肥鱼桌面宠物</sub>
</p>
