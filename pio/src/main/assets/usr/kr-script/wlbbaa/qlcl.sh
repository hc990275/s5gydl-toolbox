suo=/data/user/0/org.telegram.messenger/files/usr/bin/chattr
$suo -R -ia /storage/emulated/0/Android/data/org.telegram.messenger
$suo -R -ia /data/user/0/org.telegram.messenger
pm clear $Package_name
am start -S $Package_name/com.projectkr.shell.SplashActivity