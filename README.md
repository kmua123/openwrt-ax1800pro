# OpenWrt 云编译 - 京东云亚瑟 AX1800 Pro (RE-SS-01)

[![编译状态](https://github.com/kmua123/openwrt-ax1800pro/actions/workflows/build.yml/badge.svg)](https://github.com/kmua123/openwrt-ax1800pro/actions/workflows/build.yml)

## 设备信息

| 项目 | 内容 |
|------|------|
| 设备 | 京东云亚瑟 AX1800 Pro |
| 型号 | RE-SS-01 |
| 芯片 | 高通 IPQ6000 (4核 Cortex-A53) |
| 内存 | 512MB RAM |
| 存储 | 64/128GB eMMC |
| 接口 | USB 3.0 × 1 |
| 源码 | [Lean's LEDE](https://github.com/coolsnowwolf/lede) |

## 固件默认信息

| 项目 | 内容 |
|------|------|
| 后台地址 | http://10.0.0.1 |
| 用户名 | root |
| 密码 | （空，首次登录设置） |

## 内置插件

### 代理 & 网络
- **OpenClash** - Clash 代理客户端
- **ZeroTier** - 内网穿透组网
- **SmartDNS** - DNS 加速
- **AdGuardHome** - 广告过滤
- **动态 DNS** - DDNS

### 存储 & 文件
- **AList** - 网盘聚合（支持阿里云盘、百度网盘、OneDrive等）
- **Samba4** - Windows 网络共享
- **文件管理器** - 网页文件管理

### 下载
- **迅雷快鸟** - 迅雷远程下载

### 容器 & 扩展
- **Docker + DockerMan** - 容器管理
- **分区扩容** - eMMC 分区管理
- **网页终端 (ttyd)** - 浏览器 SSH

### 系统监控
- **实时带宽监控**
- **网络流量统计**
- **UPnP**
- **网络唤醒**

## 如何触发编译

1. **推送代码**：修改 `.config` 或 `feeds.conf.default` 后 push 到 main 分支自动触发
2. **手动触发**：进入 Actions → 编译 OpenWrt 固件 → Run workflow

## 如何修改配置

在本机执行 `make menuconfig` 后将生成的 `.config` 替换仓库中的文件，然后 push。

## 刷机流程

1. 解锁 SSH（参考 [猫点饭教程](https://mao.fan/article/72)）
2. 写入 U-Boot
3. 通过 U-Boot Web 界面上传固件
4. 等待重启，访问 http://10.0.0.1

## 免责声明

本固件仅供学习交流，请遵守当地法律法规，禁止用于商业用途。
