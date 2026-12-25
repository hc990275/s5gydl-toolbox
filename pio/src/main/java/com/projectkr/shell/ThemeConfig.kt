package com.projectkr.shell

import android.app.Activity
import android.content.Context

class ThemeConfig (private val activity: Activity) {
    private val config = activity.getSharedPreferences("theme", Context.MODE_PRIVATE)

    // 主题档位：0=跟随系统，1=浅色，2=深色
    fun getThemeMode(): Int {
        return config.getInt("theme_mode", 0)
    }

    fun setThemeMode(mode: Int) {
        config.edit().putInt("theme_mode", mode).commit()
    }

    public fun getAllowTransparentUI(): Boolean {
        return config.getBoolean("TransparentUI", false)
    }

    public fun setAllowTransparentUI(allow: Boolean) {
        config.edit().putBoolean("TransparentUI", allow).apply()
        activity.recreate()
    }
}
