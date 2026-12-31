.class Lid/desk/launcher/NotifAccess$3;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->startTrack()V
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

    .line 149
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$3;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 151
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$3;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$600(Lid/desk/launcher/NotifAccess;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 152
    :goto_0
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$3;->this$0:Lid/desk/launcher/NotifAccess;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/NotifAccess;->access$702(Lid/desk/launcher/NotifAccess;Z)Z

    .line 153
    const/4 v0, 0x2

    sput v0, Lid/desk/launcher/NotifAccess;->trackState:I

    .line 154
    return-void
.end method
