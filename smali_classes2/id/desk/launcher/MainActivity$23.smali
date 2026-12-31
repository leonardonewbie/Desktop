.class Lid/desk/launcher/MainActivity$23;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->webWinRect(Ljava/lang/String;ZFFFFFFFF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$ch:F

.field final synthetic val$cw:F

.field final synthetic val$cx:F

.field final synthetic val$cy:F

.field final synthetic val$h:F

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$on:Z

.field final synthetic val$w:F

.field final synthetic val$x:F

.field final synthetic val$y:F


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;ZFFFFFFFF)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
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

    .line 643
    iput-object p1, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$23;->val$id:Ljava/lang/String;

    iput-boolean p3, p0, Lid/desk/launcher/MainActivity$23;->val$on:Z

    iput p4, p0, Lid/desk/launcher/MainActivity$23;->val$x:F

    iput p5, p0, Lid/desk/launcher/MainActivity$23;->val$y:F

    iput p6, p0, Lid/desk/launcher/MainActivity$23;->val$w:F

    iput p7, p0, Lid/desk/launcher/MainActivity$23;->val$h:F

    iput p8, p0, Lid/desk/launcher/MainActivity$23;->val$cx:F

    iput p9, p0, Lid/desk/launcher/MainActivity$23;->val$cy:F

    iput p10, p0, Lid/desk/launcher/MainActivity$23;->val$cw:F

    iput p11, p0, Lid/desk/launcher/MainActivity$23;->val$ch:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 645
    iget-object v0, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$23;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 646
    .local v0, "v":Landroid/webkit/WebView;
    if-eqz v0, :cond_1

    .line 647
    iget-boolean v1, p0, Lid/desk/launcher/MainActivity$23;->val$on:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFocus()V

    .line 648
    :cond_0
    iget-object v1, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v3, p0, Lid/desk/launcher/MainActivity$23;->val$on:Z

    iget v4, p0, Lid/desk/launcher/MainActivity$23;->val$x:F

    iget v5, p0, Lid/desk/launcher/MainActivity$23;->val$y:F

    iget v6, p0, Lid/desk/launcher/MainActivity$23;->val$w:F

    iget v7, p0, Lid/desk/launcher/MainActivity$23;->val$h:F

    iget v8, p0, Lid/desk/launcher/MainActivity$23;->val$cx:F

    iget v9, p0, Lid/desk/launcher/MainActivity$23;->val$cy:F

    iget v10, p0, Lid/desk/launcher/MainActivity$23;->val$cw:F

    iget v11, p0, Lid/desk/launcher/MainActivity$23;->val$ch:F

    move-object v2, v0

    invoke-static/range {v1 .. v11}, Lid/desk/launcher/MainActivity;->access$2600(Lid/desk/launcher/MainActivity;Landroid/view/View;ZFFFFFFFF)V

    .line 649
    return-void

    .line 651
    :cond_1
    iget-object v1, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$2700(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/MainActivity$23;->val$id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/TextureView;

    .line 652
    .local v1, "tv":Landroid/view/TextureView;
    if-nez v1, :cond_2

    return-void

    .line 653
    :cond_2
    iget-object v2, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v3, p0, Lid/desk/launcher/MainActivity$23;->val$on:Z

    invoke-static {v2, v3}, Lid/desk/launcher/MainActivity;->access$2802(Lid/desk/launcher/MainActivity;Z)Z

    .line 654
    iget-object v2, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v4, p0, Lid/desk/launcher/MainActivity$23;->val$on:Z

    iget v5, p0, Lid/desk/launcher/MainActivity$23;->val$x:F

    iget v6, p0, Lid/desk/launcher/MainActivity$23;->val$y:F

    iget v7, p0, Lid/desk/launcher/MainActivity$23;->val$w:F

    iget v8, p0, Lid/desk/launcher/MainActivity$23;->val$h:F

    iget v9, p0, Lid/desk/launcher/MainActivity$23;->val$cx:F

    iget v10, p0, Lid/desk/launcher/MainActivity$23;->val$cy:F

    iget v11, p0, Lid/desk/launcher/MainActivity$23;->val$cw:F

    iget v12, p0, Lid/desk/launcher/MainActivity$23;->val$ch:F

    move-object v3, v1

    invoke-static/range {v2 .. v12}, Lid/desk/launcher/MainActivity;->access$2600(Lid/desk/launcher/MainActivity;Landroid/view/View;ZFFFFFFFF)V

    .line 655
    iget-boolean v2, p0, Lid/desk/launcher/MainActivity$23;->val$on:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$2900(Lid/desk/launcher/MainActivity;)V

    goto :goto_0

    :cond_3
    iget-object v2, p0, Lid/desk/launcher/MainActivity$23;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$3000(Lid/desk/launcher/MainActivity;)V

    .line 656
    :goto_0
    return-void
.end method
