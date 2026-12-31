.class Lid/desk/launcher/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->termKeyboard(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Z)V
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

    .line 48
    iput-object p1, p0, Lid/desk/launcher/MainActivity$1;->this$0:Lid/desk/launcher/MainActivity;

    iput-boolean p2, p0, Lid/desk/launcher/MainActivity$1;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 50
    iget-object v0, p0, Lid/desk/launcher/MainActivity$1;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$000(Lid/desk/launcher/MainActivity;)Z

    move-result v0

    iget-boolean v1, p0, Lid/desk/launcher/MainActivity$1;->val$on:Z

    if-ne v0, v1, :cond_0

    return-void

    .line 51
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$1;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v1, p0, Lid/desk/launcher/MainActivity$1;->val$on:Z

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$002(Lid/desk/launcher/MainActivity;Z)Z

    .line 52
    iget-object v0, p0, Lid/desk/launcher/MainActivity$1;->this$0:Lid/desk/launcher/MainActivity;

    .line 53
    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 54
    .local v0, "im":Landroid/view/inputmethod/InputMethodManager;
    if-eqz v0, :cond_1

    iget-object v1, p0, Lid/desk/launcher/MainActivity$1;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 55
    :cond_1
    return-void
.end method
