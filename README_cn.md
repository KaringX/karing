<h1 align="center">
  <img src="./README_assets/img/mascot.jpg" alt="Karing" width="256" />
  <br>
  Karing - 简单且强大的代理工具
  <br>
</h1>

<h3 align="center">
一个基于 <a href="https://github.com/flutter/flutter">flutter</a> 的 <a href="https://github.com/SagerNet/sing-box">singbox</a> 图形用户界面。
</h3>

[English](./README.md) | 简体中文 | [繁體中文](./README_tw.md) | [日本語](./README_ja.md) | [한국어](./README_ko.md) | [Español](./README_es.md) | [Français](./README_fr.md) | [Deutsch](./README_de.md) | [Italiano](./README_it.md) | [Tiếng Việt](./README_vi.md) | [Türkçe](./README_tr.md) | [Русский](./README_ru.md) | [فارسی](./README_fa.md) | [العربية](./README_ar.md) | [Português](./README_pt.md) | [Português (BR)](./README_pt_BR.md) | [Українська](./README_uk.md) | [Polski](./README_pl.md) | [اردو](./README_ur.md) | [Svenska](./README_sv.md) | [Norsk](./README_no.md) | [Nederlands](./README_nl.md) | [हिन्दी](./README_hi.md) | [Ελληνικά](./README_el.md) | [Dansk](./README_da.md) | [বাংলা](./README_bn.md) | [ไทย](./README_th.md) | [ਪੰਜਾਬੀ](./README_pa.md)

### 注意：Karing 未在任何视频平台开设过有关 Karing 的任何频道
- **官方网站: https://karing.app**
## 特点
- 兼容 Clash、V2ray/V2fly、Sing-box、Shadowsocks、Sub、Github 订阅。
  - 完全支持 `clash` 配置，部分支持 `clash.meta` 配置。

- 一套路由规则应用于多个订阅源，自动选择高效节点。
- 支持自定义路由规则组和节点组。
  - 为小白用户定制默认路由规则组 - 开箱即用。
  - 内置 geo-IP、geo-site、ACL 和[其他规则集](https://github.com/KaringX/karing-ruleset/)

- 备份和同步，一次配置多设备同步。
  - 支持 iCloud 同步 [IOS/MacOS]。
  - 支持局域网内同步。
  - 支持 WebDAV。
  - 支持导入/导出 ZIP 文件。

- 内置支持[魔改版 sing-box 核心](https://github.com/KaringX/sing-box)。
- 增加新手模式，配置更简单。
- 计划支持更多平台。

## 推广
<details>
<summary>查看所有推广

### 推荐机场

[狗狗加速 —— 技术流机场 Doggygo VPN](https://2.x31415926.top/redir.html?url=aHR0cHM6Ly93d3cuZGc2LnRvcC8jL3JlZ2lzdGVyP2NvZGU9bEZINGlpOUQ=&i=3eb&t=1723644053)

- 高性能海外机场，海外团队，无跑路风险
- 专属链接注册送 3 天，每天 1G 流量 [免费试用](https://2.x31415926.top/redir.html?url=aHR0cHM6Ly93d3cuZGc2LnRvcC8jL3JlZ2lzdGVyP2NvZGU9bEZINGlpOUQ=&i=3eb&t=1723644053)
- 优惠套餐每月仅需 15.8 元，160G 流量，年付 8 折
- 全球首家支持`Hysteria2` 协议，集群负载均衡设计，高速专线，极低延迟，无视晚高峰，4K 秒开
- 解锁流媒体及 ChatGPT

[👉更多机场优惠 每日更新](https://2.x31415926.top/)

</summary>

### 🤝VPN 提供商合作公告
- 👉[联系方式与合作形式](https://karing.app/blog/isp/cooperation#for-vpn-providers-from-other-regions)👈
</details>

## 系统要求
- Windows >= 10 (仅限 64 位)
- Android >= 8 (arm64-v8a, armeabi-v7a)
- Linux (仅限 64 位，当前 .deb 包要求 glibc >= 2.38)
- IOS >= 15
- MacOS >= 12 (Intel, Apple Silicon)
- TvOS >= 17

## 安装
- **IOS/TvOS AppStore**: (搜索关键词：karing vpn)
  - https://apps.apple.com/us/app/karing/id6472431552
- **IOS/TvOS TestFlight**:
  - https://testflight.apple.com/join/RLU59OsJ
- **Android**:
  - [https://karing.app/download](https://karing.app/download)
  - https://github.com/KaringX/karing/releases/latest
  - APKPure https://apkpure.com/p/com.nebula.karing
  - Amazon AppStore https://www.amazon.com/gp/product/B0DJSQDDM8
- **Windows/Macos/Linux**:
  - [https://karing.app/download](https://karing.app/download)
  - https://github.com/KaringX/karing/releases/latest
  - `brew install karing`
  - Linux 应用内更新失败时，关闭错误提示，点击**暂不更新**即可返回设置。
  - Linux Wayland 会话中，App 优先使用 XWayland，避免重新打开窗口时黑屏；XWayland 不可用时回退到 Wayland。可设置 `GDK_BACKEND=wayland` 覆盖此行为。

### 常见问题

> [FAQ|cn](https://karing.app/en/faq/)


## 截图

<div align="center">
  <img src="./README_assets/demo/home.png" alt="demo1" width="50%" />
  </br></br>
  <img src="./README_assets/demo/select_server.png" alt="demo2" width="50%" />
    </br></br>
  <img src="./README_assets/demo/connections.png" alt="demo3" width="50%" />
  </br></br>
  <img src="./README_assets/demo/setting.png" alt="demo4" width="50%" />
  </br></br>
  <img src="./README_assets/demo/routing_group.png" alt="demo5" width="50%" />
  </br></br>
  <img src="./README_assets/demo/add_profile_link.png" alt="demo6" width="50%" />
</div>

## 贡献
[欢迎报告问题！](https://github.com/KaringX/karing/issues)

## 捐赠
![donate](./README_assets/img/donate-usdt.jpg)

## 项目
### 致谢：Karing 基于或受到这些项目的启发：

- [flutter](https://flutter.dev/): 使构建美观的移动端及跨平台应用变得轻松快捷。
- [singbox](https://sing-box.sagernet.org/): 通用代理平台。
- [Meta-Docs](https://wiki.metacubex.one/config/): Clash.Meta 文档

### Karing 团队：
- [Karing](https://karing.app): https://karing.app
- [Clash Mi](https://clashmi.app/): https://clashmi.app/
- [sing-poet](https://github.com/KaringX/sing-poet)

## Star History

[![Star History Chart](https://star-history.dera.page/svg?repos=KaringX/karing&type=Date)](https://star-history.dera.page/#KaringX/karing&Date)
