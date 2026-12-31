.class Lid/desk/launcher/MainActivity$18;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->startVideoSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$afd:Landroid/content/res/AssetFileDescriptor;

.field final synthetic val$dismiss:Ljava/lang/Runnable;

.field final synthetic val$lp:Landroid/widget/FrameLayout$LayoutParams;

.field final synthetic val$ov:Landroid/widget/FrameLayout;

.field final synthetic val$tv:Landroid/view/TextureView;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Landroid/content/res/AssetFileDescriptor;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/TextureView;Ljava/lang/Runnable;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 361
    iput-object p1, p0, Lid/desk/launcher/MainActivity$18;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$18;->val$afd:Landroid/content/res/AssetFileDescriptor;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    iput-object p4, p0, Lid/desk/launcher/MainActivity$18;->val$lp:Landroid/widget/FrameLayout$LayoutParams;

    iput-object p5, p0, Lid/desk/launcher/MainActivity$18;->val$tv:Landroid/view/TextureView;

    iput-object p6, p0, Lid/desk/launcher/MainActivity$18;->val$dismiss:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 7
    .param p1, "st"    # Landroid/graphics/SurfaceTexture;
    .param p2, "w"    # I
    .param p3, "h"    # I

    .line 363
    iget-object v0, p0, Lid/desk/launcher/MainActivity$18;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$1400(Lid/desk/launcher/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 365
    :cond_0
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 366
    .local v0, "mp":Landroid/media/MediaPlayer;
    iget-object v1, p0, Lid/desk/launcher/MainActivity$18;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1, v0}, Lid/desk/launcher/MainActivity;->access$1402(Lid/desk/launcher/MainActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 367
    iget-object v1, p0, Lid/desk/launcher/MainActivity$18;->val$afd:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    iget-object v1, p0, Lid/desk/launcher/MainActivity$18;->val$afd:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v3

    iget-object v1, p0, Lid/desk/launcher/MainActivity$18;->val$afd:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v5

    move-object v1, v0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 368
    :try_start_1
    iget-object v1, p0, Lid/desk/launcher/MainActivity$18;->val$afd:Landroid/content/res/AssetFileDescriptor;

    invoke-virtual {v1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 369
    :goto_0
    :try_start_2
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 370
    new-instance v1, Lid/desk/launcher/MainActivity$18$1;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$18$1;-><init>(Lid/desk/launcher/MainActivity$18;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 384
    new-instance v1, Lid/desk/launcher/MainActivity$18$2;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$18$2;-><init>(Lid/desk/launcher/MainActivity$18;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 394
    new-instance v1, Lid/desk/launcher/MainActivity$18$3;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$18$3;-><init>(Lid/desk/launcher/MainActivity$18;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 397
    new-instance v1, Lid/desk/launcher/MainActivity$18$4;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$18$4;-><init>(Lid/desk/launcher/MainActivity$18;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 400
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 401
    .end local v0    # "mp":Landroid/media/MediaPlayer;
    goto :goto_1

    :catch_1
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lid/desk/launcher/MainActivity$18;->val$dismiss:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 402
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1
    .param p1, "st"    # Landroid/graphics/SurfaceTexture;

    .line 404
    iget-object v0, p0, Lid/desk/launcher/MainActivity$18;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$1300(Lid/desk/launcher/MainActivity;)V

    const/4 v0, 0x1

    return v0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0
    .param p1, "st"    # Landroid/graphics/SurfaceTexture;
    .param p2, "w"    # I
    .param p3, "h"    # I

    .line 403
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0
    .param p1, "st"    # Landroid/graphics/SurfaceTexture;

    .line 405
    return-void
.end method
