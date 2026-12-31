.class Lid/desk/launcher/MainActivity$19$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$19;

.field final synthetic val$done:[Z

.field final synthetic val$ov:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$19;[ZLandroid/widget/FrameLayout;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$19;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 425
    iput-object p1, p0, Lid/desk/launcher/MainActivity$19$1;->this$1:Lid/desk/launcher/MainActivity$19;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$19$1;->val$done:[Z

    iput-object p3, p0, Lid/desk/launcher/MainActivity$19$1;->val$ov:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 427
    iget-object v0, p0, Lid/desk/launcher/MainActivity$19$1;->val$done:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 428
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$19$1;->val$done:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    .line 429
    iget-object v0, p0, Lid/desk/launcher/MainActivity$19$1;->this$1:Lid/desk/launcher/MainActivity$19;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$1300(Lid/desk/launcher/MainActivity;)V

    .line 430
    iget-object v0, p0, Lid/desk/launcher/MainActivity$19$1;->val$ov:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lid/desk/launcher/MainActivity$19$1$1;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$19$1$1;-><init>(Lid/desk/launcher/MainActivity$19$1;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 432
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 433
    return-void
.end method
