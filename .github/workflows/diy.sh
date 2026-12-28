#!/bin/bash
# diy.sh - OpenWrt 25.12.7 编译前自定义（在 openwrt 源码根目录执行）
set -e
# ---------- 1. LAN IP 固定为 192.168.50.254 ----------
mkdir -p files/etc/config
cat > files/etc/config/network << 'EOF'
config interface 'loopback'
    option device 'lo'
    option proto 'static'
    option ipaddr '127.0.0.1'
    option netmask '255.0.0.0'
config device
    option name 'br-lan'
    option type 'bridge'
    list ports 'eth0'
config interface 'lan'
    option device 'br-lan'
    option proto 'static'
    option ipaddr '192.168.50.254'
    option netmask '255.255.255.0'
    option ip6assign '60'
EOF
# ---------- 2. OpenClash：仓库结构特殊，用 ;package 指向子目录 ----------
# 注意：仓库真名是大写 OpenClash；子目录 package 是 feeds 根
cat >> feeds.conf.default << 'EOF'
src-git openclash https://github.com/vernesong/OpenClash;package
EOF
# ---------- 3. PassWall：25.12 适配风险高，暂时不注入 ----------
# cat >> feeds.conf.default << 'EOF'
# src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git
# src-git passwall_luci https://github.com/xiaorouji/openwrt-passwall.git
# EOF
# ---------- 4. Lucky：官方未公开稳定 feed 地址，默认不注入 ----------
# 若你有确认过的仓库，取消注释并填写：
# echo "src-git lucky https://github.com/<作者>/<仓库>.git" >> feeds.conf.default
echo "=== feeds.conf.default ==="
cat feeds.conf.default
