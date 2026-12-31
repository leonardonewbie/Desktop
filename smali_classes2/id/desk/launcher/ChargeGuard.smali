.class public Lid/desk/launcher/ChargeGuard;
.super Landroid/app/Service;
.source "ChargeGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/desk/launcher/ChargeGuard$Boot;
    }
.end annotation


# static fields
.field static final CH:Ljava/lang/String; = "guard"

.field static final PREFS:Ljava/lang/String; = "guard"


# instance fields
.field private am:Landroid/media/AudioManager;

.field private lock:Landroid/os/PowerManager$WakeLock;

.field private oldVol:I

.field private player:Landroid/media/MediaPlayer;

.field private ringing:Z

.field private final rx:Landroid/content/BroadcastReceiver;

.field private vib:Landroid/os/Vibrator;

.field private voice:Landroid/media/MediaPlayer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 36
    const/4 v0, -0x1

    iput v0, p0, Lid/desk/launcher/ChargeGuard;->oldVol:I

    .line 37
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/ChargeGuard;->ringing:Z

    .line 52
    new-instance v0, Lid/desk/launcher/ChargeGuard$1;

    invoke-direct {v0, p0}, Lid/desk/launcher/ChargeGuard$1;-><init>(Lid/desk/launcher/ChargeGuard;)V

    iput-object v0, p0, Lid/desk/launcher/ChargeGuard;->rx:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lid/desk/launcher/ChargeGuard;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/ChargeGuard;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 29
    invoke-direct {p0, p1}, Lid/desk/launcher/ChargeGuard;->check(Landroid/content/Intent;)V

    return-void
.end method

.method private check(Landroid/content/Intent;)V
    .locals 7
    .param p1, "b"    # Landroid/content/Intent;

    .line 87
    if-nez p1, :cond_0

    return-void

    .line 88
    :cond_0
    const-string v0, "level"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/16 v2, 0x64

    mul-int/2addr v0, v2

    const-string v3, "scale"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr v0, v2

    .line 89
    .local v0, "level":I
    const-string v2, "plugged"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_1

    move v1, v3

    .line 90
    .local v1, "plugged":Z
    :cond_1
    invoke-static {p0}, Lid/desk/launcher/ChargeGuard;->limit(Landroid/content/Context;)I

    move-result v2

    .line 92
    .local v2, "lim":I
    if-eqz v1, :cond_2

    if-lt v0, v2, :cond_2

    invoke-direct {p0, v0}, Lid/desk/launcher/ChargeGuard;->ring(I)V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lid/desk/launcher/ChargeGuard;->quiet()V

    .line 93
    :goto_0
    const-string v3, "notification"

    invoke-virtual {p0, v3}, Lid/desk/launcher/ChargeGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/NotificationManager;

    .line 94
    .local v3, "nm":Landroid/app/NotificationManager;
    iget-boolean v4, p0, Lid/desk/launcher/ChargeGuard;->ringing:Z

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Baterai "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "% \u2014 cabut charger!"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    .line 95
    :cond_3
    const-string v4, "%)"

    new-instance v5, Ljava/lang/StringBuilder;

    if-eqz v1, :cond_4

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Mengisi "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "% (alarm di "

    goto :goto_1

    :cond_4
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Memantau baterai (batas "

    :goto_1
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 94
    :goto_2
    invoke-direct {p0, v4}, Lid/desk/launcher/ChargeGuard;->note(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v4

    const/16 v5, 0x4d

    invoke-virtual {v3, v5, v4}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 96
    return-void
.end method

.method static enabled(Landroid/content/Context;)Z
    .locals 3
    .param p0, "c"    # Landroid/content/Context;

    .line 49
    const-string v0, "guard"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "on"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method static limit(Landroid/content/Context;)I
    .locals 3
    .param p0, "c"    # Landroid/content/Context;

    .line 50
    const-string v0, "guard"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "limit"

    const/16 v2, 0x55

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private note(Ljava/lang/String;)Landroid/app/Notification;
    .locals 5
    .param p1, "text"    # Ljava/lang/String;

    .line 78
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/desk/launcher/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 79
    .local v0, "open":Landroid/content/Intent;
    nop

    .line 80
    const/high16 v1, 0x4000000

    const/high16 v2, 0x8000000

    or-int/2addr v1, v2

    .line 79
    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 81
    .local v1, "pi":Landroid/app/PendingIntent;
    new-instance v2, Landroid/app/Notification$Builder;

    const-string v3, "guard"

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 82
    .local v2, "nb":Landroid/app/Notification$Builder;
    const v3, 0x108001e

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v4, "Pengaman charger"

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 83
    invoke-virtual {v3, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v3

    .line 82
    return-object v3
.end method

.method private quiet()V
    .locals 4

    invoke-direct {p0}, Lid/desk/launcher/ChargeGuard;->stopVoice()V

    .line 130
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 131
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 132
    :goto_0
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 133
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    .line 135
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->vib:Landroid/os/Vibrator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->vib:Landroid/os/Vibrator;

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V

    .line 136
    :cond_1
    iget-boolean v0, p0, Lid/desk/launcher/ChargeGuard;->ringing:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget v0, p0, Lid/desk/launcher/ChargeGuard;->oldVol:I

    if-ltz v0, :cond_2

    .line 137
    :try_start_1
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->am:Landroid/media/AudioManager;

    iget v2, p0, Lid/desk/launcher/ChargeGuard;->oldVol:I

    const/4 v3, 0x4

    invoke-virtual {v0, v3, v2, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 139
    :cond_2
    :goto_1
    const/4 v0, -0x1

    iput v0, p0, Lid/desk/launcher/ChargeGuard;->oldVol:I

    .line 140
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->lock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->lock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->lock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 141
    :cond_3
    iput-boolean v1, p0, Lid/desk/launcher/ChargeGuard;->ringing:Z

    .line 142
    return-void
.end method

.method private ring(I)V
    .locals 6
    .param p1, "level"    # I

    .line 99
    iget-boolean v0, p0, Lid/desk/launcher/ChargeGuard;->ringing:Z

    if-eqz v0, :cond_0

    return-void

    .line 100
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/ChargeGuard;->ringing:Z

    .line 102
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lid/desk/launcher/ChargeGuard;->lock:Landroid/os/PowerManager$WakeLock;

    if-nez v2, :cond_1

    .line 103
    const-string v2, "power"

    invoke-virtual {p0, v2}, Lid/desk/launcher/ChargeGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    const-string v3, "desk:guard"

    invoke-virtual {v2, v0, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    iput-object v2, p0, Lid/desk/launcher/ChargeGuard;->lock:Landroid/os/PowerManager$WakeLock;

    .line 105
    :cond_1
    iget-object v2, p0, Lid/desk/launcher/ChargeGuard;->lock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lid/desk/launcher/ChargeGuard;->lock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v3, 0x1499700

    invoke-virtual {v2, v3, v4}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 107
    :cond_2
    iget-object v2, p0, Lid/desk/launcher/ChargeGuard;->am:Landroid/media/AudioManager;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    iput v2, p0, Lid/desk/launcher/ChargeGuard;->oldVol:I

    .line 108
    iget-object v2, p0, Lid/desk/launcher/ChargeGuard;->am:Landroid/media/AudioManager;

    iget-object v4, p0, Lid/desk/launcher/ChargeGuard;->am:Landroid/media/AudioManager;

    invoke-virtual {v4, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    invoke-virtual {v2, v3, v4, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 109
    invoke-static {v3}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v2

    .line 110
    .local v2, "u":Landroid/net/Uri;
    if-nez v2, :cond_3

    invoke-static {v0}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v4

    move-object v2, v4

    .line 111
    :cond_3
    new-instance v4, Landroid/media/MediaPlayer;

    invoke-direct {v4}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v4, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    .line 112
    iget-object v4, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    new-instance v5, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v5}, Landroid/media/AudioAttributes$Builder;-><init>()V

    invoke-virtual {v5, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v5

    .line 113
    invoke-virtual {v5, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v3

    .line 112
    invoke-virtual {v4, v3}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 114
    iget-object v3, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3, p0, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 115
    iget-object v3, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 116
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 117
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;

    invoke-direct {p0}, Lid/desk/launcher/ChargeGuard;->startAlarm()V

    .line 118
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->vib:Landroid/os/Vibrator;

    if-eqz v0, :cond_4

    .line 119
    const/4 v0, 0x3

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    .line 120
    .local v0, "pat":[J
    iget-object v3, p0, Lid/desk/launcher/ChargeGuard;->vib:Landroid/os/Vibrator;

    invoke-static {v0, v1}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    .end local v0    # "pat":[J
    .end local v2    # "u":Landroid/net/Uri;
    :cond_4
    goto :goto_0

    .line 122
    :catch_0
    move-exception v0

    .line 124
    .local v0, "e":Ljava/lang/Exception;
    iput-boolean v1, p0, Lid/desk/launcher/ChargeGuard;->ringing:Z

    .line 125
    invoke-direct {p0}, Lid/desk/launcher/ChargeGuard;->quiet()V

    .line 127
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void

    :array_0
    .array-data 8
        0x0
        0x320
        0x190
    .end array-data
.end method

.method static sync(Landroid/content/Context;)V
    .locals 2
    .param p0, "c"    # Landroid/content/Context;

    .line 41
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lid/desk/launcher/ChargeGuard;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 42
    .local v0, "i":Landroid/content/Intent;
    invoke-static {p0}, Lid/desk/launcher/ChargeGuard;->enabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 43
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 47
    :goto_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "i"    # Landroid/content/Intent;

    .line 150
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 5

    .line 57
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 58
    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->enforceSilent(Landroid/content/Context;)V

    .line 59
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lid/desk/launcher/ChargeGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lid/desk/launcher/ChargeGuard;->am:Landroid/media/AudioManager;

    .line 60
    const-string v0, "vibrator"

    invoke-virtual {p0, v0}, Lid/desk/launcher/ChargeGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Lid/desk/launcher/ChargeGuard;->vib:Landroid/os/Vibrator;

    .line 61
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lid/desk/launcher/ChargeGuard;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 62
    .local v0, "nm":Landroid/app/NotificationManager;
    nop

    .line 63
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Pengaman charger"

    const/4 v3, 0x2

    const-string v4, "guard"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Memantau baterai saat dicas (batas "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lid/desk/launcher/ChargeGuard;->limit(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lid/desk/launcher/ChargeGuard;->note(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v1

    const/16 v2, 0x4d

    invoke-virtual {p0, v2, v1}, Lid/desk/launcher/ChargeGuard;->startForeground(ILandroid/app/Notification;)V

    .line 66
    iget-object v1, p0, Lid/desk/launcher/ChargeGuard;->rx:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v2}, Lid/desk/launcher/ChargeGuard;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 68
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lid/desk/launcher/ChargeGuard;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    invoke-direct {p0, v1}, Lid/desk/launcher/ChargeGuard;->check(Landroid/content/Intent;)V

    .line 69
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 145
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->rx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lid/desk/launcher/ChargeGuard;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 146
    :goto_0
    invoke-direct {p0}, Lid/desk/launcher/ChargeGuard;->quiet()V

    .line 147
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 148
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2
    .param p1, "i"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "id"    # I

    .line 73
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lid/desk/launcher/ChargeGuard;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/ChargeGuard;->check(Landroid/content/Intent;)V

    .line 74
    const/4 v0, 0x1

    return v0
.end method

# Suara orang (limit.wav) sekali, lalu nada alarm (player) otomatis menyambung. Gagal = langsung nada.
.method private startAlarm()V
    .locals 7

    :try_start
    new-instance v0, Ljava/io/File;
    invoke-virtual {p0}, Lid/desk/launcher/ChargeGuard;->getCacheDir()Ljava/io/File;
    move-result-object v1
    const-string v2, "guard_voice.wav"
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lid/desk/launcher/ChargeGuard;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v2, "suara_orang/limit.wav"
    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Ljava/io/FileOutputStream;
    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v3, 0x4000
    new-array v3, v3, [B
    :loop
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I
    move-result v4
    if-lez v4, :copied
    const/4 v5, 0x0
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V
    goto :loop
    :copied
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    new-instance v1, Landroid/media/MediaPlayer;
    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V
    iput-object v1, p0, Lid/desk/launcher/ChargeGuard;->voice:Landroid/media/MediaPlayer;

    new-instance v2, Landroid/media/AudioAttributes$Builder;
    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V
    const/4 v3, 0x4
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;
    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setNextMediaPlayer(Landroid/media/MediaPlayer;)V
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :fail
    return-void

    :fail
    move-exception v0
    invoke-direct {p0}, Lid/desk/launcher/ChargeGuard;->stopVoice()V
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->player:Landroid/media/MediaPlayer;
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    return-void
.end method

.method private stopVoice()V
    .locals 2

    iget-object v0, p0, Lid/desk/launcher/ChargeGuard;->voice:Landroid/media/MediaPlayer;
    if-eqz v0, :done
    :try_start
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :clear
    :clear
    const/4 v1, 0x0
    iput-object v1, p0, Lid/desk/launcher/ChargeGuard;->voice:Landroid/media/MediaPlayer;
    :done
    return-void
.end method
