.class Lid/desk/launcher/WallPlayer$4$1;
.super Ljava/lang/Object;
.source "WallPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/WallPlayer$4;->onError(Landroid/media/MediaPlayer;II)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/WallPlayer$4;


# direct methods
.method constructor <init>(Lid/desk/launcher/WallPlayer$4;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/WallPlayer$4;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lid/desk/launcher/WallPlayer$4$1;->this$1:Lid/desk/launcher/WallPlayer$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 82
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$4$1;->this$1:Lid/desk/launcher/WallPlayer$4;

    iget-object v0, v0, Lid/desk/launcher/WallPlayer$4;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$600(Lid/desk/launcher/WallPlayer;)V

    return-void
.end method
