package com.projectkr.shell.ui

import android.app.Activity
import android.graphics.drawable.Drawable
import android.util.TypedValue
import android.view.View
import android.widget.ImageView
import android.widget.TabHost
import android.widget.TextView
import androidx.core.content.ContextCompat
import com.projectkr.shell.R

class TabIconHelper(private var tabHost: TabHost, private var activity: Activity) {
    private var views = ArrayList<View>()

    fun newTabSpec(drawable: Drawable, content: Int): String {
        return newTabSpec("", drawable, content)
    }

    fun newTabSpec(text: String, drawable: Drawable, content: Int): String {
        val layout = View.inflate(activity, R.layout.list_item_tab, null)
        val imageView = layout.findViewById<ImageView>(R.id.ItemIcon)
        val textView = layout.findViewById<TextView>(R.id.ItemTitle)
        val tabId = "tab_" + views.size

        textView.text = text
        imageView.setImageDrawable(drawable)
        views.add(layout)

        tabHost.addTab(tabHost.newTabSpec(tabId).setContent(content).setIndicator(layout))
        updateHighlight()

        return tabId
    }

    private fun resolveColor(attr: Int): Int {
        val typedValue = TypedValue()
        activity.theme.resolveAttribute(attr, typedValue, true)
        return if (typedValue.resourceId != 0) {
            ContextCompat.getColor(activity, typedValue.resourceId)
        } else {
            typedValue.data
        }
    }

    fun getColorAccent(): Int {
        return resolveColor(R.attr.colorAccent)
    }

    private fun getSecondaryTextColor(): Int {
        return resolveColor(android.R.attr.textColorSecondary)
    }

    fun updateHighlight() {
        val accent = getColorAccent()
        val secondary = getSecondaryTextColor()
        for (i in 0 until tabHost.tabWidget.tabCount) {
            val tab = tabHost.tabWidget.getChildAt(i)
            val selected = i == tabHost.currentTab
            val icon = tab.findViewById<ImageView>(R.id.ItemIcon)
            val title = tab.findViewById<TextView>(R.id.ItemTitle)
            if (icon != null) {
                icon.setColorFilter(if (selected) accent else secondary)
                icon.alpha = if (selected) 1f else 0.85f
            }
            if (title != null) {
                title.setTextColor(if (selected) accent else secondary)
            }
            tab.alpha = 1f
        }
    }
}
