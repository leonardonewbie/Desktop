.class Lid/desk/launcher/MainActivity$18$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 397
    iput-object p1, p0, Lid/desk/launcher/MainActivity$18$4;->this$1:Lid/desk/launcher/MainActivity$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 2
    .param p1, "m"    # Landroid/media/MediaPlayer;
    .param p2, "what"    # I
    .param p3, "extra"    # I

    .line 398
    iget-object v0, p0, Lid/desk/launcher/MainActivity$18$4;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$18$4;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$18;->val$dismiss:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    const/4 v0, 0x1

    return v0
.end method
