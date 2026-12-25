echo 正在清理...
am force-stop com.tencent.tmgp.cod

mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/PufferQts /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/.PufferQts
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/ExtractQts /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/.ExtractQts
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/Config /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/.Config
rm -rf /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/*
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/.PufferQts /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/PufferQts
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/.ExtractQts /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/ExtractQts
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/.Config /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files/Config
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files /storage/emulated/0/Android/data/com.tencent.tmgp.cod/.files
rm -rf /storage/emulated/0/Android/data/com.tencent.tmgp.cod/*
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod/.files /storage/emulated/0/Android/data/com.tencent.tmgp.cod/files

mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod /storage/emulated/0/Android/data/com.tencent.tmgp.cod1
pm clear com.tencent.tmgp.cod
mv /storage/emulated/0/Android/data/com.tencent.tmgp.cod1 /storage/emulated/0/Android/data/com.tencent.tmgp.cod

echo 清理游戏设备日志文件成功 √ 100%