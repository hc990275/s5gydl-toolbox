show=true
if $show; then
cat <<Han
<?xml version="1.0" encoding="utf-8"?>
<resource dir="file:///android_asset/Configuration_File" />
<group>
Han


cat <<Han

<group>
        <text>
        <slices>
        <slice size="22" color="#003366">游戏辅助相关：</slice>
            <slice break="true"></slice>
            <slice size="16" color="#FF0000" break="true">90%功能运行需要验证助手交流群是否存在</slice>
            <slice size="16" color="#FF0000" break="true"></slice>
            <slice size="16" color="#FF0000" break="true">遇到运行出错看看是否需要更新助手APP</slice>
        </slices>
        </text>

<!-- START -->
    <group title="">
    <page title="辅助相关" config-sh="cat \$Pages/fzxg.xml" />
    <page title="游戏相关" config-sh="cat \$Pages/yxql.xml" />
    <page title="设备修改" config-sh="cat \$Pages/sbxg.xml" />
<!-- END -->
</group>
<!--<group>
    <page title="游戏小号网" config-sh="cat \$Pages/xhw.xml" />
    </group>
<group>-->
</group>
Han
fi
