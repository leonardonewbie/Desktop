.class Lid/desk/launcher/MainActivity$42;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->webWinDom(Ljava/lang/String;)V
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

    .line 1057
    iput-object p1, p0, Lid/desk/launcher/MainActivity$42;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$42;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1058
    iget-object v0, p0, Lid/desk/launcher/MainActivity$42;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$42;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 1059
    .local v0, "v":Landroid/webkit/WebView;
    if-nez v0, :cond_0

    return-void

    .line 1060
    :cond_0
    const-string v1, "(function(){var out=[],max=900;function walk(e,p,d){if(out.length>=max)return;var o={p:p,d:d,t:e.tagName?e.tagName.toLowerCase():\'#text\',id:e.id||\'\',c:e.className&&e.className.toString?e.className.toString():\'\',v:\'\'};if(e.nodeType===3){o.t=\'#text\';o.v=(e.nodeValue||\'\').trim().slice(0,80);}else if(e.childNodes.length===1&&e.firstChild.nodeType===3){o.v=(e.firstChild.nodeValue||\'\').trim().slice(0,80);}out.push(o);if(e.children)for(var i=0;i<e.children.length;i++)walk(e.children[i],p+\'.\'+i,d+1);}walk(document.documentElement,\'0\',0);return JSON.stringify(out);})()"

    .line 1065
    .local v1, "code":Ljava/lang/String;
    new-instance v2, Lid/desk/launcher/MainActivity$42$1;

    invoke-direct {v2, p0}, Lid/desk/launcher/MainActivity$42$1;-><init>(Lid/desk/launcher/MainActivity$42;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1072
    return-void
.end method
