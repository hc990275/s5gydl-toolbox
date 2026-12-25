#!/bin/sh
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
echo 
echo 
echo 
echo 
echo 
echo 
echo "退出防封，请手搓完成该对局，打完对局请自行开启白名单。"
echo 
echo 
echo 
echo 
echo 
echo 