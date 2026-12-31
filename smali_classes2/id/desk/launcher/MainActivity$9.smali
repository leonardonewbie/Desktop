.class Lid/desk/launcher/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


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

    .line 159
    iput-object p1, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 6

    .line 161
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 162
    .local v0, "r":Landroid/graphics/Rect;
    iget-object v1, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 163
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 164
    .local v1, "at":[I
    iget-object v2, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/webkit/WebView;->getLocationOnScreen([I)V

    .line 165
    const/4 v2, 0x1

    aget v2, v1, v2

    iget-object v3, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/webkit/WebView;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v3

    .line 166
    .local v2, "kb":I
    iget-object v3, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/webkit/WebView;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x5

    if-ge v2, v3, :cond_0

    const/4 v2, 0x0

    .line 167
    :cond_0
    iget-object v3, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3}, Lid/desk/launcher/MainActivity;->access$800(Lid/desk/launcher/MainActivity;)I

    move-result v3

    if-eq v2, v3, :cond_1

    iget-object v3, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3, v2}, Lid/desk/launcher/MainActivity;->access$802(Lid/desk/launcher/MainActivity;I)I

    iget-object v3, p0, Lid/desk/launcher/MainActivity$9;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "window.termKb&&termKb("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 168
    :cond_1
    return-void
.end method
