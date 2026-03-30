package com.rigelvoyageroficial.rigelvoyagerapp

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews
import com.rigelvoyageroficial.rigelvoyagerapp.R
import es.antonborri.home_widget.HomeWidgetPlugin

class ApodWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        super.onUpdate(context, appWidgetManager, appWidgetIds)
        for (widgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.apod_widget)
            val title = HomeWidgetPlugin.getData(context, "title", "Rigel Voyager")
            views.setTextViewText(R.id.widget_title, title)
            HomeWidgetPlugin.getImage(context, "imageBytes")?.let {
                views.setImageViewBitmap(R.id.widget_image, it)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
