#本脚本由　by Han | 情非得已c，编写
#应用于搞机助手上
log=$TMPDIR/update
[[ -f $log ]] && a=`cat $log` || a=
a2=`date '+%d'`
    if [[ "$a"d != "$a2"d ]]; then
        PeiZhi_File=$Data_Dir
        Installing_Busybox
        echo "$a2" >$log
    fi
        exit 0
