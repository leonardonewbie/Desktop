.class Lid/desk/launcher/MainActivity$18$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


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

    .line 370
    iput-object p1, p0, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .locals 2
    .param p1, "m"    # Landroid/media/MediaPlayer;
    .param p2, "vw"    # I
    .param p3, "vh"    # I

    .line 372
    iget-object v0, p0, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    new-instance v1, Lid/desk/launcher/MainActivity$18$1$1;

    invoke-direct {v1, p0, p2, p3}, Lid/desk/launcher/MainActivity$18$1$1;-><init>(Lid/desk/launcher/MainActivity$18$1;II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 382
    return-void
.end method
