#本脚本由　by Han | 情非得已c，编写
#应用于搞机助手上


log=$Data_Dir/Magisk-lite-Modules_Dir.log

echo "- 正在检测Magisk模块目录"
if which magisk &>/dev/null; then
    if magisk -v | grep -q '\-lite'; then
        Modules_Dir=/data/adb/lite_modules
        echo "- 检测到Magisk-lite版，已设置模块目录路径为$Modules_Dir"
        magisk -c
        touch $log
        exit 0
    fi
fi

[[ -f $log ]] && rm -f $log
echo "- 未检测到Magisk-lite版，保持默认模块目录：$Modules_Dir"
sleep 2
