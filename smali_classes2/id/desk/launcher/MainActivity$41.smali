.class Lid/desk/launcher/MainActivity$41;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->webWinPerf(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1038
    iput-object p1, p0, Lid/desk/launcher/MainActivity$41;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$41;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1039
    iget-object v0, p0, Lid/desk/launcher/MainActivity$41;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$41;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 1040
    .local v0, "v":Landroid/webkit/WebView;
    if-nez v0, :cond_0

    return-void

    .line 1041
    :cond_0
    const-string v1, "(function(){var o={nav:null,res:[]};try{var n=performance.getEntriesByType(\'navigation\')[0];if(n)o.nav={d:n.duration,dns:n.domainLookupEnd-n.domainLookupStart,conn:n.connectEnd-n.connectStart,ttfb:n.responseStart-n.requestStart,transfer:n.transferSize,status:n.responseStatus||0};}catch(e){}try{performance.getEntriesByType(\'resource\').forEach(function(r){o.res.push({n:r.name,t:r.initiatorType||\'\',s:r.responseStatus||0,sz:r.transferSize||0,e:r.encodedBodySize||0,d:r.duration||0,dns:r.domainLookupEnd-r.domainLookupStart,conn:r.connectEnd-r.connectStart,ttfb:r.responseStart-r.requestStart});});}catch(e){}return JSON.stringify(o);})()"

    .line 1045
    .local v1, "code":Ljava/lang/String;
    new-instance v2, Lid/desk/launcher/MainActivity$41$1;

    invoke-direct {v2, p0}, Lid/desk/launcher/MainActivity$41$1;-><init>(Lid/desk/launcher/MainActivity$41;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1052
    return-void
.end method
