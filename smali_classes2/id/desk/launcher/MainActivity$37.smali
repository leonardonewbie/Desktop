.class Lid/desk/launcher/MainActivity$37;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->webWinConf(Ljava/lang/String;ZZZ)V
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


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;ZZZ)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 965
    iput-object p1, p0, Lid/desk/launcher/MainActivity$37;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$37;->val$id:Ljava/lang/String;

    iput-boolean p3, p0, Lid/desk/launcher/MainActivity$37;->val$desktop:Z

    iput-boolean p4, p0, Lid/desk/launcher/MainActivity$37;->val$images:Z

    iput-boolean p5, p0, Lid/desk/launcher/MainActivity$37;->val$jsOn:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 966
    iget-object v0, p0, Lid/desk/launcher/MainActivity$37;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$37;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 967
    .local v0, "v":Landroid/webkit/WebView;
    if-nez v0, :cond_0

    return-void

    .line 968
    :cond_0
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 969
    .local v1, "s":Landroid/webkit/WebSettings;
    invoke-virtual {v0}, Landroid/webkit/WebView;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setTag(Ljava/lang/Object;)V

    .line 970
    :cond_1
    invoke-virtual {v0}, Landroid/webkit/WebView;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 971
    .local v2, "ua":Ljava/lang/String;
    iget-boolean v3, p0, Lid/desk/launcher/MainActivity$37;->val$desktop:Z

    if-eqz v3, :cond_2

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$2100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v2

    :goto_0
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 972
    iget-boolean v3, p0, Lid/desk/launcher/MainActivity$37;->val$desktop:Z

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 973
    iget-boolean v3, p0, Lid/desk/launcher/MainActivity$37;->val$desktop:Z

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 974
    iget-boolean v3, p0, Lid/desk/launcher/MainActivity$37;->val$images:Z

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setLoadsImagesAutomatically(Z)V

    .line 975
    iget-boolean v3, p0, Lid/desk/launcher/MainActivity$37;->val$jsOn:Z

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 976
    invoke-virtual {v0}, Landroid/webkit/WebView;->reload()V

    .line 977
    return-void
.end method
