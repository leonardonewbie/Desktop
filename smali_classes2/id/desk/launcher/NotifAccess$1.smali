.class Lid/desk/launcher/NotifAccess$1;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/NotifAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/NotifAccess;


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/NotifAccess;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 101
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$1;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 102
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$1;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$000(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$1;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$000(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess$CursorView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_0
    return-void
.end method
