.class Lid/desk/launcher/MainActivity$16;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->showFirstRunSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$dismiss:Ljava/lang/Runnable;

.field final synthetic val$ov:Landroid/widget/FrameLayout;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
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

    .line 309
    iput-object p1, p0, Lid/desk/launcher/MainActivity$16;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$16;->val$ov:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$16;->val$dismiss:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .line 310
    iget-object v0, p0, Lid/desk/launcher/MainActivity$16;->val$ov:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$16;->val$dismiss:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lid/desk/launcher/MainActivity$16;->val$dismiss:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
