.class public Lid/desk/launcher/WebActivity;
.super Landroid/app/Activity;
.source "WebActivity.java"


# instance fields
.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 73
    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lid/desk/launcher/WebActivity;->finish()V

    .line 74
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9
    .param p1, "b"    # Landroid/os/Bundle;

    .line 24
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->enforce(Landroid/app/Activity;)V

    .line 26
    invoke-virtual {p0}, Lid/desk/launcher/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 27
    .local v0, "u":Landroid/net/Uri;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    .line 28
    .local v1, "sch":Ljava/lang/String;
    :goto_0
    const-string v2, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "https"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lid/desk/launcher/WebActivity;->finish()V

    return-void

    .line 30
    :cond_1
    invoke-virtual {p0}, Lid/desk/launcher/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "name"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 31
    .local v2, "name":Ljava/lang/String;
    invoke-virtual {p0}, Lid/desk/launcher/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "host"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 32
    .local v3, "host":Ljava/lang/String;
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 33
    invoke-virtual {p0, v2}, Lid/desk/launcher/WebActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 34
    const/4 v4, 0x0

    .line 35
    .local v4, "icon":Landroid/graphics/Bitmap;
    if-eqz v3, :cond_2

    const-string v5, "[A-Za-z0-9.-]{1,253}"

    invoke-virtual {v3, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 36
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/io/File;

    invoke-virtual {p0}, Lid/desk/launcher/WebActivity;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "webicons"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".png"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 37
    .local v5, "f":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 39
    .end local v5    # "f":Ljava/io/File;
    :cond_2
    new-instance v5, Landroid/app/ActivityManager$TaskDescription;

    invoke-direct {v5, v2, v4}, Landroid/app/ActivityManager$TaskDescription;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v5}, Lid/desk/launcher/WebActivity;->setTaskDescription(Landroid/app/ActivityManager$TaskDescription;)V

    .line 42
    .end local v4    # "icon":Landroid/graphics/Bitmap;
    :cond_3
    new-instance v4, Landroid/webkit/WebView;

    invoke-direct {v4, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    .line 43
    iget-object v4, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    .line 44
    .local v4, "s":Landroid/webkit/WebSettings;
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 45
    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 46
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 47
    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 48
    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 49
    iget-object v5, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    new-instance v6, Lid/desk/launcher/WebActivity$1;

    invoke-direct {v6, p0}, Lid/desk/launcher/WebActivity$1;-><init>(Lid/desk/launcher/WebActivity;)V

    invoke-virtual {v5, v6}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 57
    iget-object v5, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    new-instance v6, Landroid/webkit/WebChromeClient;

    invoke-direct {v6}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {v5, v6}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 58
    iget-object v5, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    new-instance v6, Lid/desk/launcher/WebActivity$2;

    invoke-direct {v6, p0}, Lid/desk/launcher/WebActivity$2;-><init>(Lid/desk/launcher/WebActivity;)V

    invoke-virtual {v5, v6}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 63
    iget-object v5, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, v5}, Lid/desk/launcher/WebActivity;->setContentView(Landroid/view/View;)V

    .line 64
    iget-object v5, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    if-eqz p1, :cond_4

    invoke-virtual {v5, p1}, Landroid/webkit/WebView;->restoreState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 65
    :goto_1
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 80
    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    .line 81
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 82
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 76
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 77
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    :cond_0
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "b"    # Landroid/os/Bundle;

    .line 68
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 69
    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->saveState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    .line 70
    :cond_0
    return-void
.end method
