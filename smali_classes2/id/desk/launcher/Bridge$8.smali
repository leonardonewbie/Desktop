.class Lid/desk/launcher/Bridge$8;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Bridge;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge;Z)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Bridge;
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

    .line 531
    iput-object p1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    iput-boolean p2, p0, Lid/desk/launcher/Bridge$8;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 533
    iget-object v0, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v0}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 534
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    iget-boolean v1, p0, Lid/desk/launcher/Bridge$8;->val$on:Z

    const/16 v2, 0x80

    if-eqz v1, :cond_1

    .line 535
    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$400(Lid/desk/launcher/Bridge;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    iget v3, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-static {v1, v3}, Lid/desk/launcher/Bridge;->access$502(Lid/desk/launcher/Bridge;F)F

    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lid/desk/launcher/Bridge;->access$402(Lid/desk/launcher/Bridge;Z)Z

    .line 536
    :cond_0
    const v1, 0x3c23d70a    # 0.01f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 537
    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v1

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 538
    :cond_1
    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$400(Lid/desk/launcher/Bridge;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 539
    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$500(Lid/desk/launcher/Bridge;)F

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 540
    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lid/desk/launcher/Bridge;->access$402(Lid/desk/launcher/Bridge;Z)Z

    .line 541
    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$300(Lid/desk/launcher/Bridge;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v1

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 543
    :cond_2
    :goto_0
    iget-object v1, p0, Lid/desk/launcher/Bridge$8;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v1

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 544
    return-void
.end method
