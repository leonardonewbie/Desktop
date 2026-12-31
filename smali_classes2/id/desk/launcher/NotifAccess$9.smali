.class Lid/desk/launcher/NotifAccess$9;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->home()V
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

    .line 720
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$9;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 721
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$9;->this$0:Lid/desk/launcher/NotifAccess;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lid/desk/launcher/NotifAccess;->performGlobalAction(I)Z

    return-void
.end method
