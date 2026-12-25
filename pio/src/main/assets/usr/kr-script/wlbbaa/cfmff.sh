#!/bin/sh
#本脚本由　by Han | 情非得已c，编写
#应用于搞机助手上
if [[ $sz == 0 ]];then
ip6tables=/system/bin/ip6tables
iptables=/system/bin/iptables
#禁止获取本地联网
iptables -P FORWARD DROP
ip6tables -P INPUT DROP
ip6tables -P OUTPUT DROP
ip6tables -P FORWARD DROP
ip6tables -A INPUT -j DROP
ip6tables -A OUTPUT -j DROP
ip6tables -A FORWARD -j DROP
ip6tables -I INPUT -p all -j DROP
ip6tables -I OUTPUT -p all -j DROP
ip6tables -I FORWARD -p all -j DROP
uid=`cat /data/system/packages.list | grep com.tencent.tmgp.sgame | awk '{print $2}'`
#禁止CF获取本地联网
iptables -t filter -A OUTPUT -m owner --uid-owner=$uid -j DROP
#echo "禁止CF本地获取联网成功"
#登录联网加载端口+IP
iptables -I OUTPUT -m owner --uid-owner=$uid -p tcp --dport "8000:10000" -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p udp --dport "8000:10000" -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p tcp --dport "10013:65010" -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p udp --dport "10013:65010" -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p tcp --dport "10001" -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p udp --dport "10001" -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p tcp --dport "65010" -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p udp --dport "65010" -j ACCEPT
#echo "联网IP＋端口放行成功"
#登录联网
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.15.220 -j ACCEPT
#echo "登录前联网放行成功"
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.15.230 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.15.229 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.254.156 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.248.88 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 116.128.164.124 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 116.128.164.125 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.248.87 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.254.145 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 49.51.67.47 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 49.51.67.157 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.227.162.110 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 223.167.104.112 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 120.204.0.111 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 140.207.119.111 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 180.163.25.112 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 183.192.199.121 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 182.254.92.110 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 182.254.78.103 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.151.16 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.151.49 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 140.206.164.205 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 122.97.142.122 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 122.97.143.20 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 122.97.142.11 -j ACCEPT
#战斗服务器
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.0.107 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.0.109 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.0.11 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.0.110 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.38.122 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.38.158 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.38.176 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.38.204 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 101.89.38.90 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 116.128.163.110 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 116.128.163.119 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 116.128.163.123 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 116.128.163.125 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 116.128.163.195 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.238.117 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.238.119 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.238.120 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.238.24 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.242.174 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.242.180 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.242.184 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.242.185 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 117.184.242.251 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.100 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.101 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.102 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.103 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.109 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.20 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.22 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.23 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 121.51.60.24 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.234.43 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.234.44 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.234.45 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.234.46 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.234.76 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.239.218 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.239.90 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.239.96 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 203.205.239.99 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 223.167.252.107 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 223.167.252.109 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 223.167.252.11 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 223.167.252.110 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 52.128.23.153 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 69.172.201.208 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 79.124.78.101 -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -d 79.124.78.105 -j ACCEPT
iptables -I INPUT -s 101.89.15.162 -j DROP
iptables -I INPUT -s 101.89.15.220 -j DROP
iptables -I INPUT -s 101.89.15.229 -j DROP
iptables -I INPUT -s 101.89.15.230 -j DROP
iptables -I INPUT -s 101.89.18.88 -j DROP
iptables -I INPUT -s 101.89.38.204 -j DROP
iptables -I INPUT -s 101.89.38.232 -j DROP
iptables -I INPUT -s 101.89.38.247 -j DROP
iptables -I INPUT -s 101.89.38.90 -j DROP
iptables -I INPUT -s 101.89.39.41 -j DROP
iptables -I INPUT -s 101.89.42.237 -j DROP
iptables -I INPUT -s 101.89.49.118 -j DROP
iptables -I INPUT -s 101.91.17.235 -j DROP
iptables -I INPUT -s 101.91.19.179 -j DROP
iptables -I INPUT -s 101.91.19.82 -j DROP
iptables -I INPUT -s 101.91.37.144 -j DROP
iptables -I INPUT -s 101.91.37.227 -j DROP
iptables -I INPUT -s 101.91.37.250 -j DROP
iptables -I INPUT -s 101.91.42.107 -j DROP
iptables -I INPUT -s 101.91.42.111 -j DROP
iptables -I INPUT -s 101.91.42.249 -j DROP
iptables -I INPUT -s 101.91.43.140 -j DROP
iptables -I INPUT -s 101.91.43.147 -j DROP
iptables -I INPUT -s 101.91.43.152 -j DROP
iptables -I INPUT -s 101.91.69.252 -j DROP
iptables -I INPUT -s 109.244.211.103 -j DROP
iptables -I INPUT -s 111.57.101.2 -j DROP
iptables -I INPUT -s 111.6.231.106 -j DROP
iptables -I INPUT -s 112.60.0.226 -j DROP
iptables -I INPUT -s 113.96.18.100 -j DROP
iptables -I INPUT -s 113.96.18.121 -j DROP
iptables -I INPUT -s 113.96.18.98 -j DROP
iptables -I INPUT -s 113.96.19.53 -j DROP
iptables -I INPUT -s 113.96.19.62 -j DROP
iptables -I INPUT -s 117.184.242.172 -j DROP
iptables -I INPUT -s 117.184.242.174 -j DROP
iptables -I INPUT -s 117.184.242.229 -j DROP
iptables -I INPUT -s 119.147.64.118 -j DROP
iptables -I INPUT -s 119.147.64.27 -j DROP
iptables -I INPUT -s 120.196.204.189 -j DROP
iptables -I INPUT -s 120.196.204.225 -j DROP
iptables -I INPUT -s 120.201.109.212 -j DROP
iptables -I INPUT -s 120.220.188.194 -j DROP
iptables -I INPUT -s 120.221.64.11 -j DROP
iptables -I INPUT -s 120.221.65.243 -j DROP
iptables -I INPUT -s 120.241.17.115 -j DROP
iptables -I INPUT -s 14.116.128.114 -j DROP
iptables -I INPUT -s 14.18.160.48 -j DROP
iptables -I INPUT -s 14.18.200.115 -j DROP
iptables -I INPUT -s 14.18.200.122 -j DROP
iptables -I INPUT -s 14.18.200.18 -j DROP
iptables -I INPUT -s 14.18.200.55 -j DROP
iptables -I INPUT -s 14.18.200.61 -j DROP
iptables -I INPUT -s 140.249.239.140 -j DROP
iptables -I INPUT -s 150.138.190.190 -j DROP
iptables -I INPUT -s 150.138.37.109 -j DROP
iptables -I INPUT -s 157.255.245.22 -j DROP
iptables -I INPUT -s 175.27.0.100 -j DROP
iptables -I INPUT -s 180.102.211.22 -j DROP
iptables -I INPUT -s 180.102.211.93 -j DROP
iptables -I INPUT -s 180.109.171.86 -j DROP
iptables -I INPUT -s 183.192.177.57 -j DROP
iptables -I INPUT -s 183.194.189.199 -j DROP
iptables -I INPUT -s 183.194.237.216 -j DROP
iptables -I INPUT -s 183.194.238.150 -j DROP
iptables -I INPUT -s 183.2.143.40 -j DROP
iptables -I INPUT -s 36.152.58.40 -j DROP
iptables -I INPUT -s 36.155.202.52 -j DROP
iptables -I INPUT -s 42.187.184.18 -j DROP
iptables -I INPUT -s 58.217.244.13 -j DROP
iptables -I INPUT -s 58.217.244.19 -j DROP
iptables -I INPUT -s 58.217.244.20 -j DROP
iptables -I INPUT -s 58.217.245.40 -j DROP
iptables -I INPUT -s 58.220.74.141 -j DROP
iptables -I INPUT -s 58.60.10.253 -j DROP
iptables -I INPUT -s 58.60.14.12 -j DROP
iptables -I INPUT -s 59.36.121.24 -j DROP
iptables -I INPUT -s 59.63.80.118 -j DROP
iptables -I INPUT -s 61.151.200.109 -j DROP
iptables -A INPUT -p tcp --dport 44630 -j DROP
iptables -A OUTPUT -m string --string "1001.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "1010.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "102.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "176.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "2dland.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "3d.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "3gimg.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "3gscript.3g.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "4.url.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "6.url.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "7.url.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "9.url.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "a.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "a1yoy.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "a6.phobos.apple.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "accp.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "adcdownload.apple.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "adm.yuba.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "agame.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "aitoy.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "alloyteam-cdn.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "android.bugly.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "android.rqd.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "api.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "api.douyutv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "api.weixin.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "api2.weixin.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "apk.cooguo.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "apm.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "apmconfig.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "app.dlmix.ourdvs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "apple.qqrrieg.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "apponline.research.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "aqqa.x5m.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "aqqb.x5m.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "article.biliimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "auto-dd.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "awxa.x5m.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "awxc.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "awxd.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "baomathree.mqsng.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "beaconcdn.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "beta.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "blzy.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "bs.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "bufferfly.mqsng.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "butterfly.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "c3cdn.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cache.tv.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "camp.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "capi.voice.gcloud.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cctvcnch5c.v.wscdns.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cdn.b.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cdn.egame.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cdn.read.html5.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cdn.yangkeduo.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cdnlive.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cfm.broker.tplay.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cgugccdn.pg.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "chapangzhan.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "club.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cms.gtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cms.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cmshowar.gtimg.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cn.voice.gcloudcs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cnc.i.gtimg.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cod.wefun.vip" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "coding.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "config.3g.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cqsj3d.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cs.mainconn.gamesafe.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cs.mbgame.anticheatexpert.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cs.mbgame.gamesafe.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cs.wefun.vip" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cschannel.anticheatexpert.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cstv.live.wscdns.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cwx.qlogo.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "cz.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "d.url.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "d3g.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "data.bilibili.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dir.2.699867709.tc.gcloudgbs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dir.3.736681645.tc.gcloudgbs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dl.softmgr.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dldir1.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dldir1v6.qq.com.mid.dcloudstc.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlh.xyzsq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlied1.myapp.tcdn.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlied1.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlied4.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlied5.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlied5.myapp.tc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlied6.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dlied7.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dna.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dnf.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dns.wangzherongyaodingzhi.top" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dotcounter.douyutv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "douyu.com.wscdns.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "down-update.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "down.anticheatexpert.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "down.game.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "down.pandora.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "down.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "download.1.10218.tc.gcloudgbs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "download.1.736681645.tc.gcloudgbs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "downv6.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dp.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dsgroup10range.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dsgroup7range.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "dsgroup8range.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "eagle.mqbcsng.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "emoji.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "emwap.eastmoney.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "fcccdn.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "feedbackcenter.cdn.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ffo.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "file.api.weixin.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "file3.data.weipan.cn.wscdns.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "film.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "fo4.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "framework.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "g.x5m.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "game.zg.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gamer.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gamer.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gameresource.itop.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gamevideo.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gbres.dfcfw.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gchat.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gicp.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "godlied4.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gou.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gp.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gxh.material.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "gxh.vip.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "h5.ssp.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "h5rsc.vipstatic.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hd.baidupcs.8686c.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hippy.imtt.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hls.cdn.liangtv.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hls1.qietv.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hls1a.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hls3.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hlsa.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hn17sz-login.lol.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hp.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hs.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "hycdn.cn.codm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "i0.hdslb.com.cdn20.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "i1.hdslb.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "i2.hdslb.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "id2.idqqimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "iguestd.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "image.qqchess.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "image.smoba.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "image.ttwz.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img-4.pddpic.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img.crawler.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img.imtt.qq.com.cloud.tc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img.msdk.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img.nfa.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img.qcloud.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img.ssl.msdk.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img20.360buyimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "img4dl7.m0dycdn.cdn.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "imgcache.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "imtt.dd.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "infinitecdn.m.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ins-2ybret5v.ias.tencent-cloud.net" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ipv6.mainconn.anticheatexpert.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ipv6.mainconn.gamesafe.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "iqqd.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "isee.weishi.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "jf.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "jgyx.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "jiazhang.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "kbpull.kktv8.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "kefu.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "king.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "kitty.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "lang.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "livelink.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "log.pg.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "lolm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "lolriotmall.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "luanshiwangzhe.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "m.film.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "m2.map.gtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "m3u8.sctv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "manage.jiangyou.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "manhua.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "mapapi.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "mapm.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "master.solar.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "mat1.gtimg.com.cloud.tc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "mcdn.yangkeduo.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "mmhead.c2c.wechat.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "mmocgame.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "monitor.uu.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "mqq-plugin.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "msg.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ngcdn001.cnr.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "nj.cschannel.anticheatexpert.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "nowplugin.now.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "offline.gtimg.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "offlinepkg.weixin.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "omsproductionimg.yangkeduo.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ossweb-img.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ottcn.8686c.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "outexp-beta.cdn.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "p.fyeds2.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "p.mll.migu.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pcapi.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pcws.qing.mgtv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pgdt.ugdtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pingjs.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pm.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pnewsapp.tc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "post.mp.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pp.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pptvvod02.livevideolg.ourdvs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pslice.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "puap.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "pub.idqqimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "puffer.2.10218.tc.gcloudgbs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "puffer.5.736681645.tc.gcloudgbs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "q.qlogo.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "qidian.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "qpic.kg.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "qq-hongbao-2021.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "qq-web.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "qqgame.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "qqpublic.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "qqpublic.tc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "res.wx.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "resstatic.servicewechat.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "rmpad.imtt.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "rqd-v6.ias.tencent-cloud.net" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "rqd-v6.sparta.mig.tencent-cloud.net" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "rqd.ias.tencent-cloud.net" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "rqd.sparta.mig.tencent-cloud.net" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "rqd.uu.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "s.inews.gtimg.com.cloud.tc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "s.pc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "s.url.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "s3.hdslb.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "scgctvshow.sctv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "sentry.qiecdn.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "shark.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "shark.qietv.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "shopthree.mqsng.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "shp.qpic.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "sns-img-ws.xhscdn.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "soft.imtt.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "speedm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "sqdd.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "static.down.72zx.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "static.koukuko.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "static.qiecdn.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "static.res.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "staticlive.douyutv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "stream5.fjtv.net" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "stream6.fjtv.net" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "sz.api.weixin.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "t00img.yangkeduo.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "t20img.yangkeduo.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "testpddimg.yangkeduo.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "thirdwx.qlogo.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "tiem-cdn.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "tj.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "tower.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ts.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "txc.gtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "uc.qiecdn.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "uc.qietv.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ucp.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "union.gdtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "upage.imtt.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "update1.dlied.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "upstatic.qiecdn.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "v.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "vdot.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "vfiles.gtimg.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "vm.gtimg.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "vodpic1.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "vodpic2.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "volunteer.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "voluunteer.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "vpic.cms.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wa.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wangsu.live.pptv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wangsu2.live.pptv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wangsu3.live.pptv.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "webcdn.m.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "webconf.douyucdn.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "weblog.cdn-go.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wecar.myapp.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wegame.gtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "weishicdn.gtimg.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wj.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wolfstatic.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ws01.pull.yximgs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "ws4.streamhls.huya.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wssource.hls.inke.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "www.3366.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "www.douyu.com.wscdns.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "www.douyutv.com.wscdns.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "www.eastmoney.com.lxdns.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "www.qie.tv" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "www.zjkgdcs.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wxa.wxs.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wxsnsdy.tc.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "x.research.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "xj.gdtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "xunyou-speed2.cfm.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "xvdeios.91sefun.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "xvideos.xxsaobi.xyz" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "xvideos.zhaofeizi.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "xvideos.zhaosaozi.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "y.gtimg.cn" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "youxi.gamecenter.qq.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "yubam.douyu.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "yybcms.gtimg.com" --algo bm --to 65535 -j DROP
iptables -A OUTPUT -m string --string "wsq.qq.com" --algo bm --to 65535 -j DROP

#echo "QQ登录放行成功"
#地图加载IP
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup1range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup2range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup3range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup4range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup5range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup6range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup7range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup8range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup9range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup10range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup11range.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string dsgroup12range.cfm.qq.com --algo bm -j ACCEPT
#echo "地图加载放行成功"
#禁止可疑/端口/IP/域名
iptables -I OUTPUT -p all -m string --string gitee.com --algo bm -j REJECT
iptables -I OUTPUT -p all -m string --string gitee.com --algo bm -j REJECT
#会非法的域名
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string app.cfm.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string cf.qq.com --algo bm -j ACCEPT
iptables -I OUTPUT -m owner --uid-owner=$uid -p all -m string --string cfm.qq.com --algo bm -j ACCEPT
#新增
iptables -t filter -A INPUT -m string --algo bm --string "qq.com" -j REJECT
iptables -I OUTPUT -p tcp -m string --string "tgw-masdk.3g.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "tgw-masdk.3g.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "masdk.3g.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "masdk.3g.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "dsgroup6.pubgm.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "dsgroup6.pubgm.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "lixian.b.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "lixian.b.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "jsonatm.broker.tplay.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "jsonatm.broker.tplay.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "dlied5.myapp.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "dlied5.myapp.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "mtcls.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "mtcls.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "q.qlogo.cn" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "q.qlogo.cn" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "hn15-taas.lol.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "hn15-taas.lol.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "gamerchat.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "gamerchat.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "iqq.cfm.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "iqq.cfm.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "bgp2-taas.lol.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "bgp2-taas.lol.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "test.mhzx.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "test.mhzx.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p tcp -m string --string "apm.wetest.qq.com" --algo bm -j REJECT
iptables -I OUTPUT -p udp -m string --string "apm.wetest.qq.com" --algo kmp -j REJECT
iptables -I OUTPUT -p udp -m string --string "qq.com" --algo kmp -j REJECT
echo '▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬'
echo '            ╔════•               •════╗'
echo '               DEVELOPER:电报@Nbhhdw'
echo '            ╚════•               •════╝'
echo '            ╔════•               •════╗'
echo '                  VERSION :cfm白名单防封'
echo '            ╚════•               •════╝'
echo '            ╔════•               •════╗'
echo '                TIME : 2022年7月22日'
echo '            ╚════•               •════╝'
echo '       ▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬'
echo
echo
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "工具箱需要挂后台 "
echo "1">/data/app/.cfmff
while true
do
echo 8192 > /proc/sys/fs/inotify/max_user_watches
echo 128 > /proc/sys/fs/inotify/max_user_instances
echo 16384 > /proc/sys/fs/inotify/max_queued_events
    sleep 3s
    set +x
    let "j=j+1"
done
elif [[ $sz == 1 ]];then
ip6tables=/system/bin/ip6tables
iptables=/system/bin/iptables
iptables -P FORWARD ACCEPT
ip6tables -P INPUT ACCEPT
ip6tables -P OUTPUT ACCEPT
ip6tables -P FORWARD ACCEPT
ip6tables -A INPUT -j ACCEPT
ip6tables -A OUTPUT -j ACCEPT
ip6tables -A FORWARD -j ACCEPT
ip6tables -I INPUT -p all -j ACCEPT
ip6tables -I OUTPUT -p all -j ACCEPT
ip6tables -I FORWARD -p all -j ACCEPT
iptables -F 
iptables -X 
iptables -Z
iptables -t nat -F
echo "已关闭防封，即将重启助手 "
echo "已关闭防封，即将重启助手 "
echo "已关闭防封，即将重启助手 "
rm -rf /data/app/.cfmff
    sleep 3s
rm $0
am force-stop $Package_name
am start -S $Package_name/com.projectkr.shell.SplashActivity
fi
    sleep 2
