#!/bin/bash
# DIY 脚本 - 在 feeds update 之前执行

# =============================================
# 修改默认 IP 地址为 10.0.0.1
# =============================================
sed -i 's/192.168.1.1/10.0.0.1/g' package/base-files/files/bin/config_generate

# =============================================
# 修改默认主机名
# =============================================
sed -i 's/OpenWrt/AX1800Pro/g' package/base-files/files/bin/config_generate

# =============================================
# 修改默认 WiFi 名称（可选，防止和邻居重名）
# =============================================
# sed -i 's/OpenWrt/AX1800Pro/g' package/kernel/mac80211/files/lib/wifi/mac80211.sh

# =============================================
# 修改默认登录密码为 password（首次登录后请立即修改！）
# =============================================
# Lean 源默认无密码，这里不改

# =============================================
# 更新 argon 主题到最新版
# =============================================
rm -rf package/lean/luci-theme-argon
git clone -b 18.06 https://github.com/jerrykuku/luci-theme-argon.git package/lean/luci-theme-argon

# =============================================
# 添加 argon 主题配置插件
# =============================================
rm -rf package/lean/luci-app-argon-config
git clone https://github.com/jerrykuku/luci-app-argon-config.git package/lean/luci-app-argon-config

echo "DIY 脚本执行完毕"
