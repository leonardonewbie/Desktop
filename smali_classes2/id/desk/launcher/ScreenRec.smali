.class public Lid/desk/launcher/ScreenRec;
.super Landroid/app/Service;

.implements Ljava/lang/Runnable;
.source "ScreenRec.java"


# static fields
.field static final ACTION_STOP:Ljava/lang/String; = "id.desk.launcher.REC_STOP"

.field static final CH:Ljava/lang/String; = "rec"

.field static final DONE:Ljava/lang/String; = "id.desk.launcher.REC_DONE"

.field static final NOTIF:I = 0x4e

.field static volatile running:Z

.field private static sAudio:Ljava/lang/String;

.field private static sData:Landroid/content/Intent;

.field private static sOrient:Ljava/lang/String;

.field private static sPath:Ljava/lang/String;

.field private static sResult:I

.field private static sShake:I

.field private static sStop:Ljava/lang/String;


.field private static sShot:Ljava/lang/String; = ""

# instance fields
.field private reader:Landroid/media/ImageReader;

.field private shotW:I

.field private shotH:I

.field private shotDpi:I

.field private mp:Landroid/media/projection/MediaProjection;

.field private orientationHint:I

.field private out:Ljava/io/File;

.field private rec:Landroid/media/MediaRecorder;

.field private shakeL:Landroid/hardware/SensorEventListener;

.field private sm:Landroid/hardware/SensorManager;

.field private usedAudio:Z

.field private vd:Landroid/hardware/display/VirtualDisplay;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const/4 v0, 0x0

    sput-boolean v0, Lid/desk/launcher/ScreenRec;->running:Z

    .line 40
    const-string v0, "auto"

    sput-object v0, Lid/desk/launcher/ScreenRec;->sOrient:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lid/desk/launcher/ScreenRec;->sPath:Ljava/lang/String;

    const-string v0, "button"

    sput-object v0, Lid/desk/launcher/ScreenRec;->sStop:Ljava/lang/String;

    const-string v0, "none"

    sput-object v0, Lid/desk/launcher/ScreenRec;->sAudio:Ljava/lang/String;

    .line 41
    const/4 v0, 0x5

    sput v0, Lid/desk/launcher/ScreenRec;->sShake:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private begin()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 97
    const-string v0, "media_projection"

    invoke-virtual {p0, v0}, Lid/desk/launcher/ScreenRec;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    .line 98
    .local v0, "pm":Landroid/media/projection/MediaProjectionManager;
    sget v1, Lid/desk/launcher/ScreenRec;->sResult:I

    sget-object v2, Lid/desk/launcher/ScreenRec;->sData:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object v1

    iput-object v1, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;

    .line 99
    iget-object v1, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;

    if-eqz v1, :cond_5

    .line 100
    new-instance v1, Lid/desk/launcher/ScreenRec$1;

    invoke-direct {v1, p0}, Lid/desk/launcher/ScreenRec$1;-><init>(Lid/desk/launcher/ScreenRec;)V

    .line 101
    .local v1, "cb":Landroid/media/projection/MediaProjection$Callback;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v2, v1, v3}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 102
    :cond_0
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 103
    .local v2, "dm":Landroid/util/DisplayMetrics;
    const-string v3, "window"

    invoke-virtual {p0, v3}, Lid/desk/launcher/ScreenRec;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 104
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    and-int/lit8 v3, v3, -0x2

    .local v3, "w":I
    iget v4, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    and-int/lit8 v4, v4, -0x2

    .line 108
    .local v4, "h":I
    const-string v5, "shot"
    sget-object v6, Lid/desk/launcher/ScreenRec;->sStop:Ljava/lang/String;
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :cond_video
    iget v5, v2, Landroid/util/DisplayMetrics;->densityDpi:I
    invoke-direct {p0, v3, v4, v5}, Lid/desk/launcher/ScreenRec;->shotBegin(III)V
    return-void
    :cond_video
    const/4 v5, 0x0

    iput v5, p0, Lid/desk/launcher/ScreenRec;->orientationHint:I

    .line 109
    const-string v6, "port"

    sget-object v7, Lid/desk/launcher/ScreenRec;->sOrient:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/16 v7, 0x5a

    if-eqz v6, :cond_1

    if-le v3, v4, :cond_1

    # kanvas tetap landscape + tanda rotasi 90: video tampil tegak dan penuh (diminta pemilik)
    iput v7, p0, Lid/desk/launcher/ScreenRec;->orientationHint:I

    .line 110
    :cond_1
    const-string v6, "land"

    sget-object v8, Lid/desk/launcher/ScreenRec;->sOrient:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    if-le v4, v3, :cond_2

    # kanvas video ditukar (bukan cuma metadata rotasi)
    move v9, v3

    move v3, v4

    move v4, v9

    .line 111
    :cond_2
    sget-object v6, Lid/desk/launcher/ScreenRec;->sPath:Ljava/lang/String;

    invoke-direct {p0, v6}, Lid/desk/launcher/ScreenRec;->recDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    .line 112
    .local v6, "dir":Ljava/io/File;
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "REC_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    new-instance v9, Ljava/text/SimpleDateFormat;

    const-string v10, "yyyyMMdd_HHmmss"

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v9, v10, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v10, Ljava/util/Date;

    invoke-direct {v10}, Ljava/util/Date;-><init>()V

    invoke-virtual {v9, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".mp4"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v7, p0, Lid/desk/launcher/ScreenRec;->out:Ljava/io/File;

    .line 114
    iget v7, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-direct {p0, v3, v4, v7}, Lid/desk/launcher/ScreenRec;->startRecSafe(III)V

    :goto_0
    const-string v5, "shake"

    sget-object v7, Lid/desk/launcher/ScreenRec;->sStop:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    sget v5, Lid/desk/launcher/ScreenRec;->sShake:I

    invoke-direct {p0, v5}, Lid/desk/launcher/ScreenRec;->shakeStart(I)V

    .line 120
    :cond_3
    return-void

    .line 116

    .line 99
    .end local v1    # "cb":Landroid/media/projection/MediaProjection$Callback;
    .end local v2    # "dm":Landroid/util/DisplayMetrics;
    .end local v3    # "w":I
    .end local v4    # "h":I
    .end local v6    # "dir":Ljava/io/File;
    :cond_5
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "MediaProjection null"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private end()V
    .locals 6

    .line 190
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->shakeL:Landroid/hardware/SensorEventListener;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->sm:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lid/desk/launcher/ScreenRec;->shakeL:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 191
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->shakeL:Landroid/hardware/SensorEventListener;

    .line 192
    sget-object v1, Lid/desk/launcher/ScreenRec;->sShot:Ljava/lang/String;

    .line 194
    .local v1, "path":Ljava/lang/String;
    :try_start_1
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    if-eqz v2, :cond_1

    .line 195
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->stop()V

    .line 196
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->out:Ljava/io/File;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->out:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->out:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v2

    .line 200
    :cond_1
    goto :goto_1

    .line 198
    :catch_1
    move-exception v2

    .line 199
    .local v2, "e":Ljava/lang/Exception;
    iget-object v3, p0, Lid/desk/launcher/ScreenRec;->out:Ljava/io/File;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lid/desk/launcher/ScreenRec;->out:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 201
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_2
    :goto_1
    :try_start_2
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v2}, Landroid/media/MediaRecorder;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v2

    .line 202
    :cond_3
    :goto_2
    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    .line 203
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v2}, Landroid/hardware/display/VirtualDisplay;->release()V

    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;

    .line 204
    :cond_4
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;

    if-eqz v2, :cond_5

    :try_start_3
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;

    invoke-virtual {v2}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v2

    :goto_3
    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;

    .line 205
    :cond_5
    const/4 v2, 0x0

    sput-boolean v2, Lid/desk/launcher/ScreenRec;->running:Z

    .line 206
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6

    .line 207
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    aput-object v1, v4, v2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v5, v3, v2

    invoke-static {p0, v4, v3, v0}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 209
    :cond_6
    new-instance v0, Landroid/content/Intent;

    const-string v3, "id.desk.launcher.REC_DONE"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 210
    .local v0, "d":Landroid/content/Intent;
    invoke-virtual {p0}, Lid/desk/launcher/ScreenRec;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 211
    const-string v3, "path"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 212
    const-string v3, "audio"

    iget-boolean v4, p0, Lid/desk/launcher/ScreenRec;->usedAudio:Z

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 213
    iput-boolean v2, p0, Lid/desk/launcher/ScreenRec;->usedAudio:Z

    .line 214
    invoke-virtual {p0, v0}, Lid/desk/launcher/ScreenRec;->sendBroadcast(Landroid/content/Intent;)V

    .line 215
    return-void
.end method

.method private note()Landroid/app/Notification;
    .locals 9

    .line 78
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/desk/launcher/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 79
    .local v0, "open":Landroid/content/Intent;
    const/high16 v1, 0x4000000

    const/high16 v2, 0x8000000

    or-int/2addr v1, v2

    .line 80
    .local v1, "flags":I
    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 81
    .local v2, "pi":Landroid/app/PendingIntent;
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lid/desk/launcher/ScreenRec;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "id.desk.launcher.REC_STOP"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 82
    .local v3, "st":Landroid/content/Intent;
    const/4 v4, 0x1

    invoke-static {p0, v4, v3, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 83
    .local v5, "sp":Landroid/app/PendingIntent;
    new-instance v6, Landroid/app/Notification$Builder;

    const-string v7, "rec"

    invoke-direct {v6, p0, v7}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    .local v6, "nb":Landroid/app/Notification$Builder;
    const v7, 0x1080037

    invoke-virtual {v6, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v7

    const-string v8, "Merekam layar"

    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v7

    .line 85
    const-string v8, "Ketuk Berhenti untuk menyelesaikan rekaman"

    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v7

    .line 86
    invoke-virtual {v7, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 87
    const v7, 0x1080038

    const-string v8, "Berhenti"

    invoke-virtual {v4, v7, v8, v5}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v4

    .line 88
    invoke-virtual {v4}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v4

    .line 84
    return-object v4
.end method

.method private recDir(Ljava/lang/String;)Ljava/io/File;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;

    .line 151
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "DesktopLauncher"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 152
    .local v0, "fallback":Ljava/io/File;
    move-object v1, v0

    .line 154
    .local v1, "dir":Ljava/io/File;
    if-eqz p1, :cond_1

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 155
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 156
    .local v2, "p":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isAbsolute()Z

    move-result v3

    if-eqz v3, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    move-object v1, v3

    .line 158
    .end local v2    # "p":Ljava/io/File;
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_2

    move-object v1, v0

    .line 159
    :cond_2
    goto :goto_1

    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    move-object v1, v0

    .line 160
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_1
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 161
    :cond_3
    return-object v1
.end method

.method private shakeStart(I)V
    .locals 5
    .param p1, "sens"    # I

    .line 166
    const-string v0, "sensor"

    invoke-virtual {p0, v0}, Lid/desk/launcher/ScreenRec;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->sm:Landroid/hardware/SensorManager;

    .line 167
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->sm:Landroid/hardware/SensorManager;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    .line 168
    .local v0, "acc":Landroid/hardware/Sensor;
    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 169
    :cond_1
    const/16 v2, 0xa

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x400ccccd    # 2.2f

    mul-float/2addr v2, v3

    const/high16 v3, 0x41e00000    # 28.0f

    sub-float/2addr v3, v2

    .line 170
    .local v3, "thr":F
    new-instance v2, Lid/desk/launcher/ScreenRec$2;

    invoke-direct {v2, p0, v3}, Lid/desk/launcher/ScreenRec$2;-><init>(Lid/desk/launcher/ScreenRec;F)V

    iput-object v2, p0, Lid/desk/launcher/ScreenRec;->shakeL:Landroid/hardware/SensorEventListener;

    .line 186
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->sm:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lid/desk/launcher/ScreenRec;->shakeL:Landroid/hardware/SensorEventListener;

    invoke-virtual {v2, v4, v0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 187
    return-void
.end method

.method static start(Landroid/content/Context;ILandroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 2
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "result"    # I
    .param p2, "data"    # Landroid/content/Intent;
    .param p3, "orient"    # Ljava/lang/String;
    .param p4, "path"    # Ljava/lang/String;
    .param p5, "stop"    # Ljava/lang/String;
    .param p6, "shake"    # I
    .param p7, "audio"    # Ljava/lang/String;

    .line 51
    sget-boolean v0, Lid/desk/launcher/ScreenRec;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 52
    :cond_0
    const-string v0, ""
    sput-object v0, Lid/desk/launcher/ScreenRec;->sShot:Ljava/lang/String;
    sput p1, Lid/desk/launcher/ScreenRec;->sResult:I

    .line 53
    sput-object p2, Lid/desk/launcher/ScreenRec;->sData:Landroid/content/Intent;

    .line 54
    if-nez p3, :cond_1

    const-string v0, "auto"

    goto :goto_0

    :cond_1
    move-object v0, p3

    :goto_0
    sput-object v0, Lid/desk/launcher/ScreenRec;->sOrient:Ljava/lang/String;

    .line 55
    if-nez p4, :cond_2

    const-string v0, ""

    goto :goto_1

    :cond_2
    move-object v0, p4

    :goto_1
    sput-object v0, Lid/desk/launcher/ScreenRec;->sPath:Ljava/lang/String;

    .line 56
    if-nez p5, :cond_3

    const-string v0, "button"

    goto :goto_2

    :cond_3
    move-object v0, p5

    :goto_2
    sput-object v0, Lid/desk/launcher/ScreenRec;->sStop:Ljava/lang/String;

    .line 57
    sput p6, Lid/desk/launcher/ScreenRec;->sShake:I

    .line 58
    if-nez p7, :cond_4

    const-string v0, "none"

    goto :goto_3

    :cond_4
    move-object v0, p7

    :goto_3
    sput-object v0, Lid/desk/launcher/ScreenRec;->sAudio:Ljava/lang/String;

    .line 59
    const/4 v0, 0x1

    sput-boolean v0, Lid/desk/launcher/ScreenRec;->running:Z

    .line 60
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/desk/launcher/ScreenRec;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 61
    .local v0, "i":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 62
    return-void
.end method

.method private startRec(ZIII)V
    .locals 10
    .param p1, "withAudio"    # Z
    .param p2, "w"    # I
    .param p3, "h"    # I
    .param p4, "dpi"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    iput-object v1, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;

    .line 126
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    iput-object v1, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    .line 127
    :cond_1
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    .line 128
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    .line 129
    const/4 v0, 0x1

    if-eqz p1, :cond_2

    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v0}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 130
    :cond_2
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v1}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 131
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v2, v1}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    .line 132
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v2, p2, p3}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    .line 133
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    const/16 v3, 0x1e

    invoke-virtual {v2, v3}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    .line 134
    iget-object v2, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    mul-int v3, p2, p3

    div-int/2addr v3, v1

    const v1, 0x1e8480

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v3, 0xb71b00

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    .line 135
    if-eqz p1, :cond_3

    .line 136
    iget-object v1, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 137
    iget-object v1, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v1, v0}, Landroid/media/MediaRecorder;->setAudioChannels(I)V

    .line 138
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    const v1, 0xac44

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSamplingRate(I)V

    .line 139
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    const v1, 0x1f400

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncodingBitRate(I)V

    .line 141
    :cond_3
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    iget v1, p0, Lid/desk/launcher/ScreenRec;->orientationHint:I

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOrientationHint(I)V

    .line 142
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    iget-object v1, p0, Lid/desk/launcher/ScreenRec;->out:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V

    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V

    .line 144
    iget-object v1, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;

    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->rec:Landroid/media/MediaRecorder;

    .line 145
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v7

    .line 144
    const-string v2, "deskrec"

    const/16 v6, 0x10

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v9}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;

    .line 146

    .line 147
    iput-boolean p1, p0, Lid/desk/launcher/ScreenRec;->usedAudio:Z

    .line 148
    return-void
.end method

.method static stop(Landroid/content/Context;)V
    .locals 2
    .param p0, "c"    # Landroid/content/Context;

    .line 64
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/desk/launcher/ScreenRec;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "i"    # Landroid/content/Intent;

    .line 222
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 5

    .line 67
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 68
    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->enforceSilent(Landroid/content/Context;)V

    .line 69
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lid/desk/launcher/ScreenRec;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 70
    .local v0, "nm":Landroid/app/NotificationManager;
    nop

    .line 71
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Rekam layar"

    const/4 v3, 0x2

    const-string v4, "rec"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 73
    const/16 v1, 0x4e

    invoke-direct {p0}, Lid/desk/launcher/ScreenRec;->note()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lid/desk/launcher/ScreenRec;->startForeground(ILandroid/app/Notification;)V

    .line 74
    :try_start_0
    invoke-direct {p0}, Lid/desk/launcher/ScreenRec;->begin()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Rekam gagal: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lid/desk/launcher/ScreenRec;->stopSelf()V

    .line 75
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 218
    invoke-direct {p0}, Lid/desk/launcher/ScreenRec;->end()V

    .line 219
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 220
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3
    .param p1, "i"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "id"    # I

    .line 92
    const/4 v0, 0x2

    if-eqz p1, :cond_0

    const-string v1, "id.desk.launcher.REC_STOP"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lid/desk/launcher/ScreenRec;->stopSelf()V

    return v0

    .line 93
    :cond_0
    return v0
.end method

.method private later(J)V
    .locals 2
    new-instance v0, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method private shotBegin(III)V
    .locals 2
    iput p1, p0, Lid/desk/launcher/ScreenRec;->shotW:I
    iput p2, p0, Lid/desk/launcher/ScreenRec;->shotH:I
    iput p3, p0, Lid/desk/launcher/ScreenRec;->shotDpi:I
    const-wide/16 v0, 0x2bc
    invoke-direct {p0, v0, v1}, Lid/desk/launcher/ScreenRec;->later(J)V
    return-void
.end method

.method public run()V
    .locals 12
    :try_start
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;
    if-eqz v0, :stop
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->reader:Landroid/media/ImageReader;
    if-nez v0, :grab

    iget v2, p0, Lid/desk/launcher/ScreenRec;->shotW:I
    iget v3, p0, Lid/desk/launcher/ScreenRec;->shotH:I
    const/4 v0, 0x1
    const/4 v1, 0x2
    invoke-static {v2, v3, v0, v1}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;
    move-result-object v0
    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->reader:Landroid/media/ImageReader;
    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;
    move-result-object v6
    iget v4, p0, Lid/desk/launcher/ScreenRec;->shotDpi:I
    iget-object v0, p0, Lid/desk/launcher/ScreenRec;->mp:Landroid/media/projection/MediaProjection;
    const-string v1, "shot"
    const/16 v5, 0x10
    const/4 v7, 0x0
    const/4 v8, 0x0
    invoke-virtual/range {v0 .. v8}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;
    move-result-object v0
    iput-object v0, p0, Lid/desk/launcher/ScreenRec;->vd:Landroid/hardware/display/VirtualDisplay;
    const-wide/16 v0, 0x2bc
    invoke-direct {p0, v0, v1}, Lid/desk/launcher/ScreenRec;->later(J)V
    return-void

    :grab
    invoke-virtual {v0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;
    move-result-object v9
    if-eqz v9, :stop
    invoke-virtual {v9}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;
    move-result-object v0
    const/4 v1, 0x0
    aget-object v0, v0, v1
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getRowStride()I
    move-result v1
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getPixelStride()I
    move-result v2
    div-int/2addr v1, v2
    iget v2, p0, Lid/desk/launcher/ScreenRec;->shotH:I
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v10
    invoke-virtual {v0}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-virtual {v10, v0}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V
    invoke-virtual {v9}, Landroid/media/Image;->close()V

    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V
    iget v3, p0, Lid/desk/launcher/ScreenRec;->shotW:I
    iget v4, p0, Lid/desk/launcher/ScreenRec;->shotH:I
    sget-object v0, Lid/desk/launcher/ScreenRec;->sOrient:Ljava/lang/String;
    const-string v1, "land"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :chk_port
    if-le v4, v3, :crop
    goto :rotate
    :chk_port
    const-string v1, "port"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :crop
    if-le v3, v4, :crop
    :rotate
    const/high16 v0, 0x42b40000
    invoke-virtual {v5, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    :crop
    move-object v0, v10
    const/4 v1, 0x0
    const/4 v2, 0x0
    const/4 v6, 0x1
    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object v10

    sget-object v0, Lid/desk/launcher/ScreenRec;->sPath:Ljava/lang/String;
    invoke-direct {p0, v0}, Lid/desk/launcher/ScreenRec;->recDir(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "SS_"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v2, ".png"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/io/File;
    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v1, 0x64
    invoke-virtual {v10, v0, v1, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lid/desk/launcher/ScreenRec;->sShot:Ljava/lang/String;
    :try_end
    .catchall {:try_start .. :try_end} :fail

    :stop
    invoke-virtual {p0}, Lid/desk/launcher/ScreenRec;->stopSelf()V
    return-void

    :fail
    move-exception v0
    invoke-virtual {p0}, Lid/desk/launcher/ScreenRec;->stopSelf()V
    return-void
.end method

# Coba resolusi layar penuh, lalu dikecilkan (1920, 1280) kalau encoder menolak. Ukuran kelipatan 16.
.method private startRecSafe(III)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0
    const/4 v7, 0x0
    const/16 v1, 0x2710

    :size
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I
    move-result v2
    move v3, p1
    move v4, p2
    if-le v2, v1, :fit
    mul-int/2addr v3, v1
    div-int/2addr v3, v2
    mul-int/2addr v4, v1
    div-int/2addr v4, v2
    :fit
    and-int/lit8 v3, v3, -0x10
    and-int/lit8 v4, v4, -0x10

    const-string v5, "mic"
    sget-object v6, Lid/desk/launcher/ScreenRec;->sAudio:Ljava/lang/String;
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5

    :attempt
    :try_start
    invoke-direct {p0, v5, v3, v4, p3}, Lid/desk/launcher/ScreenRec;->startRec(ZIII)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :failed
    return-void

    :failed
    move-exception v0
    if-eqz v5, :smaller
    const/4 v5, 0x0
    goto :attempt

    :smaller
    add-int/lit8 v7, v7, 0x1
    const/16 v1, 0x780
    const/4 v2, 0x1
    if-eq v7, v2, :size
    const/16 v1, 0x500
    const/4 v2, 0x2
    if-eq v7, v2, :size
    throw v0
.end method
