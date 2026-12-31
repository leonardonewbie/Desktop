.class Lid/desk/launcher/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->termIme(Z)V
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

    .line 64
    iput-object p1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    iput-boolean p2, p0, Lid/desk/launcher/MainActivity$2;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 66
    iget-object v0, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    .line 67
    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 68
    .local v0, "im":Landroid/view/inputmethod/InputMethodManager;
    if-nez v0, :cond_0

    return-void

    .line 69
    :cond_0
    iget-boolean v1, p0, Lid/desk/launcher/MainActivity$2;->val$on:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 70
    iget-object v1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lid/desk/launcher/MainActivity;->access$002(Lid/desk/launcher/MainActivity;Z)Z

    .line 71
    iget-object v1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->requestFocus()Z

    .line 72
    iget-object v1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 73
    iget-object v1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    goto :goto_0

    .line 75
    :cond_1
    iget-object v1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$002(Lid/desk/launcher/MainActivity;Z)Z

    .line 76
    iget-object v1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 77
    iget-object v1, p0, Lid/desk/launcher/MainActivity$2;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 79
    :goto_0
    return-void
.end method
