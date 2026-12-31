.class Lid/desk/launcher/Bridge$16$1;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge$16;->on(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/Bridge$16;

.field final synthetic val$js:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge$16;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/Bridge$16;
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

    .line 1920
    iput-object p1, p0, Lid/desk/launcher/Bridge$16$1;->this$1:Lid/desk/launcher/Bridge$16;

    iput-object p2, p0, Lid/desk/launcher/Bridge$16$1;->val$js:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1920
    iget-object v0, p0, Lid/desk/launcher/Bridge$16$1;->this$1:Lid/desk/launcher/Bridge$16;

    iget-object v0, v0, Lid/desk/launcher/Bridge$16;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v0}, Lid/desk/launcher/Bridge;->access$100(Lid/desk/launcher/Bridge;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/Bridge$16$1;->val$js:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
