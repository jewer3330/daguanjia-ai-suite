package com.daguanjia.ai.client;

import android.app.Activity;
import android.os.Bundle;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

public class MainActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        WebView webView = new WebView(this);
        webView.setWebViewClient(new WebViewClient());
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setLoadWithOverviewMode(true);
        settings.setUseWideViewPort(true);

        String serviceUrl = System.getProperty("daguanjia.client.url", "");
        if (serviceUrl != null && serviceUrl.startsWith("http")) {
            webView.loadUrl(serviceUrl);
        } else {
            webView.loadUrl("file:///android_asset/web/index.html");
        }

        setContentView(webView);
    }
}
