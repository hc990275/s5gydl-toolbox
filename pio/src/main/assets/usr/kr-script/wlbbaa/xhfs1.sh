#!/bin/sh
suo=/data/user/0/org.telegram.messenger/files/usr/bin/chattr
xhb=/data/app/$bm*
#rm -rf $0
if [[ $sz == 0 ]];then
$suo -R -i  $xhb
$suo -R +i  $xhb
echo 
echo "雪花防闪已开启"
elif [[ $sz == 1 ]];then
$suo -R -i  $xhb
echo "雪花防闪已关闭"
fi