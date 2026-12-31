.class Lid/desk/launcher/WallPlayer$4;
.super Ljava/lang/Object;
.source "WallPlayer.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 80
    iput-object p1, p0, Lid/desk/launcher/WallPlayer$4;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 2
    .param p1, "x"    # Landroid/media/MediaPlayer;
    .param p2, "what"    # I
    .param p3, "extra"    # I

    .line 82
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$4;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$000(Lid/desk/launcher/WallPlayer;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WallPlayer$4;->this$0:Lid/desk/launcher/WallPlayer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/WallPlayer;->access$102(Lid/desk/launcher/WallPlayer;Z)Z

    iget-object v0, p0, Lid/desk/launcher/WallPlayer$4;->this$0:Lid/desk/launcher/WallPlayer;

    new-instance v1, Lid/desk/launcher/WallPlayer$4$1;

    invoke-direct {v1, p0}, Lid/desk/launcher/WallPlayer$4$1;-><init>(Lid/desk/launcher/WallPlayer$4;)V

    invoke-virtual {v0, v1}, Lid/desk/launcher/WallPlayer;->post(Ljava/lang/Runnable;)Z

    .line 83
    :cond_0
    const/4 v0, 0x1

    return v0
.end method
