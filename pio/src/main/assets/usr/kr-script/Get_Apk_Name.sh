#本脚本由　by Han | 情非得已c，编写
#应用于搞机助手上


rm -rf "$APK_Name_list"
am start -n $Package_name/com.projectkr.shell.DialogActivity >/dev/null 2>&1 || echo "提示：当前版本未包含原版的 DialogActivity 界面，应用名列表见下方输出"
sed -i 's/`//g' "$APK_Name_list"
