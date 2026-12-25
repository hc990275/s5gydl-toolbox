#!/bin/sh
#rm -rf $0
suo=/data/data/bin.mt.plus/files/term/usr/bin/applets/chattr
sj1=/storage/emulated/0/Android/data/com.tencent.tmgp.pubgmhd
sj2=/data/user/0/com.tencent.tmgp.pubgmhd
if [[ $sz == 0 ]];then
chattr +i $sj1
chattr +i $sj2
echo "和平精英数据1和2防封开启成功"
echo "和平精英数据1和2防封开启成功"
echo "和平精英数据1和2防封开启成功"
echo "和平精英数据1和2防封开启成功"
echo "和平精英数据1和2防封开启成功"
elif [[ $sz == 1 ]];then
am force-stop com.tencent.tmgp.pubgmhd
chattr -i $sj1
chattr -i $sj2
echo "和平精英数据1和2防封关闭成功"
echo "和平精英数据1和2防封关闭成功"
echo "和平精英数据1和2防封关闭成功"
echo "和平精英数据1和2防封关闭成功"
echo "和平精英数据1和2防封关闭成功"
elif [[ $sz == 2 ]];then
chattr +i $sj1
echo "和平精英数据1防封开启成功"
echo "和平精英数据1防封开启成功"
echo "和平精英数据1防封开启成功"
echo "和平精英数据1防封开启成功"
echo "和平精英数据1防封开启成功"
elif [[ $sz == 3 ]];then
am force-stop com.tencent.tmgp.pubgmhd
chattr -i $sj1
echo "和平精英数据1防封关闭成功"
echo "和平精英数据1防封关闭成功"
echo "和平精英数据1防封关闭成功"
echo "和平精英数据1防封关闭成功"
echo "和平精英数据1防封关闭成功"
elif [[ $sz == 4 ]];then
chattr +i $sj2
echo "和平精英数据2防封开启成功"
echo "和平精英数据2防封开启成功"
echo "和平精英数据2防封开启成功"
echo "和平精英数据2防封开启成功"
echo "和平精英数据2防封开启成功"
elif [[ $sz == 5 ]];then
am force-stop com.tencent.tmgp.pubgmhd
chattr -i $sj2
echo "和平精英数据2防封关闭成功"
echo "和平精英数据2防封关闭成功"
echo "和平精英数据2防封关闭成功"
echo "和平精英数据2防封关闭成功"
echo "和平精英数据2防封关闭成功"
fi
