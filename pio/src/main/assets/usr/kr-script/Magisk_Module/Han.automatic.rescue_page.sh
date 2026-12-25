#本脚本由　by Han | 情非得已c，编写
#应用于搞机助手上


id=Han.automatic.rescue
. $Load $id
version0=$version
versionCode0=$versionCode
mask -m ${id}
RUN_THE_RECORD=$Module/运行记录.txt
show=0
MODNUM=`ls $Modules_Dir | wc -l`
FenGe='------------------ 分割线 ------------------&#x000A;'
[[ -d $Modules_Dir/riru-core ]] && Riru=1 || Riru=0


if [[ -d $Module ]]; then
    title="重装「$name」"
    if [[ -f $Module_XinXi.bak ]]; then
        title="已安装「$name」，等待重启中"
    elif [[ $versionCode -lt $versionCode0 ]]; then
        title="更新「$name」"
    fi
        desc="版本：$version0&#x000A;版本号：$versionCode0&#x000A;已安装：$version（$versionCode）&#x000A;作者：$author&#x000A;描述：$description&#x000A;更新于：$time"
else
    title="未安装「$name」"
    desc="版本：$version0&#x000A;版本号：$versionCode0&#x000A;作者：$author&#x000A;描述：$description&#x000A;更新于：$time"
fi
    PID=`pgrep -fl "$Module/"`
    [[ -n $PID ]] && k=1 || k=0
    [[ -d $Module ]] && show_u=1 || show_u=0


cat <<Han
<?xml version="1.0" encoding="utf-8"?>
<group>
    <action>
        <title>$title</title>
        <desc>$desc</desc>
        <set>. ./Magisk_Module/${id}.sh ${id}</set>
        <params>
            <param name="a" value="使用须知：&#x000A;如果某模块在安装时直接修改系统某些文件造成的无法开机，这种情况下，「$name」是无法自动救砖的！毕竟我不是神" readonly="readonly"/>
            <param name="ChongQi" label="完成后自动重启系统？" type="switch" value-sh="grep_prop ChongQi \$Data_Dir/${id}.log || echo '0'" />
            <param name="RUN_THE_RECORD" label="启用运行记录？" desc="记录「$name」运行日志（一般不推荐关闭）" type="switch" value-sh="grep_prop RUN_THE_RECORD \$Data_Dir/${id}.log || echo '1'" />
            <param name="a1" value="方案① - 第一屏时" readonly="readonly"/>
            <param name="Scheme2" label="启用方案①？" value-sh="grep_prop Scheme2 \$Data_Dir/${id}.log || echo '1'" type="switch" />
            <param name="CS" title="重启第几次后执行方案①？" type="seekbar" max="9" min="2" value-sh="grep_prop CS \$Data_Dir/${id}.log || echo 2"/>
            <param name="Clean" label="清除系统包名缓存数据" desc="刷入一些替换系统apk模块后，导致无法开机问题去清除系统包名缓存数据" type="checkbox" value-sh="grep_prop Clean \$Data_Dir/${id}.log || echo 1"/>
            <param name="sapp" label="冻结系统应用导致无法开机" type="checkbox" value-sh="grep_prop sapp \$Data_Dir/${id}.log || echo 1"/>
            <param name="SELinux" label="关闭SELinux" desc="同时为有的模块可能需要关闭SELinux才可以开机去尝试关闭SELinux" value-sh="grep_prop SELinux \$Data_Dir/${id}.log || echo '1'" type="checkbox" />
            <param name="a2" value="方案② - 第一屏时" readonly="readonly"/>
            <param name="Frequency" title="再重启多少次后仍无法开机强制自动救砖" desc="注：如果方案①启用时，必须比方案①设置的值大，如果方案①没有启用时可把这里改为最小值2" type="seekbar" max="9" min="2" value-sh="grep_prop Frequency \$Data_Dir/${id}.log || echo 3"/>
            <param name="Compulsory_Rescue" title="设置强制自动救砖操作" desc="如果重启几次后或无限在第一屏重启几次后，还是未能开机强制救砖要执行的操作。" options-sh="cat ./Magisk_Module/${id}_Options2.sh || echo Disable_and_recovery" value-sh="grep_prop Compulsory_Rescue \$Data_Dir/${id}.log || echo Disable_and_recovery" required="true"/>
            <param name="a3" value="方案③ - 进入第二屏时" readonly="readonly"/>
            <param name="update" label="系统更新后第一次开机时停用" desc="系统更新后第一次开机时停用「$name」，因为系统更新后第一次重启开机时间会比正常开机时间要长，导致超过方案③设置时间触发自动救砖" value-sh="grep_prop update \$Data_Dir/${id}.log || echo '1'" type="checkbox" />
            <param name="dpi" label="检测屏幕DPI" desc="已开机发现屏幕dpi不在250 ~ 700之间，自动恢复默认" type="checkbox" value-sh="grep_prop dpi \$Data_Dir/${id}.log || echo 1"/>
            <param name="size" label="锁定屏幕分辨率大小" desc="已开机发现屏幕分辨率不等于安装模块时锁定的值时，自动恢复默认。&#x000A;警告：请确保当前分辨率正常后再安装" type="checkbox" value-sh="grep_prop size \$Data_Dir/${id}.log || echo 1"/>
            <param name="UI" label="检测系统界面UI" desc="已开机发现系统界面UI进程不存在时，触发方案③的救砖操作。例如：使用模块方式替换系统界面导致加载异常时。&#x000A;当系统界面被冻结时，开机后发现被冻结，立即启用并重启" type="checkbox" value-sh="grep_prop UI \$Data_Dir/${id}.log || echo 1"/>
            <param name="Riru3" label="把Riru放在最后一个禁用" desc="当自动救砖操作选择②时生效" type="checkbox" value-sh="grep_prop Riru3 \$Data_Dir/${id}.log || echo 0" visible="echo $Riru" />
            <param name="Set_Time" label="等待时间" desc="已进入第二屏时的等待时间（单位：分钟），如果在已设定的时间过后未开机，执行方案③的自动救砖操作。&#x000A;警告：&#x000A;请根据自己手机正常开机时间去设置适当的值，如果设置的比正常开机短会造成无法开机的后果。" type="number" required="true" value-sh="grep_prop Set_Time \$Data_Dir/${id}.log || echo 1.2"/>
            <param name="Automatic" title="设置自动救砖操作" options-sh="cat ./Magisk_Module/${id}_Options3.sh" value-sh="grep_prop Automatic \$Data_Dir/${id}.log || echo 'Disable'" required="true"/>
            <param name="CD_num3" title="自定义禁用模块个数" desc="当自动救砖操作选择②时生效（按最后修改时间排序），当前已安装了$MODNUM个模块" type="seekbar" max="$MODNUM" min="1" value-sh="grep_prop CD_num3 \$Data_Dir/${id}.log || echo 1"/>
            <param name="a4" value="方案④ - 进入第二屏时" readonly="readonly"/>
            <param name="Scheme4" label="启用方案④？" desc="在进入第二屏时自定义音量+/-要执行的操作" value-sh="grep_prop Scheme4 \$Data_Dir/${id}.log || echo 0" type="switch" />
            <param name="Set_Time4" title="限定多少秒内有效" desc="请不要的过于大否则开机后按音量键依然还可以触发方案④" type="seekbar" max="45" min="15" value-sh="grep_prop Set_Time4 \$Data_Dir/${id}.log || echo 30"/>
            <param name="Record_volume_button" label="录制音量键属性值" desc="大多数情况下您无需勾选哦，即使您没有录制过、系统升级后我也增加了重新检测" type="checkbox" value-sh="grep_prop Record_volume_button \$Data_Dir/${id}.log || echo 0" />
            <param name="Riru4" label="把Riru放在最后一个禁用" desc="当音量+/-执行操作选择②时生效" type="checkbox" value-sh="grep_prop Riru4 \$Data_Dir/${id}.log || echo 0" visible="echo $Riru" />
            <param name="Volume_button_frequency" title="按音量键几次后触发？" type="seekbar" max="6" min="1" value-sh="grep_prop Volume_button_frequency \$Data_Dir/${id}.log || echo 2"/>
            <param name="KEY_VOLUMEUP" title="$FenGe音量+执行" options-sh="cat ./Magisk_Module/${id}_Options4.sh" value-sh="grep_prop KEY_VOLUMEUP \$Data_Dir/${id}.log || echo '0'" required="true"/>
            <param name="CD_num_UP" title="自定义禁用模块个数" desc="当音量+执行操作选择②时生效（按最后修改时间排序），当前已安装了$MODNUM个模块" type="seekbar" max="$MODNUM" min="1" value-sh="grep_prop CD_num_UP \$Data_Dir/${id}.log || echo 1"/>
            <param name="Specifies_MOD_Disable_UP" title="自定义禁用指定模块" desc="当音量+执行操作选择③时生效" options-sh=". ./Magisk_Module/Get_Modules_List4.sh" multiple="true" value-sh="cat $Module/Han/disable_list_UP.log 2&#62;/dev/null" />
            <param name="KEY_VOLUMEDOWN" title="$FenGe音量-执行" options-sh="cat ./Magisk_Module/${id}_Options4.sh" value-sh="grep_prop KEY_VOLUMEDOWN \$Data_Dir/${id}.log || echo '0'" required="true"/>
            <param name="CD_num_DOWN" title="自定义禁用模块个数" desc="当音量-执行操作选择②时生效（按最后修改时间排序），当前已安装了$MODNUM个模块" type="seekbar" max="$MODNUM" min="1" value-sh="grep_prop CD_num_DOWN \$Data_Dir/${id}.log || echo 1"/>
            <param name="Specifies_MOD_Disable_DOWN" title="自定义禁用指定模块" desc="当音量-执行操作选择③时生效" options-sh=". ./Magisk_Module/Get_Modules_List4.sh" multiple="true" value-sh="cat $Module/Han/disable_list_DOWN.log 2&#62;/dev/null" />
        </params>
    </action>
</group>
Han

if [[ -f $RUN_THE_RECORD || -f $RUN_THE_RECORD.bak ]]; then
show=1
    echo '

<group title="运行记录.txt">'
if [[ -f $RUN_THE_RECORD ]]; then
cat <<Han
    <text>
        <desc sh="cat $RUN_THE_RECORD" />
    </text>
Han
fi

if [[ -f $RUN_THE_RECORD.bak ]]; then
cat <<Han
    <action interruptible="false">
        <title>触发方案②最后的强制救砖后保留的运行记录</title>
        <set>. ./Magisk_Module/${id}_test.sh -old_log</set>
        <params>
            <param name="Way" options-sh="printf 'c|③　查看\nd|①　删除'" />
        </params>
    </action>
Han
fi
    echo '</group>'
fi


cat <<Han
<group title="其它">
    <action shell="hidden" reload="true" >
        <title>刷新当前页面</title>
        <set>toast 已重载当前界面</set>
    </action>
    <action visible="echo $k" reload="true">
        <title>强制停止「$name」模块进程</title>
        <summary>当前PID：&#x000A;$PID&#x000A;正常情况下无需强制停止，等待方案③设置时间过后会自杀</summary>
        <set>. ./Magisk_Module/${id}_test.sh -kill</set>
    </action>
    <action shell="hidden" confirm="true" reload="true" visible="echo $show">
        <title>删除运行记录.txt</title>
        <set>. ./Magisk_Module/${id}_test.sh -d_log</set>
    </action>
    <action shell="hidden" confirm="true" reload="true" visible="echo $show_u">
        <title>卸载「$name」</title>
        <set>. ./Magisk_Module/${id}_test.sh -uninstall</set>
    </action>
    <picker shell="hidden" options-sh="printf 'e|启用所有模块\nd|禁用所有模块'">
        <title>一键启用/禁用所有Magisk模块</title>
        <get>echo e</get>
        <set>. ./Magisk_Module/Modules_Management.sh -\$state</set>
    </picker>
</group>

<group title="安装测试模块">
    <text>
        <slices>
            <slice size="13" color="#FF9C27B0">本分组功能只是为了测试「$name」是否能够自动救砖，请确保您已备份好数据或有自救能力再尝试安装</slice>
            <slice break="true"></slice>
            <slice break="true"></slice>
            <slice size="13" color="#FF9C27B0">免责申明：&#x000A;一旦使用了本分组功能，出现的一切后果请自行承担风险，与本人无关</slice>
        </slices>
    </text>
    <action interruptible="false">
        <title>安装「老子不想开机」模块</title>
        <desc>用于测试「$name」方案③是否能够自动救砖。原理：使用空文件替换安卓系统，然后会一直卡在第二屏开机动画状态下无法开机</desc>
        <summary>请安装此测试模块时，不要开启方案①开关，因为会误触发方案①设置。</summary>
        <set>. ./Magisk_Module/${id}_test.sh BuXiangKaiJi</set>
        <params>
            <param name="ChongQi" label="是否自动重启系统开始测试？" type="switch" />
        </params>
    </action>
    <action interruptible="false">
        <title>安装「无限第一屏重启」模块</title>
        <desc>用于测试「$name」方案②，是否能够再第一屏无限重启时自动救砖。原理：在模块安装目录的post-fs-data.sh脚本里加入一行重启代码</desc>
        <summary>请安装此测试模块时，不要开启方案①开关，因为会误触发方案①设置。</summary>
        <set>. ./Magisk_Module/${id}_test.sh WuXianChongQi</set>
        <params>
            <param name="ChongQi" label="是否自动重启系统开始测试？" type="switch" />
        </params>
    </action>
    <action interruptible="false">
        <title>安装「使系统界面异常」模块</title>
        <desc>用于测试「$name」方案③检测系统界面UI是否能够自动救砖。原理：使用空文件替换系统界面，虽然可以开机但是使用不了应用</desc>
        <summary>请安装此测试模块时，不要开启方案①开关，因为会误触发方案①设置。</summary>
        <set>. ./Magisk_Module/${id}_test.sh UiYiChang</set>
        <params>
            <param name="ChongQi" label="是否自动重启系统开始测试？" type="switch" />
        </params>
    </action>
    <action interruptible="false">
        <title>冻结系统界面</title>
        <desc>用于测试「$name」方案③检测系统界面UI是否能够再成功开机后0等待自动恢复默认并重启手机</desc>
        <set>. ./Magisk_Module/${id}_test.sh -dui</set>
        <params>
            <param name="ChongQi" label="是否自动重启系统开始测试？" type="switch" />
        </params>
    </action>
    <action interruptible="false">
        <title>修改错误的dpi和分辨率</title>
        <desc>用于测试「$name」方案③是否能够再成功开机后0等待自动恢复默认</desc>
        <set>. ./Magisk_Module/${id}_test.sh -wm</set>
        <params>
            <param name="ChongQi" label="是否自动重启系统开始测试？" type="switch" />
        </params>
    </action>
</group>
Han
