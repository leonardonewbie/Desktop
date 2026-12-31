.class Lid/desk/launcher/AudioViz$1;
.super Ljava/lang/Object;
.source "AudioViz.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/AudioViz;->push(Z[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/AudioViz;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/AudioViz;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/AudioViz;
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

    .line 122
    iput-object p1, p0, Lid/desk/launcher/AudioViz$1;->this$0:Lid/desk/launcher/AudioViz;

    iput-object p2, p0, Lid/desk/launcher/AudioViz$1;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 123
    iget-object v0, p0, Lid/desk/launcher/AudioViz$1;->this$0:Lid/desk/launcher/AudioViz;

    invoke-static {v0}, Lid/desk/launcher/AudioViz;->access$000(Lid/desk/launcher/AudioViz;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/AudioViz$1;->val$code:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
