.class Lid/desk/launcher/MainActivity$15;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->showFirstRunSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field done:Z

.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$box:Landroid/widget/FrameLayout;

.field final synthetic val$onDone:Ljava/lang/Runnable;

.field final synthetic val$ov:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 277
    iput-object p1, p0, Lid/desk/launcher/MainActivity$15;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$15;->val$ov:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$15;->val$box:Landroid/widget/FrameLayout;

    iput-object p4, p0, Lid/desk/launcher/MainActivity$15;->val$onDone:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 278
    const/4 p2, 0x0

    iput-boolean p2, p0, Lid/desk/launcher/MainActivity$15;->done:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 280
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity$15;->done:Z

    if-eqz v0, :cond_0

    return-void

    .line 281
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity$15;->done:Z

    .line 282
    iget-object v0, p0, Lid/desk/launcher/MainActivity$15;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$1300(Lid/desk/launcher/MainActivity;)V

    .line 283
    iget-object v0, p0, Lid/desk/launcher/MainActivity$15;->val$ov:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lid/desk/launcher/MainActivity$15$1;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$15$1;-><init>(Lid/desk/launcher/MainActivity$15;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 289
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 290
    return-void
.end method
