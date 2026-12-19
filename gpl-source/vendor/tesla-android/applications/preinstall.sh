#!/system/bin/sh

if ! pm path cn.manstep.phonemirrorBox >/dev/null 2>&1; then
    pm install -g "/vendor/etc/preinstall/AutoKit.apk_"
fi
setprop persist.tesla_android.first_run false
