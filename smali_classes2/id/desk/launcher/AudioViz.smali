.class public Lid/desk/launcher/AudioViz;
.super Ljava/lang/Object;
.source "AudioViz.java"

# interfaces
.implements Landroid/media/audiofx/Visualizer$OnDataCaptureListener;


# static fields
.field static final BANDS:I = 0x10

.field private static final F_HI:D = 14000.0

.field private static final F_LO:D = 60.0

.field private static final MIN_GAP_MS:J = 0x21L


# instance fields
.field private active:Z

.field private final am:Landroid/media/AudioManager;

.field private final ctx:Landroid/content/Context;

.field private lastActChk:J

.field private lastPush:J

.field private lastSentIdle:Z

.field private final out:[I

.field private viz:Landroid/media/audiofx/Visualizer;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/webkit/WebView;)V
    .locals 1
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "w"    # Landroid/webkit/WebView;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const/16 v0, 0x10

    new-array v0, v0, [I

    iput-object v0, p0, Lid/desk/launcher/AudioViz;->out:[I

    .line 35
    iput-object p1, p0, Lid/desk/launcher/AudioViz;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lid/desk/launcher/AudioViz;->web:Landroid/webkit/WebView;

    .line 36
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lid/desk/launcher/AudioViz;->am:Landroid/media/AudioManager;

    .line 37
    return-void
.end method

.method static synthetic access$000(Lid/desk/launcher/AudioViz;)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/AudioViz;

    .line 21
    iget-object v0, p0, Lid/desk/launcher/AudioViz;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method private push(Z[I)V
    .locals 4
    .param p1, "act"    # Z
    .param p2, "bands"    # [I

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.onViz&&onViz("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 115
    .local v0, "sb":Ljava/lang/StringBuilder;
    if-nez p2, :cond_0

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 117
    :cond_0
    const/16 v2, 0x5b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 118
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, p2

    if-ge v2, v3, :cond_2

    if-lez v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    aget v3, p2, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 119
    .end local v2    # "i":I
    :cond_2
    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 121
    :goto_1
    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 122
    .local v1, "code":Ljava/lang/String;
    iget-object v2, p0, Lid/desk/launcher/AudioViz;->web:Landroid/webkit/WebView;

    new-instance v3, Lid/desk/launcher/AudioViz$1;

    invoke-direct {v3, p0, v1}, Lid/desk/launcher/AudioViz$1;-><init>(Lid/desk/launcher/AudioViz;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 125
    return-void
.end method

.method private release()V
    .locals 3

    .line 69
    iget-object v0, p0, Lid/desk/launcher/AudioViz;->viz:Landroid/media/audiofx/Visualizer;

    if-nez v0, :cond_0

    return-void

    .line 70
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lid/desk/launcher/AudioViz;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v1, v0}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 71
    :goto_0
    const/4 v1, 0x0

    :try_start_1
    iget-object v2, p0, Lid/desk/launcher/AudioViz;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v2, v1, v0, v0, v0}, Landroid/media/audiofx/Visualizer;->setDataCaptureListener(Landroid/media/audiofx/Visualizer$OnDataCaptureListener;IZZ)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 72
    :goto_1
    :try_start_2
    iget-object v0, p0, Lid/desk/launcher/AudioViz;->viz:Landroid/media/audiofx/Visualizer;

    invoke-virtual {v0}, Landroid/media/audiofx/Visualizer;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    .line 73
    :goto_2
    iput-object v1, p0, Lid/desk/launcher/AudioViz;->viz:Landroid/media/audiofx/Visualizer;

    .line 74
    return-void
.end method


# virtual methods
.method public onFftDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .locals 29
    .param p1, "v"    # Landroid/media/audiofx/Visualizer;
    .param p2, "fft"    # [B
    .param p3, "rate"    # I

    .line 79
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 80
    .local v3, "now":J
    iget-wide v5, v1, Lid/desk/launcher/AudioViz;->lastActChk:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x190

    cmp-long v0, v5, v7

    const/4 v5, 0x0

    if-lez v0, :cond_0

    .line 81
    iput-wide v3, v1, Lid/desk/launcher/AudioViz;->lastActChk:J

    .line 82
    :try_start_0
    iget-object v0, v1, Lid/desk/launcher/AudioViz;->am:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v0

    iput-boolean v0, v1, Lid/desk/launcher/AudioViz;->active:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .local v0, "e":Ljava/lang/Throwable;
    iput-boolean v5, v1, Lid/desk/launcher/AudioViz;->active:Z

    .line 84
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_0
    :goto_0
    iget-boolean v0, v1, Lid/desk/launcher/AudioViz;->active:Z

    const/4 v6, 0x1

    if-nez v0, :cond_3

    .line 85
    iget-boolean v0, v1, Lid/desk/launcher/AudioViz;->lastSentIdle:Z

    if-eqz v0, :cond_1

    iget-wide v7, v1, Lid/desk/launcher/AudioViz;->lastPush:J

    sub-long v7, v3, v7

    const-wide/16 v9, 0x1f4

    cmp-long v0, v7, v9

    if-lez v0, :cond_2

    :cond_1
    iput-boolean v6, v1, Lid/desk/launcher/AudioViz;->lastSentIdle:Z

    iput-wide v3, v1, Lid/desk/launcher/AudioViz;->lastPush:J

    const/4 v0, 0x0

    invoke-direct {v1, v5, v0}, Lid/desk/launcher/AudioViz;->push(Z[I)V

    .line 86
    :cond_2
    return-void

    .line 88
    :cond_3
    iget-wide v7, v1, Lid/desk/launcher/AudioViz;->lastPush:J

    sub-long v7, v3, v7

    const-wide/16 v9, 0x21

    cmp-long v0, v7, v9

    if-gez v0, :cond_4

    return-void

    .line 89
    :cond_4
    iput-wide v3, v1, Lid/desk/launcher/AudioViz;->lastPush:J

    iput-boolean v5, v1, Lid/desk/launcher/AudioViz;->lastSentIdle:Z

    .line 91
    array-length v0, v2

    .line 92
    .local v0, "size":I
    move/from16 v5, p3

    int-to-double v7, v5

    const-wide v9, 0x408f400000000000L    # 1000.0

    div-double/2addr v7, v9

    .line 93
    .local v7, "sr":D
    int-to-double v9, v0

    div-double v9, v7, v9

    .line 94
    .local v9, "binHz":D
    div-int/lit8 v11, v0, 0x2

    sub-int/2addr v11, v6

    .line 95
    .local v11, "maxBin":I
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_1
    const/16 v13, 0x10

    if-ge v12, v13, :cond_7

    .line 96
    int-to-double v13, v12

    const-wide/high16 v15, 0x4030000000000000L    # 16.0

    div-double/2addr v13, v15

    move-wide/from16 v18, v7

    .end local v7    # "sr":D
    .local v18, "sr":D
    const-wide v6, 0x406d2aaaaaaaaaabL    # 233.33333333333334

    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v13

    const-wide/high16 v20, 0x404e000000000000L    # 60.0

    mul-double v13, v13, v20

    .line 97
    .local v13, "f0":D
    add-int/lit8 v8, v12, 0x1

    move-wide/from16 v22, v3

    .end local v3    # "now":J
    .local v22, "now":J
    int-to-double v3, v8

    div-double/2addr v3, v15

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    mul-double v3, v3, v20

    .line 98
    .local v3, "f1":D
    div-double v6, v13, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->floor(D)D

    move-result-wide v6

    double-to-int v6, v6

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 99
    .local v6, "b0":I
    div-double v15, v3, v9

    move-wide/from16 v20, v3

    .end local v3    # "f1":D
    .local v20, "f1":D
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    sub-int/2addr v3, v7

    invoke-static {v6, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v11, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 100
    .local v3, "b1":I
    const-wide/16 v7, 0x0

    .line 101
    .local v7, "peak":D
    move v4, v6

    .local v4, "k":I
    :goto_2
    if-gt v4, v3, :cond_6

    .line 102
    mul-int/lit8 v15, v4, 0x2

    aget-byte v15, v2, v15

    .local v15, "re":I
    mul-int/lit8 v16, v4, 0x2

    const/16 v17, 0x1

    add-int/lit8 v16, v16, 0x1

    aget-byte v16, v2, v16

    .line 103
    .local v16, "im":I
    mul-int v24, v15, v15

    mul-int v25, v16, v16

    move/from16 v26, v0

    .end local v0    # "size":I
    .local v26, "size":I
    add-int v0, v24, v25

    move/from16 v24, v3

    .end local v3    # "b1":I
    .local v24, "b1":I
    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 104
    .local v2, "m":D
    cmpl-double v0, v2, v7

    if-lez v0, :cond_5

    move-wide v7, v2

    .line 101
    .end local v2    # "m":D
    .end local v15    # "re":I
    .end local v16    # "im":I
    :cond_5
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v2, p2

    move/from16 v3, v24

    move/from16 v0, v26

    goto :goto_2

    .end local v24    # "b1":I
    .end local v26    # "size":I
    .restart local v0    # "size":I
    .restart local v3    # "b1":I
    :cond_6
    move/from16 v26, v0

    move/from16 v24, v3

    .line 107
    .end local v0    # "size":I
    .end local v3    # "b1":I
    .end local v4    # "k":I
    .restart local v24    # "b1":I
    .restart local v26    # "size":I
    const-wide v2, 0x405b800000000000L    # 110.0

    div-double v2, v7, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    int-to-double v4, v12

    const-wide v15, 0x3fa1eb851eb851ecL    # 0.035

    mul-double/2addr v4, v15

    move v0, v6

    move-wide v15, v7

    .end local v6    # "b0":I
    .end local v7    # "peak":D
    .local v0, "b0":I
    .local v15, "peak":D
    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    add-double/2addr v4, v6

    mul-double/2addr v2, v4

    .line 108
    .local v2, "n":D
    iget-object v4, v1, Lid/desk/launcher/AudioViz;->out:[I

    move-wide/from16 v27, v9

    .end local v9    # "binHz":D
    .local v27, "binHz":D
    const-wide/16 v8, 0x0

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    invoke-static {v8, v9, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    aput v5, v4, v12

    .line 95
    .end local v0    # "b0":I
    .end local v2    # "n":D
    .end local v13    # "f0":D
    .end local v15    # "peak":D
    .end local v20    # "f1":D
    .end local v24    # "b1":I
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v2, p2

    move/from16 v5, p3

    move-wide/from16 v7, v18

    move-wide/from16 v3, v22

    move/from16 v0, v26

    move-wide/from16 v9, v27

    const/4 v6, 0x1

    goto/16 :goto_1

    .end local v18    # "sr":D
    .end local v22    # "now":J
    .end local v26    # "size":I
    .end local v27    # "binHz":D
    .local v0, "size":I
    .local v3, "now":J
    .local v7, "sr":D
    .restart local v9    # "binHz":D
    :cond_7
    move/from16 v26, v0

    .line 110
    .end local v0    # "size":I
    .end local v12    # "i":I
    .restart local v26    # "size":I
    iget-object v0, v1, Lid/desk/launcher/AudioViz;->out:[I

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lid/desk/launcher/AudioViz;->push(Z[I)V

    .line 111
    return-void
.end method

.method public onWaveFormDataCapture(Landroid/media/audiofx/Visualizer;[BI)V
    .locals 0
    .param p1, "v"    # Landroid/media/audiofx/Visualizer;
    .param p2, "wave"    # [B
    .param p3, "rate"    # I

    .line 76
    return-void
.end method

.method permOk()Z
    .locals 2

    .line 40
    iget-object v0, p0, Lid/desk/launcher/AudioViz;->ctx:Landroid/content/Context;

    .line 41
    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 40
    :goto_0
    return v0
.end method

.method declared-synchronized start()Ljava/lang/String;
    .locals 6

    monitor-enter p0

    .line 46
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/AudioViz;->viz:Landroid/media/audiofx/Visualizer;

    if-eqz v0, :cond_0

    const-string v0, "ok"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object v0

    .line 47
    .end local p0    # "this":Lid/desk/launcher/AudioViz;
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lid/desk/launcher/AudioViz;->permOk()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "izin"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    return-object v0

    .line 49
    :cond_1
    :try_start_2
    new-instance v0, Landroid/media/audiofx/Visualizer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/audiofx/Visualizer;-><init>(I)V

    .line 50
    .local v0, "v":Landroid/media/audiofx/Visualizer;
    invoke-virtual {v0, v1}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    .line 51
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getCaptureSizeRange()[I

    move-result-object v2

    .line 52
    .local v2, "r":[I
    const/4 v3, 0x1

    aget v4, v2, v3

    const/16 v5, 0x400

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/media/audiofx/Visualizer;->setCaptureSize(I)I

    .line 53
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getMaxCaptureRate()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v0, p0, v4, v1, v3}, Landroid/media/audiofx/Visualizer;->setDataCaptureListener(Landroid/media/audiofx/Visualizer$OnDataCaptureListener;IZZ)I

    .line 54
    invoke-virtual {v0, v3}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    .line 55
    iput-object v0, p0, Lid/desk/launcher/AudioViz;->viz:Landroid/media/audiofx/Visualizer;

    .line 56
    const-string v1, "ok"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v1

    .line 57
    .end local v0    # "v":Landroid/media/audiofx/Visualizer;
    .end local v2    # "r":[I
    :catchall_0
    move-exception v0

    .line 58
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_3
    invoke-direct {p0}, Lid/desk/launcher/AudioViz;->release()V

    .line 59
    const-string v1, "gagal"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit p0

    return-object v1

    .line 45
    .end local v0    # "e":Ljava/lang/Throwable;
    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    .line 64
    :try_start_0
    invoke-direct {p0}, Lid/desk/launcher/AudioViz;->release()V

    .line 65
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lid/desk/launcher/AudioViz;->push(Z[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    monitor-exit p0

    return-void

    .line 63
    .end local p0    # "this":Lid/desk/launcher/AudioViz;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
