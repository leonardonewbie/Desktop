.class Lid/desk/launcher/WallPlayer$1;
.super Ljava/lang/Object;
.source "WallPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/WallPlayer;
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

    .line 20
    iput-object p1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 22
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$000(Lid/desk/launcher/WallPlayer;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$100(Lid/desk/launcher/WallPlayer;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$200(Lid/desk/launcher/WallPlayer;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 24
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$000(Lid/desk/launcher/WallPlayer;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 25
    .local v0, "pos":I
    iget-object v1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v1}, Lid/desk/launcher/WallPlayer;->access$000(Lid/desk/launcher/WallPlayer;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v1}, Lid/desk/launcher/WallPlayer;->access$000(Lid/desk/launcher/WallPlayer;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    .line 26
    :cond_0
    iget-object v1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    iget-object v2, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v2}, Lid/desk/launcher/WallPlayer;->access$400(Lid/desk/launcher/WallPlayer;)I

    move-result v2

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    iget-object v2, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v2}, Lid/desk/launcher/WallPlayer;->access$300(Lid/desk/launcher/WallPlayer;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move v2, v3

    :goto_0
    invoke-static {v1, v2}, Lid/desk/launcher/WallPlayer;->access$302(Lid/desk/launcher/WallPlayer;I)I

    .line 27
    iget-object v1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v1}, Lid/desk/launcher/WallPlayer;->access$300(Lid/desk/launcher/WallPlayer;)I

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v1, v3}, Lid/desk/launcher/WallPlayer;->access$502(Lid/desk/launcher/WallPlayer;I)I

    .line 28
    :cond_2
    iget-object v1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v1, v0}, Lid/desk/launcher/WallPlayer;->access$402(Lid/desk/launcher/WallPlayer;I)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    nop

    .end local v0    # "pos":I
    goto :goto_1

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/IllegalStateException;
    iget-object v1, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    const/16 v2, 0x9

    invoke-static {v1, v2}, Lid/desk/launcher/WallPlayer;->access$302(Lid/desk/launcher/WallPlayer;I)I

    .line 30
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_1
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$300(Lid/desk/launcher/WallPlayer;)I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_3

    iget-object v0, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$600(Lid/desk/launcher/WallPlayer;)V

    .line 32
    :cond_3
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$1;->this$0:Lid/desk/launcher/WallPlayer;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Lid/desk/launcher/WallPlayer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 33
    return-void
.end method
