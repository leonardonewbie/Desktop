.class Lid/desk/launcher/Term$1;
.super Ljava/lang/Object;
.source "Term.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Term;->js(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Term;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/Term;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Term;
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

    .line 48
    iput-object p1, p0, Lid/desk/launcher/Term$1;->this$0:Lid/desk/launcher/Term;

    iput-object p2, p0, Lid/desk/launcher/Term$1;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 48
    iget-object v0, p0, Lid/desk/launcher/Term$1;->this$0:Lid/desk/launcher/Term;

    invoke-static {v0}, Lid/desk/launcher/Term;->access$000(Lid/desk/launcher/Term;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/Term$1;->val$code:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
