.class Lid/desk/launcher/MainActivity$21;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->webWinOpen(Ljava/lang/String;Ljava/lang/String;ZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$desktop:Z

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$images:Z

.field final synthetic val$jsOn:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;ZZZ)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 462
    iput-object p1, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$21;->val$url:Ljava/lang/String;

    iput-boolean p4, p0, Lid/desk/launcher/MainActivity$21;->val$jsOn:Z

    iput-boolean p5, p0, Lid/desk/launcher/MainActivity$21;->val$desktop:Z

    iput-boolean p6, p0, Lid/desk/launcher/MainActivity$21;->val$images:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 464
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$2000(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 465
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 466
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21;->val$url:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 467
    .local v0, "u":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    .line 468
    .local v1, "sch":Ljava/lang/String;
    const-string v2, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "https"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 469
    :cond_1
    iget-object v2, p0, Lid/desk/launcher/MainActivity$21;->val$url:Ljava/lang/String;

    const-string v3, "live2d-studio"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 470
    .local v2, "l2d":Z
    new-instance v3, Lid/desk/launcher/MainActivity$21$1;

    iget-object v4, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {v3, p0, v4}, Lid/desk/launcher/MainActivity$21$1;-><init>(Lid/desk/launcher/MainActivity$21;Landroid/content/Context;)V

    .line 483
    .local v3, "v":Landroid/webkit/WebView;
    invoke-virtual {v3}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    .line 484
    .local v4, "s":Landroid/webkit/WebSettings;
    iget-boolean v5, p0, Lid/desk/launcher/MainActivity$21;->val$jsOn:Z

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 485
    invoke-virtual {v4}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setTag(Ljava/lang/Object;)V

    .line 486
    iget-boolean v5, p0, Lid/desk/launcher/MainActivity$21;->val$desktop:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    .line 487
    invoke-virtual {v3}, Landroid/webkit/WebView;->getTag()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lid/desk/launcher/MainActivity;->access$2100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 488
    invoke-virtual {v4, v6}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 489
    invoke-virtual {v4, v6}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 491
    :cond_2
    iget-boolean v5, p0, Lid/desk/launcher/MainActivity$21;->val$images:Z

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    .line 492
    if-eqz v2, :cond_3

    .line 493
    new-instance v5, Lid/desk/launcher/MainActivity$21$2;

    invoke-direct {v5, p0}, Lid/desk/launcher/MainActivity$21$2;-><init>(Lid/desk/launcher/MainActivity$21;)V

    const-string v7, "DeskVoice"

    invoke-virtual {v3, v5, v7}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 498
    :cond_3
    invoke-virtual {v4, v6}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 499
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 500
    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 501
    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 502
    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 503
    invoke-virtual {v4, v6}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 504
    invoke-virtual {v4, v5}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 505
    const/16 v5, 0x14

    const/16 v7, 0x1a

    const/16 v8, 0x10

    invoke-static {v8, v5, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 506
    new-instance v5, Lid/desk/launcher/MainActivity$21$3;

    invoke-direct {v5, p0, v2}, Lid/desk/launcher/MainActivity$21$3;-><init>(Lid/desk/launcher/MainActivity$21;Z)V

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 534
    new-instance v5, Lid/desk/launcher/MainActivity$21$4;

    invoke-direct {v5, p0}, Lid/desk/launcher/MainActivity$21$4;-><init>(Lid/desk/launcher/MainActivity$21;)V

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 564
    new-instance v5, Lid/desk/launcher/MainActivity$21$5;

    invoke-direct {v5, p0}, Lid/desk/launcher/MainActivity$21$5;-><init>(Lid/desk/launcher/MainActivity$21;)V

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 569
    new-instance v5, Lid/desk/launcher/MainActivity$21$6;

    invoke-direct {v5, p0}, Lid/desk/launcher/MainActivity$21$6;-><init>(Lid/desk/launcher/MainActivity$21;)V

    invoke-virtual {v3, v5}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 576
    iget-object v5, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v5}, Lid/desk/launcher/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x41000000    # 8.0f

    mul-float/2addr v5, v7

    .line 577
    .local v5, "rad":F
    new-instance v7, Lid/desk/launcher/MainActivity$21$7;

    invoke-direct {v7, p0, v5}, Lid/desk/launcher/MainActivity$21$7;-><init>(Lid/desk/launcher/MainActivity$21;F)V

    invoke-virtual {v3, v7}, Landroid/webkit/WebView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 580
    invoke-virtual {v3, v6}, Landroid/webkit/WebView;->setClipToOutline(Z)V

    .line 581
    iget-object v7, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v7}, Lid/desk/launcher/MainActivity;->access$700(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v7

    if-nez v7, :cond_4

    iget-object v7, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v7}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v7

    goto :goto_0

    :cond_4
    iget-object v7, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v7}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v7

    iget-object v8, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v8}, Lid/desk/launcher/MainActivity;->access$700(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v7

    .line 582
    .local v7, "at":I
    :goto_0
    iget-object v8, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v8}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v8

    if-gez v7, :cond_5

    iget-object v9, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v9}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v9

    invoke-virtual {v9}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v9

    goto :goto_1

    :cond_5
    move v9, v7

    :goto_1
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v3, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 583
    const/4 v6, 0x4

    invoke-virtual {v3, v6}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 584
    iget-object v6, p0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v6}, Lid/desk/launcher/MainActivity;->access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v6

    iget-object v8, p0, Lid/desk/launcher/MainActivity$21;->val$id:Ljava/lang/String;

    invoke-virtual {v6, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 585
    iget-object v6, p0, Lid/desk/launcher/MainActivity$21;->val$url:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 586
    return-void
.end method
