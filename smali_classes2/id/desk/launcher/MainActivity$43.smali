.class Lid/desk/launcher/MainActivity$43;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->webWinSel(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1077
    iput-object p1, p0, Lid/desk/launcher/MainActivity$43;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$43;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$43;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1078
    iget-object v0, p0, Lid/desk/launcher/MainActivity$43;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$43;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 1079
    .local v0, "v":Landroid/webkit/WebView;
    if-nez v0, :cond_0

    return-void

    .line 1080
    :cond_0
    iget-object v1, p0, Lid/desk/launcher/MainActivity$43;->val$path:Ljava/lang/String;

    if-nez v1, :cond_1

    const-string v1, "0"

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lid/desk/launcher/MainActivity$43;->val$path:Ljava/lang/String;

    const-string v2, "[^0-9.]"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1081
    .local v1, "safe":Ljava/lang/String;
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(function(){var el=document.documentElement,parts=\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'.split(\'.\').slice(1);for(var i=0;i<parts.length;i++){el=el&&el.children[+parts[i]];}if(!el)return \'\"null\"\';document.querySelectorAll(\'[data-desk-sel]\').forEach(function(x){x.removeAttribute(\'data-desk-sel\');x.style.outline=\'\';x.style.outlineOffset=\'\';});el.setAttribute(\'data-desk-sel\',\'1\');el.style.outline=\'2px solid #ff4d4f\';el.style.outlineOffset=\'-1px\';var cs=getComputedStyle(el),st={};[\'display\',\'position\',\'width\',\'height\',\'color\',\'background-color\',\'font-size\',\'margin\',\'padding\',\'border\',\'z-index\'].forEach(function(k){st[k]=cs.getPropertyValue(k);});var at={};for(var i=0;i<el.attributes.length;i++){var nm=el.attributes[i].name;if(nm!==\'data-desk-sel\'&&nm!==\'style\')at[nm]=el.attributes[i].value;}return JSON.stringify({tag:el.tagName.toLowerCase(),attrs:at,styles:st,text:(el.innerText||\'\').slice(0,300)});})()"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1088
    .local v2, "code":Ljava/lang/String;
    new-instance v3, Lid/desk/launcher/MainActivity$43$1;

    invoke-direct {v3, p0}, Lid/desk/launcher/MainActivity$43$1;-><init>(Lid/desk/launcher/MainActivity$43;)V

    invoke-virtual {v0, v2, v3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1093
    return-void
.end method
