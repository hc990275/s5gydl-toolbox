#本脚本由　by Han | 情非得已c，编写
#应用于搞机助手上


chuli() {
    echo "$@" | sed -e 's/\&/\&#38;/g' -e 's/\"/\&#34;/g' -e 's/</\&#60;/g' -e 's/>/\&#62;/g'
}


start_xml() {
cat <<Han
<?xml version="1.0" encoding="utf-8"?>
<group>
    <action auto-off="true" interruptible="false" reload="true">
        <title>刷新模块信息</title>
        <summary>清除已缓存的在线仓库信息，强制刷新数据以及刷新模块变动过后的信息</summary>
        <set>. ./Magisk_Module/Print_Magisk_Warehouse.sh -s</set>
    </action>
</group>

Han
}


title() {
cat <<Han
<group>
<!-- START -->
    <text>
        <slices>
            <slice size="14" color="#FFFF0000">$1</slice>
        </slices>
    </text>
<!-- END -->
Han
}


p() {
    . "$Load" "$1"
    name=`chuli "$name"`
    version=`chuli "$version"`
    author=`chuli "$author"`
    description=`chuli "$description"`

    case "$2" in
    -y)
        user_version2=`grep_prop version "$Modules_Dir/$1/module.prop"`
        user_versionCode2=`grep_prop versionCode "$Modules_Dir/$1/module.prop"`
        user_version=`chuli $user_version2`
        user_versionCode=`chuli $user_versionCode2`
        desc="版本：$version&#x000A;版本号：$versionCode&#x000A;已安装：$user_version（$user_versionCode）&#x000A;作者：$author&#x000A;描述：$description&#x000A;更新于：$time"
    ;;
    
    *)
        desc="版本：$version&#x000A;版本号：$versionCode&#x000A;作者：$author&#x000A;描述：$description&#x000A;更新于：$time"
    ;;
    esac
        if [[ "$MIUI" = 1 ]]; then
           [[ $Check_Ui_miui -ne 1 ]] && Remove=$((Remove+1)) && return 0
        fi


case "$1" in
Han.automatic.rescue)
cat <<Han
<!-- START -->
    <page id="$1" config-sh=". ./Magisk_Module/${1}_page.sh $1">
        <title>$name</title>
        <desc>$desc</desc>
    </page> 
<!-- END -->
Han
;;

Transition_Animation)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/Transition_Animation.sh $1</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="XuanZe" title="请选择动画：" desc="动画名字暂时不知道写啥" options-sh="cat ./Magisk_Module/Transition_Animation_Option.sh" required="true"/>
        </params>
    </action>
<!-- END -->
Han
;;

Volume_Adjustment)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/Volume_Adjustment.sh $1</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Rank1" title="防止你很皮，限制输入3-100范围的值" type="int" max="100" min="3" required="0" maxlength="3" />
            <param name="Rank2" title="你也可以选择滑动方案调整" desc="只有当上方输入框没有填写数值时，滑动修改才会生效！" max="100" min="3" type="seekbar" />
        </params>
    </action>
<!-- END -->
Han
;;

Remove_Temperature_Control)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/Remove_Temperature_Control.sh Remove_Temperature_Control</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="thermal" label="选择要移除的温控文件" multiple="true" options-sh=". ./Magisk_Module/Remove_Temperature_Control_Options.sh" value-sh=". ./Magisk_Module/Remove_Temperature_Control_Options.sh -d" />
        </params>
    </action>
<!-- END -->
Han
;;

Model_Camouflage)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/Model_Camouflage.sh Model_Camouflage</set>
        <params>
            <param name="a" value="前言：改机型由于参数与原机型参数不同，会伴随着各种bug的例如护眼模式消失，部分机型还指纹不正常等……emmmmm总之就是不完美" readonly="readonly" />
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Device" label="选择机型模板" options-sh="cat ./Magisk_Module/Model_Camouflage_Option.sh" required="true"/>
            <param name="a1" value="只有当上面选择自定义下面才可以填写生效，然后在下面4个选项里个性化填写，即可制作Magisk模块，支持空格输入。" readonly="readonly" />
            <param name="brand" title="请输入你要伪装的手机品牌" />
            <param name="model" title="输入你要伪装的手机型号" />
            <param name="device" title="请输入你要伪装的手机设备代号" />
            <param name="version" title="请输入你要伪装的版本号，例如MIUI设备的开发版版本号格式是：9.9.3" />
        </params>
    </action>
<!-- END -->
Han
;;

Magisk_Abnormal_Repair)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/Magisk_Abnormal_Repair.sh $1</set>
        <params>
            <param name="ChongQi" label="是否刷完模块自动重启系统" type="switch" value="1"/>
            <param name="Magisk_Manager" title="设置Magisk Manger包名" placeholder="自动识别请留空" value-sh="cat $Data_Dir/Magisk_Manager_Package_name.log"/>
        </params>
    </action>
<!-- END -->
Han
;;


Clone_Configuration)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/Clone_Configuration.sh $1</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Immediately" label="是否免重启立即生效" desc="如果部分模块不生效，请重启手机" type="switch" value="1"/>
            <param name="user" label="选择用户" options-sh="ls /data/user | grep -v 0" value-sh="ls /data/user | grep -v 0" multiple="true" required="true"/>
        </params>
    </action>
<!-- END -->
Han
;;

riru-core)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/Riru_Installer.sh 1</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Error" label="不显示模块里的错误信息" desc="注释：该错误信息log来自模块里，关闭状态时会显示完整日志等于Magisk的保存日志功能。" type="switch" value="1" />
            <param name="Compatible" label="使用兼容模式（兼容旧模块）" desc="注：该「兼容模式」需要模块作者遵守Magisk Modules开发指南规定，不更改update-binary脚本" type="switch" value="1" visible="echo $Show_Compatibility_Mode" />
            <param name="Riru_Manger" label="是否安装Riru管理器，显示Riru状态" type="switch" />
        </params>
    </action>
<!-- END -->
Han
;;

riru_edxposed)
[[ $SDK -lt 26 ]] && Remove=$((Remove+1)) && return 0
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/EdXposed_Installer.sh</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Error" label="不显示模块里的错误信息" desc="注释：该错误信息log来自模块里，关闭状态时会显示完整日志等于Magisk的保存日志功能。" type="switch" value="1" />
            <param name="Compatible" label="使用兼容模式（兼容旧模块）" desc="注：该「兼容模式」需要模块作者遵守Magisk Modules开发指南规定，不更改update-binary脚本" type="switch" value="1" visible="echo $Show_Compatibility_Mode" />
            <param name="SELinux_OFF" label="是否关闭SELinux？" desc="打开此开关为关闭SELinux，要不要关SELinux看设备而定，极少设备不关SELinux可能卡开机" type="switch" />
            <param name="edxpapk" label="安装EdXposed Manager" desc="是否安装EdXposed Manager-$showapk.apk进行XP模块管理，尽量不要取消勾选，否则有可能出现：框架未正确安装" type="switch" value="1" />
            <param name="Riru_version" label="安装Riru（Riru - Core）" desc="如果没有安装Riru（Riru - Core）模块，请不要取消勾选，否则$name不会生效" type="switch" value="1" />
            <param name="Riru_Manger" label="是否安装Riru管理器，显示Riru状态" type="switch" />
            <param name="a1" value="YAHFA和SandHook已合并成一个zip文件，可从EDXposed Manager设置里的框架选项里，打开「使用 SandHook 后端」开关即可" readonly="readonly" />
            <param name="a2" value="某些情况下您的设备可能会在安装 EdXposed 过后变得无法正常启动&#x000A;&#x000A;如果您先前从未听说过「软变砖」或「无限重启」, 又或者您不知道如何从这些情况中恢复手机，那么请不要安装或使用 EdXposed ！无论如何, 都强烈建议您做好近期的数据备份&#x000A;&#x000A;一旦使用了功能则代表您已阅读风险，出现的一切后果，请自行承担风险，与本人无关。" readonly="readonly" />
        </params>
    </action>
<!-- END -->
Han
;;

riru_lsposed)
[[ $SDK -lt 27 ]] && Remove=$((Remove+1)) && return 0
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/riru_lsposed_Installer.sh</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Error" label="不显示模块里的错误信息" desc="注释：该错误信息log来自模块里，关闭状态时会显示完整日志等于Magisk的保存日志功能。" type="switch" value="1" />
            <param name="Compatible" label="使用兼容模式（兼容旧模块）" desc="注：该「兼容模式」需要模块作者遵守Magisk Modules开发指南规定，不更改update-binary脚本" type="switch" value="1" visible="echo $Show_Compatibility_Mode" />
            <param name="SELinux_OFF" label="是否关闭SELinux？" desc="打开此开关为关闭SELinux，要不要关SELinux看设备而定，极少设备不关SELinux可能卡开机" type="switch" />
            <param name="Riru_version" label="安装Riru（Riru - Core）" desc="如果没有安装Riru（Riru - Core）模块，请不要取消勾选，否则$name不会生效" type="switch" value="1" />
            <param name="Riru_Manger" label="是否安装Riru管理器，显示Riru状态" type="switch" />
            <param name="a" value="如果在重启后LSPosed Manager里仍然提示未安装框架，可在附加功能区一键激活即可" readonly="readonly" />
            <param name="a2" value="某些情况下您的设备可能会在安装 LSPosed 过后变得无法正常启动&#x000A;&#x000A;如果您先前从未听说过「软变砖」或「无限重启」, 又或者您不知道如何从这些情况中恢复手机，那么请不要安装或使用 LSPosed ！无论如何, 都强烈建议您做好近期的数据备份&#x000A;&#x000A;一旦使用了功能则代表您已阅读风险，出现的一切后果，请自行承担风险，与本人无关。" readonly="readonly" />
        </params>
    </action>
<!-- END -->
Han
;;

riru_dreamland)
[[ $SDK -lt 24 ]] && Remove=$((Remove+1)) && return 0
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/riru_dreamland_Installer.sh</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Error" label="不显示模块里的错误信息" desc="注释：该错误信息log来自模块里，关闭状态时会显示完整日志等于Magisk的保存日志功能。" type="switch" value="1" />
            <param name="Compatible" label="使用兼容模式（兼容旧模块）" desc="注：该「兼容模式」需要模块作者遵守Magisk Modules开发指南规定，不更改update-binary脚本" type="switch" value="1" visible="echo $Show_Compatibility_Mode" />
            <param name="SELinux_OFF" label="是否关闭SELinux？" desc="打开此开关为关闭SELinux，要不要关SELinux看设备而定，极少设备不关SELinux可能卡开机" type="switch" />
            <param name="mjxpapk" label="安装梦境" desc="是否安装梦境-$showapk.apk进行XP模块管理" type="switch" value="1" />
            <param name="Riru_version" label="安装Riru（Riru - Core）" desc="如果没有安装Riru（Riru - Core）模块，请不要取消勾选，否则$name不会生效" type="switch" value="1" />
            <param name="Riru_Manger" label="是否安装Riru管理器，显示Riru状态" type="switch" />
            <param name="a2" value="某些情况下您的设备可能会在安装 Riru-Dreamland 过后变得无法正常启动&#x000A;&#x000A;如果您先前从未听说过「软变砖」或「无限重启」, 又或者您不知道如何从这些情况中恢复手机，那么请不要安装或使用 Riru-Dreamland ！无论如何, 都强烈建议您做好近期的数据备份&#x000A;&#x000A;一旦使用了功能则代表您已阅读风险，出现的一切后果，请自行承担风险，与本人无关。" readonly="readonly" />
        </params>
    </action>
<!-- END -->
Han
;;


taichi)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/install_taichi.sh $1</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="exp" label="是否自动安装太极-$expversion.apk" type="switch" />
            <param name="Error" label="不显示模块里的错误信息" desc="注释：该错误信息log来自模块里，关闭状态时会显示完整日志等于Magisk的保存日志功能。" type="switch" value="1" />
            <param name="Compatible" label="使用兼容模式（兼容旧模块）" desc="注：该「兼容模式」需要模块作者遵守Magisk Modules开发指南规定，不更改update-binary脚本" type="switch" value="1" visible="echo $Show_Compatibility_Mode" />
        </params>
    </action>
<!-- END -->
Han
;;

*)
cat <<Han
<!-- START -->
    <action interruptible="false">
        <title>$name</title>
        <desc>$desc</desc>
        <set>sh \$install_MOD \${Compatible:=0} \$Error None 1 $1</set>
        <params>
            <param name="ChongQi" label="是否刷入成功自动重启系统生效" type="switch" />
            <param name="Error" label="不显示模块里的错误信息" desc="注释：该错误信息log来自模块里，关闭状态时会显示完整日志等于Magisk的保存日志功能。" type="switch" value="1" />
            <param name="Compatible" label="使用兼容模式（兼容旧模块）" desc="注：该「兼容模式」需要模块作者遵守Magisk Modules开发指南规定，不更改update-binary脚本" type="switch" value="1" visible="echo $Show_Compatibility_Mode" />
        </params>
    </action>
<!-- END -->
Han
;;
esac
}

end() {
   echo -e '</group>\n'
}



###
xml="$Pages/Magisk_Warehouse.xml"
File="$Data_Dir/Magisk_Warehouse_version.log"
[[ -f $File ]] && user_version=`cat $File` || user_version=0
eval `sed -n 2p $Load`

if [[ $1 = -s ]]; then
    echo "正在刷新页面信息状态，请骚等……"
elif [[ ! -f $xml ]]; then
    :
elif [[ $user_version = $Magisk_Warehouse_version ]]; then
    exit 0
fi

exec 1>$xml
Check_Ui_miui=`. $ShellScript/support/Check_Ui_miui.sh`
MOD_ID=($(sed -n 's/^id=//p' $Load | tr -d \'))

H=0
Remove=0
for i in ${MOD_ID[@]}; do
H=$(($H+1))
        if [[ -d $Modules_Dir/$i ]]; then
            install_id[$H]=$i
            mask "$i"
            user_versionCode="$versionCode"
            . "$Load" "$i"
            Cloud_versionCode="$versionCode"
            [[ "$user_versionCode" -lt "$Cloud_versionCode" ]] && update_id[$H]=$i && unset install_id[$H]
        else
            noinstall_id[$H]=$i
        fi
done


echo $Magisk_Warehouse_version >$File
start_xml
if [[ -n ${update_id[@]} ]]; then
    title "有更新（${#update_id[@]}）"
    for i in ${update_id[@]}; do
        p "$i" -y
    done
    end
fi
    if [[ -n ${install_id[@]} ]]; then
        title "已安装（${#install_id[@]}）"
        for o in ${install_id[@]}; do
            p "$o" -y
        done
        end
    fi
        if [[ -n ${noinstall_id[@]} ]]; then
            title "未安装（$((${#noinstall_id[@]}-Remove))）"
            for p in ${noinstall_id[@]}; do
                p "$p"
            done
            end
        fi
            if [[ $H = 0 ]]; then
                title "未找到云端数据"
                end
                exit 1
            fi
            exit 0
