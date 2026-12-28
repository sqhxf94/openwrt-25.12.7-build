#!/bin/bash
# diy.sh - OpenWrt 25.12.7 编译前自定义（在 openwrt 源码根目录执行）
# ---------- 1. LAN IP 固定为 192.168.50.254 ----------
mkdir -p files/etc/config
cat > files/etc/config/network << 'EOF'
config interface 'loopback'
    option device 'lo'
    option proto 'static'
    option ipaddr '127.0.0.1'
    option netmask '255.0.0.0'
config globals 'globals'
    option ula_prefix 'auto'
config interface 'lan'
    option device 'br-lan'
    option proto 'static'
    option ipaddr '192.168.50.254'
    option netmask '255.255.255.0'
    option ip6assign '60'
EOF
sed -i 's/192\.168\.1\.1/192.168.50.254/g' package/base-files/files/bin/config_generate
# ---------- 2. PassWall：核心库 + LuCI 界面 ----------
# 官方 README 的做法就是在 feeds.conf.default 顶部插入这两条
sed -i '1i src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git' feeds.conf.default
sed -i '2i src-git passwall_luci https://github.com/xiaorouji/openwrt-passwall.git' feeds.conf.default
# ---------- 3. OpenClash（作者 vernesong，不在官方源内）----------
# 注意：该 feed 地址我未能核实，若 feeds update 报 404，请删除本行并改用刷机后 apk 安装
sed -i '3i src-git openclash https://github.com/vernesong/openclash.git' feeds.conf.default
# ---------- 4. Lucky：官方未公开稳定 feed 地址，默认不注入 ----------
# 若你有确认过的仓库，取消注释并填写：
# sed -i '4i src-git lucky https://github.com/<作者>/<仓库>.git' feeds.conf.default
echo "=== feeds.conf.default ==="
cat feeds.conf.default
