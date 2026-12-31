.class final Lid/desk/launcher/WallPrep$GlOut;
.super Ljava/lang/Object;
.source "WallPrep.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/WallPrep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GlOut"
.end annotation


# static fields
.field private static final FS:Ljava/lang/String; = "#extension GL_OES_EGL_image_external : require\nprecision mediump float;varying vec2 vTex;uniform samplerExternalOES sTex;void main(){gl_FragColor=texture2D(sTex,vTex);}"

.field private static final QUAD:[F

.field private static final VS:Ljava/lang/String; = "uniform mat4 uMVP;uniform mat4 uST;attribute vec4 aPos;attribute vec4 aTex;varying vec2 vTex;void main(){gl_Position=uMVP*aPos;vTex=(uST*aTex).xy;}"


# instance fields
.field private final aPos:I

.field private final aTex:I

.field private final lock:Ljava/lang/Object;

.field private final mvp:[F

.field private final prog:I

.field private final quad:Ljava/nio/FloatBuffer;

.field private ready:Z

.field private final st:[F

.field final tex:Landroid/graphics/SurfaceTexture;

.field private final texId:I

.field private final uMvp:I

.field private final uSt:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 482
    const/16 v0, 0x14

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lid/desk/launcher/WallPrep$GlOut;->QUAD:[F

    return-void

    :array_0
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        -0x40800000    # -1.0f
        0x0
        0x3f800000    # 1.0f
        0x0
        -0x40800000    # -1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>()V
    .locals 8

    .line 491
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 486
    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->st:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->mvp:[F

    .line 488
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->lock:Ljava/lang/Object;

    .line 489
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/WallPrep$GlOut;->ready:Z

    .line 492
    const/4 v1, 0x1

    new-array v2, v1, [I

    .line 493
    .local v2, "t":[I
    invoke-static {v1, v2, v0}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 494
    aget v1, v2, v0

    iput v1, p0, Lid/desk/launcher/WallPrep$GlOut;->texId:I

    .line 495
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->texId:I

    const v3, 0x8d65

    invoke-static {v3, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 496
    const/16 v1, 0x2801

    const/16 v4, 0x2601

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 497
    const/16 v1, 0x2800

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 498
    const/16 v1, 0x2802

    const v4, 0x812f

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 499
    const/16 v1, 0x2803

    invoke-static {v3, v1, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    .line 500
    const-string v1, "uniform mat4 uMVP;uniform mat4 uST;attribute vec4 aPos;attribute vec4 aTex;varying vec2 vTex;void main(){gl_Position=uMVP*aPos;vTex=(uST*aTex).xy;}"

    const-string v3, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;varying vec2 vTex;uniform samplerExternalOES sTex;void main(){gl_FragColor=texture2D(sTex,vTex);}"

    invoke-static {v1, v3}, Lid/desk/launcher/WallPrep$GlOut;->program(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lid/desk/launcher/WallPrep$GlOut;->prog:I

    .line 501
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->prog:I

    const-string v3, "aPos"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, p0, Lid/desk/launcher/WallPrep$GlOut;->aPos:I

    .line 502
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->prog:I

    const-string v3, "aTex"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, p0, Lid/desk/launcher/WallPrep$GlOut;->aTex:I

    .line 503
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->prog:I

    const-string v3, "uMVP"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, p0, Lid/desk/launcher/WallPrep$GlOut;->uMvp:I

    .line 504
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->prog:I

    const-string v3, "uST"

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    iput v1, p0, Lid/desk/launcher/WallPrep$GlOut;->uSt:I

    .line 505
    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->mvp:[F

    iget-object v3, p0, Lid/desk/launcher/WallPrep$GlOut;->mvp:[F

    iget-object v4, p0, Lid/desk/launcher/WallPrep$GlOut;->mvp:[F

    iget-object v5, p0, Lid/desk/launcher/WallPrep$GlOut;->mvp:[F

    const/16 v6, 0xf

    const/high16 v7, 0x3f800000    # 1.0f

    aput v7, v5, v6

    const/16 v5, 0xa

    aput v7, v4, v5

    const/4 v4, 0x5

    aput v7, v3, v4

    aput v7, v1, v0

    .line 506
    sget-object v1, Lid/desk/launcher/WallPrep$GlOut;->QUAD:[F

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->quad:Ljava/nio/FloatBuffer;

    .line 507
    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->quad:Ljava/nio/FloatBuffer;

    sget-object v3, Lid/desk/launcher/WallPrep$GlOut;->QUAD:[F

    invoke-virtual {v1, v3}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 508
    new-instance v0, Landroid/graphics/SurfaceTexture;

    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->texId:I

    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->tex:Landroid/graphics/SurfaceTexture;

    .line 509
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->tex:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 510
    return-void
.end method

.method private static program(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6
    .param p0, "vs"    # Ljava/lang/String;
    .param p1, "fs"    # Ljava/lang/String;

    .line 566
    const v0, 0x8b31

    invoke-static {v0, p0}, Lid/desk/launcher/WallPrep$GlOut;->shader(ILjava/lang/String;)I

    move-result v0

    .local v0, "v":I
    const v1, 0x8b30

    invoke-static {v1, p1}, Lid/desk/launcher/WallPrep$GlOut;->shader(ILjava/lang/String;)I

    move-result v1

    .line 567
    .local v1, "f":I
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    .line 568
    .local v2, "p":I
    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 569
    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 570
    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 571
    const/4 v3, 0x1

    new-array v3, v3, [I

    .line 572
    .local v3, "ok":[I
    const v4, 0x8b82

    const/4 v5, 0x0

    invoke-static {v2, v4, v3, v5}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 573
    aget v4, v3, v5

    if-eqz v4, :cond_0

    .line 574
    return v2

    .line 573
    :cond_0
    invoke-static {v2}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    new-instance v4, Ljava/lang/RuntimeException;

    const-string v5, "Program GL gagal ditautkan"

    invoke-direct {v4, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private static shader(ILjava/lang/String;)I
    .locals 4
    .param p0, "type"    # I
    .param p1, "src"    # Ljava/lang/String;

    .line 556
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v0

    .line 557
    .local v0, "s":I
    invoke-static {v0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 558
    invoke-static {v0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 559
    const/4 v1, 0x1

    new-array v1, v1, [I

    .line 560
    .local v1, "ok":[I
    const v2, 0x8b81

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 561
    aget v2, v1, v3

    if-eqz v2, :cond_0

    .line 562
    return v0

    .line 561
    :cond_0
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Shader gagal dikompilasi"

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method await()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 517
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 518
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x1f40

    add-long/2addr v1, v3

    .line 519
    .local v1, "end":J
    :goto_0
    iget-boolean v3, p0, Lid/desk/launcher/WallPrep$GlOut;->ready:Z

    if-nez v3, :cond_1

    .line 520
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long v3, v1, v3

    .line 521
    .local v3, "left":J
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_0

    .line 522
    :try_start_1
    iget-object v5, p0, Lid/desk/launcher/WallPrep$GlOut;->lock:Ljava/lang/Object;

    invoke-virtual {v5, v3, v4}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 523
    .end local v3    # "left":J
    goto :goto_0

    .line 522
    .restart local v3    # "left":J
    :catch_0
    move-exception v5

    .local v5, "e":Ljava/lang/InterruptedException;
    :try_start_2
    new-instance v6, Ljava/io/IOException;

    const-string v7, "Dibatalkan"

    invoke-direct {v6, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 521
    .end local v5    # "e":Ljava/lang/InterruptedException;
    :cond_0
    new-instance v5, Ljava/io/IOException;

    const-string v6, "Frame video tidak datang"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 524
    .end local v3    # "left":J
    :cond_1
    const/4 v3, 0x0

    iput-boolean v3, p0, Lid/desk/launcher/WallPrep$GlOut;->ready:Z

    .line 525
    .end local v1    # "end":J
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 526
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->tex:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 527
    return-void

    .line 525
    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method

.method draw(II)V
    .locals 9
    .param p1, "w"    # I
    .param p2, "h"    # I

    .line 530
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->tex:Landroid/graphics/SurfaceTexture;

    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->st:[F

    invoke-virtual {v0, v1}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 531
    const/4 v0, 0x0

    invoke-static {v0, v0, p1, p2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 532
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v1, v1, v2}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 533
    const/16 v1, 0x4000

    invoke-static {v1}, Landroid/opengl/GLES20;->glClear(I)V

    .line 534
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->prog:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 535
    const v1, 0x84c0

    invoke-static {v1}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 536
    const v1, 0x8d65

    iget v2, p0, Lid/desk/launcher/WallPrep$GlOut;->texId:I

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 537
    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->quad:Ljava/nio/FloatBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 538
    iget v2, p0, Lid/desk/launcher/WallPrep$GlOut;->aPos:I

    const/16 v6, 0x14

    iget-object v7, p0, Lid/desk/launcher/WallPrep$GlOut;->quad:Ljava/nio/FloatBuffer;

    const/4 v3, 0x3

    const/16 v4, 0x1406

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 539
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->aPos:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 540
    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->quad:Ljava/nio/FloatBuffer;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 541
    iget v3, p0, Lid/desk/launcher/WallPrep$GlOut;->aTex:I

    const/16 v7, 0x14

    iget-object v8, p0, Lid/desk/launcher/WallPrep$GlOut;->quad:Ljava/nio/FloatBuffer;

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 542
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->aTex:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 543
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->uMvp:I

    iget-object v2, p0, Lid/desk/launcher/WallPrep$GlOut;->mvp:[F

    const/4 v3, 0x1

    invoke-static {v1, v3, v0, v2, v0}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 544
    iget v1, p0, Lid/desk/launcher/WallPrep$GlOut;->uSt:I

    iget-object v2, p0, Lid/desk/launcher/WallPrep$GlOut;->st:[F

    invoke-static {v1, v3, v0, v2, v0}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 545
    const/4 v1, 0x5

    const/4 v2, 0x4

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 546
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V

    .line 547
    return-void
.end method

.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 2
    .param p1, "s"    # Landroid/graphics/SurfaceTexture;

    .line 513
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lid/desk/launcher/WallPrep$GlOut;->ready:Z

    iget-object v1, p0, Lid/desk/launcher/WallPrep$GlOut;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    .line 514
    return-void

    .line 513
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method release()V
    .locals 3

    .line 550
    iget-object v0, p0, Lid/desk/launcher/WallPrep$GlOut;->tex:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 551
    iget v0, p0, Lid/desk/launcher/WallPrep$GlOut;->texId:I

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    .line 552
    iget v0, p0, Lid/desk/launcher/WallPrep$GlOut;->prog:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    .line 553
    return-void
.end method
