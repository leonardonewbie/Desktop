.class final Lid/desk/launcher/WallPrep$GlIn;
.super Ljava/lang/Object;
.source "WallPrep.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/WallPrep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GlIn"
.end annotation


# instance fields
.field private ctx:Landroid/opengl/EGLContext;

.field private dpy:Landroid/opengl/EGLDisplay;

.field private srf:Landroid/opengl/EGLSurface;

.field private final win:Landroid/view/Surface;


# direct methods
.method constructor <init>(Landroid/view/Surface;)V
    .locals 14
    .param p1, "s"    # Landroid/view/Surface;

    .line 442
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 438
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->ctx:Landroid/opengl/EGLContext;

    .line 439
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    .line 443
    iput-object p1, p0, Lid/desk/launcher/WallPrep$GlIn;->win:Landroid/view/Surface;

    .line 444
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v1

    iput-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    .line 445
    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v1, v2, :cond_3

    .line 446
    const/4 v1, 0x2

    new-array v2, v1, [I

    .line 447
    .local v2, "ver":[I
    iget-object v3, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    const/4 v4, 0x1

    invoke-static {v3, v2, v0, v2, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 448
    const/16 v3, 0xb

    new-array v6, v3, [I

    fill-array-data v6, :array_0

    .line 450
    .local v6, "attr":[I
    new-array v3, v4, [Landroid/opengl/EGLConfig;

    .line 451
    .local v3, "cfg":[Landroid/opengl/EGLConfig;
    new-array v13, v4, [I

    .line 452
    .local v13, "cnt":[I
    iget-object v5, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v8, v3

    move-object v11, v13

    invoke-static/range {v5 .. v12}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v5

    if-eqz v5, :cond_1

    aget v5, v13, v0

    if-lt v5, v4, :cond_1

    .line 453
    iget-object v4, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    aget-object v5, v3, v0

    sget-object v7, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v8, 0x3098

    const/16 v9, 0x3038

    filled-new-array {v8, v1, v9}, [I

    move-result-object v1

    invoke-static {v4, v5, v7, v1, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->ctx:Landroid/opengl/EGLContext;

    .line 455
    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    aget-object v4, v3, v0

    iget-object v5, p0, Lid/desk/launcher/WallPrep$GlIn;->win:Landroid/view/Surface;

    filled-new-array {v9}, [I

    move-result-object v7

    invoke-static {v1, v4, v5, v7, v0}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    .line 456
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->ctx:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_0

    .line 457
    return-void

    .line 456
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "EGL surface gagal dibuat"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 452
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "EGL config tidak cocok"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 447
    .end local v3    # "cfg":[Landroid/opengl/EGLConfig;
    .end local v6    # "attr":[I
    .end local v13    # "cnt":[I
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "EGL gagal dimulai"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 445
    .end local v2    # "ver":[I
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "EGL tidak tersedia"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3040
        0x4
        0x3142
        0x1
        0x3038
    .end array-data
.end method


# virtual methods
.method makeCurrent()V
    .locals 4

    .line 460
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    iget-object v3, p0, Lid/desk/launcher/WallPrep$GlIn;->ctx:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 461
    return-void

    .line 460
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "EGL makeCurrent gagal"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method release()V
    .locals 4

    .line 469
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 470
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 471
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->ctx:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->ctx:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 472
    :cond_1
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->win:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 473
    return-void
.end method

.method stamp(J)V
    .locals 2
    .param p1, "ns"    # J

    .line 463
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1, p1, p2}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z

    return-void
.end method

.method swap()V
    .locals 2

    .line 465
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlIn;->dpy:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlIn;->srf:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    return-void
.end method
