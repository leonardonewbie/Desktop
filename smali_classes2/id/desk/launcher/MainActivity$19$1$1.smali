.class Lid/desk/launcher/MainActivity$19$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$19$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lid/desk/launcher/MainActivity$19$1;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$19$1;)V
    .locals 0
    .param p1, "this$2"    # Lid/desk/launcher/MainActivity$19$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 430
    iput-object p1, p0, Lid/desk/launcher/MainActivity$19$1$1;->this$2:Lid/desk/launcher/MainActivity$19$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 431
    iget-object v0, p0, Lid/desk/launcher/MainActivity$19$1$1;->this$2:Lid/desk/launcher/MainActivity$19$1;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$19$1;->this$1:Lid/desk/launcher/MainActivity$19;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$19;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$19$1$1;->this$2:Lid/desk/launcher/MainActivity$19$1;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$19$1;->val$ov:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method
