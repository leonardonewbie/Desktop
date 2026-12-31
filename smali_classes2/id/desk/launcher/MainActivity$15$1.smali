.class Lid/desk/launcher/MainActivity$15$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$15;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$15;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$15;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 283
    iput-object p1, p0, Lid/desk/launcher/MainActivity$15$1;->this$1:Lid/desk/launcher/MainActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 285
    iget-object v0, p0, Lid/desk/launcher/MainActivity$15$1;->this$1:Lid/desk/launcher/MainActivity$15;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$15;->val$box:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$15$1;->this$1:Lid/desk/launcher/MainActivity$15;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$15;->val$ov:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 287
    iget-object v0, p0, Lid/desk/launcher/MainActivity$15$1;->this$1:Lid/desk/launcher/MainActivity$15;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$15;->val$onDone:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$15$1;->this$1:Lid/desk/launcher/MainActivity$15;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$15;->val$onDone:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 288
    :cond_0
    return-void
.end method
