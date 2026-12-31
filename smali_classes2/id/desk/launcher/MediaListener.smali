.class public Lid/desk/launcher/MediaListener;
.super Landroid/service/notification/NotificationListenerService;
.source "MediaListener.java"


# static fields
.field static volatile inst:Lid/desk/launcher/MediaListener;

.field static volatile playing:Z

.field private static lastTry:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    return-void
.end method

.method static sync()V
    .locals 15

    .line 26
    sget-object v0, Lid/desk/launcher/MediaListener;->inst:Lid/desk/launcher/MediaListener;

    .line 27
    .local v0, "s":Lid/desk/launcher/MediaListener;
    if-nez v0, :cond_0

    return-void

    .line 29
    :cond_0
    :try_start_0
    const-string v1, "media_session"

    invoke-virtual {v0, v1}, Lid/desk/launcher/MediaListener;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaSessionManager;

    .line 30
    .local v1, "mm":Landroid/media/session/MediaSessionManager;
    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lid/desk/launcher/MediaListener;

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v2

    .line 31
    .local v2, "l":Ljava/util/List;, "Ljava/util/List<Landroid/media/session/MediaController;>;"
    const/4 v3, 0x0

    .line 32
    .local v3, "best":Landroid/media/session/MediaController;
    const/4 v4, 0x0

    .line 33
    .local v4, "bestPlay":Z
    const/4 v5, -0x1

    .line 34
    .local v5, "bestScore":I
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/session/MediaController;

    .line 35
    .local v7, "c":Landroid/media/session/MediaController;
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v8

    .line 36
    .local v8, "st":Landroid/media/session/PlaybackState;
    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v8, :cond_2

    invoke-virtual {v8}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    const/4 v12, 0x3

    if-eq v11, v12, :cond_1

    invoke-virtual {v8}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11

    const/4 v12, 0x6

    if-ne v11, v12, :cond_2

    :cond_1
    move v11, v9

    goto :goto_1

    :cond_2
    move v11, v10

    .line 37
    .local v11, "pl":Z
    :goto_1
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v12

    .line 38
    .local v12, "md":Landroid/media/MediaMetadata;
    if-eqz v11, :cond_3

    const/4 v13, 0x2

    goto :goto_2

    :cond_3
    move v13, v10

    :goto_2
    if-eqz v12, :cond_4

    const-string v14, "android.media.metadata.TITLE"

    invoke-virtual {v12, v14}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v14

    if-eqz v14, :cond_4

    goto :goto_3

    :cond_4
    move v9, v10

    :goto_3
    add-int/2addr v13, v9

    .line 39
    .local v13, "sc":I
    if-le v13, v5, :cond_5

    move v5, v13

    move-object v3, v7

    move v4, v11

    .line 40
    .end local v7    # "c":Landroid/media/session/MediaController;
    .end local v8    # "st":Landroid/media/session/PlaybackState;
    .end local v11    # "pl":Z
    .end local v12    # "md":Landroid/media/MediaMetadata;
    .end local v13    # "sc":I
    :cond_5
    goto :goto_0

    .line 41
    :cond_6
    if-nez v3, :cond_7

    const/4 v6, 0x0

    goto :goto_4

    :cond_7
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v6

    :goto_4
    sput-object v6, Lid/desk/launcher/NotifAccess;->mediaToken:Landroid/media/session/MediaSession$Token;

    .line 42
    sput-boolean v4, Lid/desk/launcher/MediaListener;->playing:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "mm":Landroid/media/session/MediaSessionManager;
    .end local v2    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/media/session/MediaController;>;"
    .end local v3    # "best":Landroid/media/session/MediaController;
    .end local v4    # "bestPlay":Z
    .end local v5    # "bestScore":I
    goto :goto_5

    .line 43
    :catch_0
    move-exception v1

    :goto_5
    nop

    .line 44
    return-void
.end method


# virtual methods
.method public onListenerConnected()V
    .locals 0

    .line 19
    sput-object p0, Lid/desk/launcher/MediaListener;->inst:Lid/desk/launcher/MediaListener;

    invoke-static {}, Lid/desk/launcher/MediaListener;->sync()V

    return-void
.end method

.method public onListenerDisconnected()V
    .locals 1

    .line 20
    sget-object v0, Lid/desk/launcher/MediaListener;->inst:Lid/desk/launcher/MediaListener;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lid/desk/launcher/MediaListener;->inst:Lid/desk/launcher/MediaListener;

    :cond_0
    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .locals 0
    .param p1, "sbn"    # Landroid/service/notification/StatusBarNotification;

    .line 21
    invoke-static {}, Lid/desk/launcher/MediaListener;->sync()V

    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .locals 0
    .param p1, "sbn"    # Landroid/service/notification/StatusBarNotification;

    .line 22
    invoke-static {}, Lid/desk/launcher/MediaListener;->sync()V

    return-void
.end method

# Setelah APK di-update, Android sering tidak menyambungkan lagi listener walau izinnya masih aktif.
.method static ensure(Landroid/content/Context;)V
    .locals 7

    :try_start
    sget-object v0, Lid/desk/launcher/MediaListener;->inst:Lid/desk/launcher/MediaListener;
    if-nez v0, :done

    # paling sering tiap 30 detik
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    sget-wide v2, Lid/desk/launcher/MediaListener;->lastTry:J
    const-wide/16 v4, 0x0
    cmp-long v6, v2, v4
    if-eqz v6, :go
    sub-long v2, v0, v2
    const-wide/16 v4, 0x7530
    cmp-long v6, v2, v4
    if-ltz v6, :done

    :go
    sput-wide v0, Lid/desk/launcher/MediaListener;->lastTry:J
    new-instance v0, Landroid/content/ComponentName;
    const-class v1, Lid/desk/launcher/MediaListener;
    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    const/4 v2, 0x2
    const/4 v3, 0x1
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    invoke-virtual {v1, v0, v3, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    invoke-static {v0}, Landroid/service/notification/NotificationListenerService;->requestRebind(Landroid/content/ComponentName;)V
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :done

    :done
    return-void
.end method
