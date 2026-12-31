.class Lid/desk/launcher/NotifAccess$6$1;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/NotifAccess$6;


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess$6;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/NotifAccess$6;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 539
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$6$1;->this$1:Lid/desk/launcher/NotifAccess$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 540
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$6$1;->this$1:Lid/desk/launcher/NotifAccess$6;

    iget-object v0, v0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lid/desk/launcher/NotifAccess;->performGlobalAction(I)Z

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$6$1;->this$1:Lid/desk/launcher/NotifAccess$6;

    iget-object v0, v0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$1900(Lid/desk/launcher/NotifAccess;)V

    return-void
.end method
