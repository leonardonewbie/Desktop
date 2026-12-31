.class Lid/desk/launcher/MainActivity$11;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lid/desk/launcher/MainActivity$11;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .locals 3
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "d"    # Landroid/webkit/RenderProcessGoneDetail;

    .line 202
    iget-object v0, p0, Lid/desk/launcher/MainActivity$11;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WebView renderer mati, didCrash="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/webkit/RenderProcessGoneDetail;->didCrash()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/DeskApp;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 203
    invoke-virtual {p1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 204
    .local v0, "p":Landroid/view/ViewParent;
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 205
    :cond_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->destroy()V

    .line 207
    iget-object v1, p0, Lid/desk/launcher/MainActivity$11;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$1000(Lid/desk/launcher/MainActivity;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lid/desk/launcher/MainActivity$11;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->recreate()V

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lid/desk/launcher/MainActivity$11;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$1102(Lid/desk/launcher/MainActivity;Z)Z

    .line 208
    :goto_0
    return v2
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 1
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "r"    # Landroid/webkit/WebResourceRequest;

    .line 198
    iget-object v0, p0, Lid/desk/launcher/MainActivity$11;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$900(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/Bridge;

    move-result-object v0

    invoke-virtual {v0, p2}, Lid/desk/launcher/Bridge;->serve(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 1
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "r"    # Landroid/webkit/WebResourceRequest;

    .line 212
    const/4 v0, 0x1

    return v0
.end method
