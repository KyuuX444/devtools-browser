# Keep JNI native methods
-keepclasseswithmembernames class * {
    native <methods>;
}

-keep class com.martin.labs.NativeBridge {
    *;
}

# Keep WebView JavascriptInterface methods
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

-keepattributes JavascriptInterface
-keepattributes *Annotation*

# Keep WebView clients
-keepclassmembers class * extends android.webkit.WebViewClient {
    public void *(android.webkit.WebView, java.lang.String);
    public boolean *(android.webkit.WebView, android.webkit.WebResourceRequest);
}

-keepclassmembers class * extends android.webkit.WebChromeClient {
    *;
}
