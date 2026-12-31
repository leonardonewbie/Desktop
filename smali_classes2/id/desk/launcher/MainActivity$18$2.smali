.class Lid/desk/launcher/MainActivity$18$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$18;->onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$18;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$18;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$18;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lid/desk/launcher/MainActivity$18$2;->this$1:Lid/desk/launcher/MainActivity$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 7
    .param p1, "m"    # Landroid/media/MediaPlayer;

    .line 388
    iget-object v0, p0, Lid/desk/launcher/MainActivity$18$2;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$18$2;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$18;->val$dismiss:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 389
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    .line 390
    .local v0, "d":I
    iget-object v1, p0, Lid/desk/launcher/MainActivity$18$2;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lid/desk/launcher/MainActivity$18$2;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$18;->val$dismiss:Ljava/lang/Runnable;

    if-lez v0, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    const/16 v3, 0x2ee0

    :goto_0
    int-to-long v3, v3

    const-wide/16 v5, 0xfa0

    add-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 391
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 392
    return-void
.end method
