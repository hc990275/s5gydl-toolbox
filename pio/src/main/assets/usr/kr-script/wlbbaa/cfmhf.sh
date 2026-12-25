echo 正在还原...需要十几秒，不要看success，看脚本结束
am force-stop com.tencent.tmgp.cf
pm clear com.tencent.tmgp.cf
cp -r /data/app/穿越/重装版本备份/ /data/media/0/Android/data/com.tencent.tmgp.cf/
chmod -R 777 /data/media/0/Android/data/com.tencent.tmgp.cf/
echo
echo 还原成功√
echo