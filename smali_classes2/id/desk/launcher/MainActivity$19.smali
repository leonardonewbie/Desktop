.class Lid/desk/launcher/MainActivity$19;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->replayBoot()V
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

    .line 416
    iput-object p1, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 418
    iget-object v0, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 419
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 420
    .local v0, "ov":Landroid/widget/FrameLayout;
    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 421
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 422
    iget-object v2, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    iget-object v2, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebView;->reload()V

    .line 424
    new-array v1, v1, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 425
    .local v1, "done":[Z
    new-instance v2, Lid/desk/launcher/MainActivity$19$1;

    invoke-direct {v2, p0, v1, v0}, Lid/desk/launcher/MainActivity$19$1;-><init>(Lid/desk/launcher/MainActivity$19;[ZLandroid/widget/FrameLayout;)V

    .line 435
    .local v2, "after":Ljava/lang/Runnable;
    iget-object v3, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3, v0, v2}, Lid/desk/launcher/MainActivity;->access$1600(Lid/desk/launcher/MainActivity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void

    .line 437
    :cond_1
    const-wide/16 v3, 0x3a98

    invoke-virtual {v0, v2, v3, v4}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 438
    return-void

    .line 418
    .end local v0    # "ov":Landroid/widget/FrameLayout;
    .end local v1    # "done":[Z
    .end local v2    # "after":Ljava/lang/Runnable;
    :cond_2
    :goto_0
    return-void
.end method
