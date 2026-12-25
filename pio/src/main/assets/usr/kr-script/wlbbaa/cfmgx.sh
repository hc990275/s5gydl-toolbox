#!/bin/sh
if [ -f /data/.cfmgx ];then
chattr -i /storage/emulated/0/Android/data/com.tencent.tmgp.cf/files/Assets4/{PublishShipping_ResVer,CustomJoySticksConfig.json}
rm -rf /data/.cfmgx
echo "已恢复默认"
echo "已恢复默认"
echo "已恢复默认"
echo "已恢复默认"
else
chattr +i /storage/emulated/0/Android/data/com.tencent.tmgp.cf/files/Assets4/{PublishShipping_ResVer,CustomJoySticksConfig.json}
echo "1">/data/.cfmgx
echo "已达到目的"
echo "已达到目的"
echo "已达到目的"
echo "已达到目的"
fi