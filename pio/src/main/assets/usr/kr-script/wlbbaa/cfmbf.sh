echo 正在备份...需要十几秒，不要看success，看脚本结束
mkdir -p /data/app/穿越/重装版本备份
rm -rf /data/app/穿越/重装版本备份/
cp -r /data/media/0/Android/data/com.tencent.tmgp.cf/ /data/app/穿越/重装版本备份/
echo
echo 备份成功√
echo