.class Lid/desk/launcher/WallPlayer$2;
.super Ljava/lang/Object;
.source "WallPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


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

    .line 70
    iput-object p1, p0, Lid/desk/launcher/WallPlayer$2;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .locals 1
    .param p1, "x"    # Landroid/media/MediaPlayer;
    .param p2, "w"    # I
    .param p3, "h"    # I

    .line 71
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$2;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0, p2}, Lid/desk/launcher/WallPlayer;->access$702(Lid/desk/launcher/WallPlayer;I)I

    iget-object v0, p0, Lid/desk/launcher/WallPlayer$2;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0, p3}, Lid/desk/launcher/WallPlayer;->access$802(Lid/desk/launcher/WallPlayer;I)I

    iget-object v0, p0, Lid/desk/launcher/WallPlayer$2;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$900(Lid/desk/launcher/WallPlayer;)V

    return-void
.end method
