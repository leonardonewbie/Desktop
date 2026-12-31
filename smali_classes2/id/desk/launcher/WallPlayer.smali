.class final Lid/desk/launcher/WallPlayer;
.super Landroid/view/TextureView;
.source "WallPlayer.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# instance fields
.field private errors:I

.field private lastPos:I

.field private mp:Landroid/media/MediaPlayer;

.field onFail:Ljava/lang/Runnable;

.field private path:Ljava/lang/String;

.field private ready:Z

.field private stuck:I

.field private surface:Landroid/view/Surface;

.field private vh:I

.field private visible:Z

.field private vw:I

.field private final watch:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "c"    # Landroid/content/Context;

    .line 37
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 15
    const-string v0, ""

    iput-object v0, p0, Lid/desk/launcher/WallPlayer;->path:Ljava/lang/String;

    .line 16
    const/4 v0, -0x1

    iput v0, p0, Lid/desk/launcher/WallPlayer;->lastPos:I

    const/4 v0, 0x0

    iput v0, p0, Lid/desk/launcher/WallPlayer;->stuck:I

    iput v0, p0, Lid/desk/launcher/WallPlayer;->errors:I

    .line 17
    iput-boolean v0, p0, Lid/desk/launcher/WallPlayer;->ready:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/WallPlayer;->visible:Z

    .line 20
    new-instance v0, Lid/desk/launcher/WallPlayer$1;

    invoke-direct {v0, p0}, Lid/desk/launcher/WallPlayer$1;-><init>(Lid/desk/launcher/WallPlayer;)V

    iput-object v0, p0, Lid/desk/launcher/WallPlayer;->watch:Ljava/lang/Runnable;

    .line 38
    invoke-virtual {p0, p0}, Lid/desk/launcher/WallPlayer;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 39
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lid/desk/launcher/WallPlayer;->setVisibility(I)V

    .line 40
    return-void
.end method

.method static synthetic access$000(Lid/desk/launcher/WallPlayer;)Landroid/media/MediaPlayer;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;

    .line 12
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$100(Lid/desk/launcher/WallPlayer;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;

    .line 12
    iget-boolean v0, p0, Lid/desk/launcher/WallPlayer;->ready:Z

    return v0
.end method

.method static synthetic access$102(Lid/desk/launcher/WallPlayer;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;
    .param p1, "x1"    # Z

    .line 12
    iput-boolean p1, p0, Lid/desk/launcher/WallPlayer;->ready:Z

    return p1
.end method

.method static synthetic access$200(Lid/desk/launcher/WallPlayer;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;

    .line 12
    iget-boolean v0, p0, Lid/desk/launcher/WallPlayer;->visible:Z

    return v0
.end method

.method static synthetic access$300(Lid/desk/launcher/WallPlayer;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;

    .line 12
    iget v0, p0, Lid/desk/launcher/WallPlayer;->stuck:I

    return v0
.end method

.method static synthetic access$302(Lid/desk/launcher/WallPlayer;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;
    .param p1, "x1"    # I

    .line 12
    iput p1, p0, Lid/desk/launcher/WallPlayer;->stuck:I

    return p1
.end method

.method static synthetic access$400(Lid/desk/launcher/WallPlayer;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;

    .line 12
    iget v0, p0, Lid/desk/launcher/WallPlayer;->lastPos:I

    return v0
.end method

.method static synthetic access$402(Lid/desk/launcher/WallPlayer;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;
    .param p1, "x1"    # I

    .line 12
    iput p1, p0, Lid/desk/launcher/WallPlayer;->lastPos:I

    return p1
.end method

.method static synthetic access$502(Lid/desk/launcher/WallPlayer;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;
    .param p1, "x1"    # I

    .line 12
    iput p1, p0, Lid/desk/launcher/WallPlayer;->errors:I

    return p1
.end method

.method static synthetic access$600(Lid/desk/launcher/WallPlayer;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;

    .line 12
    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->retry()V

    return-void
.end method

.method static synthetic access$702(Lid/desk/launcher/WallPlayer;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;
    .param p1, "x1"    # I

    .line 12
    iput p1, p0, Lid/desk/launcher/WallPlayer;->vw:I

    return p1
.end method

.method static synthetic access$802(Lid/desk/launcher/WallPlayer;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;
    .param p1, "x1"    # I

    .line 12
    iput p1, p0, Lid/desk/launcher/WallPlayer;->vh:I

    return p1
.end method

.method static synthetic access$900(Lid/desk/launcher/WallPlayer;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/WallPlayer;

    .line 12
    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->crop()V

    return-void
.end method

.method private crop()V
    .locals 9

    .line 110
    invoke-virtual {p0}, Lid/desk/launcher/WallPlayer;->getWidth()I

    move-result v0

    .local v0, "w":I
    invoke-virtual {p0}, Lid/desk/launcher/WallPlayer;->getHeight()I

    move-result v1

    .line 111
    .local v1, "h":I
    if-lez v0, :cond_1

    if-lez v1, :cond_1

    iget v2, p0, Lid/desk/launcher/WallPlayer;->vw:I

    if-lez v2, :cond_1

    iget v2, p0, Lid/desk/launcher/WallPlayer;->vh:I

    if-gtz v2, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    int-to-float v2, v0

    iget v3, p0, Lid/desk/launcher/WallPlayer;->vw:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    int-to-float v3, v1

    iget v4, p0, Lid/desk/launcher/WallPlayer;->vh:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 113
    .local v2, "k":F
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 114
    .local v3, "mx":Landroid/graphics/Matrix;
    iget v4, p0, Lid/desk/launcher/WallPlayer;->vw:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    int-to-float v5, v0

    div-float/2addr v4, v5

    iget v5, p0, Lid/desk/launcher/WallPlayer;->vh:I

    int-to-float v5, v5

    mul-float/2addr v5, v2

    int-to-float v6, v1

    div-float/2addr v5, v6

    int-to-float v6, v0

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    int-to-float v8, v1

    div-float/2addr v8, v7

    invoke-virtual {v3, v4, v5, v6, v8}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 115
    invoke-virtual {p0, v3}, Lid/desk/launcher/WallPlayer;->setTransform(Landroid/graphics/Matrix;)V

    .line 116
    return-void

    .line 111
    .end local v2    # "k":F
    .end local v3    # "mx":Landroid/graphics/Matrix;
    :cond_1
    :goto_0
    return-void
.end method

.method private open()V
    .locals 2

    .line 61
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->release()V

    .line 64
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 65
    .local v0, "p":Landroid/media/MediaPlayer;
    iput-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    .line 66
    iget-object v1, p0, Lid/desk/launcher/WallPlayer;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 67
    iget-object v1, p0, Lid/desk/launcher/WallPlayer;->surface:Landroid/view/Surface;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 68
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 69
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 70
    new-instance v1, Lid/desk/launcher/WallPlayer$2;

    invoke-direct {v1, p0}, Lid/desk/launcher/WallPlayer$2;-><init>(Lid/desk/launcher/WallPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 73
    new-instance v1, Lid/desk/launcher/WallPlayer$3;

    invoke-direct {v1, p0}, Lid/desk/launcher/WallPlayer$3;-><init>(Lid/desk/launcher/WallPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 80
    new-instance v1, Lid/desk/launcher/WallPlayer$4;

    invoke-direct {v1, p0}, Lid/desk/launcher/WallPlayer$4;-><init>(Lid/desk/launcher/WallPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 86
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    .end local v0    # "p":Landroid/media/MediaPlayer;
    goto :goto_0

    .line 87
    :catch_0
    move-exception v0

    .line 88
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Lid/desk/launcher/WallPlayer$5;

    invoke-direct {v1, p0}, Lid/desk/launcher/WallPlayer$5;-><init>(Lid/desk/launcher/WallPlayer;)V

    invoke-virtual {p0, v1}, Lid/desk/launcher/WallPlayer;->post(Ljava/lang/Runnable;)Z

    .line 90
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void

    .line 61
    :cond_1
    :goto_1
    return-void
.end method

.method private release()V
    .locals 2

    .line 104
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/WallPlayer;->ready:Z

    const/4 v1, -0x1

    iput v1, p0, Lid/desk/launcher/WallPlayer;->lastPos:I

    iput v0, p0, Lid/desk/launcher/WallPlayer;->stuck:I

    .line 105
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    .line 106
    :cond_0
    return-void
.end method

.method private retry()V
    .locals 2

    .line 93
    const/4 v0, 0x0

    iput v0, p0, Lid/desk/launcher/WallPlayer;->stuck:I

    .line 94
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 95
    :cond_0
    iget v0, p0, Lid/desk/launcher/WallPlayer;->errors:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lid/desk/launcher/WallPlayer;->errors:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_2

    .line 96
    const-string v0, ""

    invoke-virtual {p0, v0}, Lid/desk/launcher/WallPlayer;->show(Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->onFail:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->onFail:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 98
    :cond_1
    return-void

    .line 100
    :cond_2
    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->open()V

    .line 101
    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 1
    .param p1, "t"    # Landroid/graphics/SurfaceTexture;
    .param p2, "w"    # I
    .param p3, "h"    # I

    .line 118
    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lid/desk/launcher/WallPlayer;->surface:Landroid/view/Surface;

    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->open()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1
    .param p1, "t"    # Landroid/graphics/SurfaceTexture;

    .line 121
    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->release()V

    .line 122
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/WallPlayer;->surface:Landroid/view/Surface;

    .line 123
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0
    .param p1, "t"    # Landroid/graphics/SurfaceTexture;
    .param p2, "w"    # I
    .param p3, "h"    # I

    .line 119
    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->crop()V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0
    .param p1, "t"    # Landroid/graphics/SurfaceTexture;

    .line 125
    return-void
.end method

.method setShown(Z)V
    .locals 1
    .param p1, "on"    # Z

    .line 55
    iput-boolean p1, p0, Lid/desk/launcher/WallPlayer;->visible:Z

    .line 56
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lid/desk/launcher/WallPlayer;->ready:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 57
    :cond_0
    if-eqz p1, :cond_1

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 58
    :goto_0
    return-void

    .line 56
    :cond_2
    :goto_1
    return-void
.end method

.method show(Ljava/lang/String;)V
    .locals 3
    .param p1, "p"    # Ljava/lang/String;

    .line 44
    if-nez p1, :cond_0

    const-string p1, ""

    .line 45
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->path:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-void

    .line 46
    :cond_2
    iput-object p1, p0, Lid/desk/launcher/WallPlayer;->path:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lid/desk/launcher/WallPlayer;->errors:I

    .line 47
    iget-object v1, p0, Lid/desk/launcher/WallPlayer;->watch:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lid/desk/launcher/WallPlayer;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 48
    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->release()V

    .line 49
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v0, 0x8

    :cond_3
    invoke-virtual {p0, v0}, Lid/desk/launcher/WallPlayer;->setVisibility(I)V

    .line 50
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lid/desk/launcher/WallPlayer;->open()V

    iget-object v0, p0, Lid/desk/launcher/WallPlayer;->watch:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {p0, v0, v1, v2}, Lid/desk/launcher/WallPlayer;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 51
    :cond_4
    return-void
.end method
