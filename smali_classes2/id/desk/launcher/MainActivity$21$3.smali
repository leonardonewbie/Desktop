.class Lid/desk/launcher/MainActivity$21$3;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$21;

.field final synthetic val$l2d:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$21;Z)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$21;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 506
    iput-object p1, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iput-boolean p2, p0, Lid/desk/launcher/MainActivity$21$3;->val$l2d:Z

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "fav"    # Landroid/graphics/Bitmap;

    .line 528
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.onWebWinUrl&&onWebWinUrl("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    move-object v2, p2

    :goto_0
    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 529
    const-string v1, "(function(){if(!/X11; Linux/.test(navigator.userAgent))return;var d=function(k,v){try{Object.defineProperty(Navigator.prototype,k,{get:function(){return v},configurable:true})}catch(e){}};d(\'platform\',\'Linux x86_64\');d(\'maxTouchPoints\',0);var u=navigator.userAgentData;if(u)d(\'userAgentData\',{brands:u.brands,mobile:false,platform:\'Linux\'})})()"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "req"    # Landroid/webkit/WebResourceRequest;
    .param p3, "err"    # Landroid/webkit/WebResourceError;

    .line 531
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.onWebError&&onWebError("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Landroid/webkit/WebResourceError;->getDescription()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 532
    :cond_1
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "d"    # Landroid/webkit/RenderProcessGoneDetail;

    .line 523
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.onWebWinGone&&onWebWinGone("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 524
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$2000(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 525
    const/4 v0, 0x1

    return v0
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 2
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "r"    # Landroid/webkit/WebResourceRequest;

    .line 508
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lid/desk/launcher/MainActivity;->access$2200(Lid/desk/launcher/MainActivity;Ljava/lang/String;Landroid/webkit/WebResourceRequest;)V

    .line 510
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity$21$3;->val$l2d:Z

    if-eqz v0, :cond_0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "GET"

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$2300(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0

    .line 511
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 5
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "r"    # Landroid/webkit/WebResourceRequest;

    .line 514
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    .line 515
    .local v0, "u":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    .line 516
    .local v1, "p":Ljava/lang/String;
    :goto_0
    const-string v2, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "https"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    .line 517
    :cond_1
    const-string v2, "file"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "content"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "javascript"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 518
    :try_start_0
    iget-object v2, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v3, v4, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v2, v3}, Lid/desk/launcher/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 520
    :cond_2
    :goto_1
    const/4 v2, 0x1

    return v2

    .line 516
    :cond_3
    :goto_2
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/MainActivity$21$3;->newTab(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z

    move-result v2

    return v2
.end method

.method private newTab(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 4

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z
    move-result v0
    if-eqz v0, :no
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->hasGesture()Z
    move-result v0
    if-eqz v0, :no
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x18
    if-lt v0, v1, :no
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isRedirect()Z
    move-result v0
    if-nez v0, :no

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :no
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :no
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;
    move-result-object v1
    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :no

    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "window.onWebWinNewTab&&onWebWinNewTab("
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lid/desk/launcher/MainActivity$21$3;->this$1:Lid/desk/launcher/MainActivity$21;
    iget-object v3, v2, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;
    invoke-static {v3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, ","
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iget-object v2, v2, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;
    invoke-static {v2, v0}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    const/4 v0, 0x1
    return v0

    :no
    const/4 v0, 0x0
    return v0
.end method
