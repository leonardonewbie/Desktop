.class Lid/desk/launcher/WallPlayer$3;
.super Ljava/lang/Object;
.source "WallPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/WallPlayer;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/WallPlayer;


# direct methods
.method constructor <init>(Lid/desk/launcher/WallPlayer;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/WallPlayer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lid/desk/launcher/WallPlayer$3;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 2
    .param p1, "x"    # Landroid/media/MediaPlayer;

    .line 75
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$3;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$000(Lid/desk/launcher/WallPlayer;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eq p1, v0, :cond_0

    return-void

    .line 76
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$3;->this$0:Lid/desk/launcher/WallPlayer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lid/desk/launcher/WallPlayer;->access$102(Lid/desk/launcher/WallPlayer;Z)Z

    .line 77
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$3;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$200(Lid/desk/launcher/WallPlayer;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 78
    :cond_1
    return-void
.end method
