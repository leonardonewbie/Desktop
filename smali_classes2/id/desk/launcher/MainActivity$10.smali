.class Lid/desk/launcher/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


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

    .line 171
    iput-object p1, p0, Lid/desk/launcher/MainActivity$10;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 4

    .line 173
    iget-object v0, p0, Lid/desk/launcher/MainActivity$10;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v0, v0, Lid/desk/launcher/MainActivity;->letSleep:Z

    if-eqz v0, :cond_2

    .line 174
    iget-object v0, p0, Lid/desk/launcher/MainActivity$10;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getKeepScreenOn()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$10;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setKeepScreenOn(Z)V

    .line 175
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lid/desk/launcher/MainActivity$10;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebView;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 176
    iget-object v2, p0, Lid/desk/launcher/MainActivity$10;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/webkit/WebView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 177
    .local v2, "c":Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getKeepScreenOn()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2, v1}, Landroid/view/View;->setKeepScreenOn(Z)V

    .line 175
    .end local v2    # "c":Landroid/view/View;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 180
    .end local v0    # "i":I
    :cond_2
    const/4 v0, 0x1

    return v0
.end method
