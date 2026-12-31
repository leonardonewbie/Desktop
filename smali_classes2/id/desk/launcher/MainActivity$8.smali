.class Lid/desk/launcher/MainActivity$8;
.super Landroid/webkit/WebView;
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
.method constructor <init>(Lid/desk/launcher/MainActivity;Landroid/content/Context;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .param p2, "arg0"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lid/desk/launcher/MainActivity$8;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 3
    .param p1, "o"    # Landroid/view/inputmethod/EditorInfo;

    .line 148
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 149
    .local v0, "c":Landroid/view/inputmethod/InputConnection;
    if-eqz v0, :cond_0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$8;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$000(Lid/desk/launcher/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 150
    const v1, 0x80091

    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 153
    iget v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    const/high16 v2, 0x12000000

    or-int/2addr v1, v2

    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 156
    :cond_0
    return-object v0
.end method
