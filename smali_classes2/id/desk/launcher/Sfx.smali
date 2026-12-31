.class final Lid/desk/launcher/Sfx;
.super Ljava/lang/Object;
.source "Sfx.java"


# static fields
.field static final NAMES:[Ljava/lang/String;

.field private static final ids:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static pool:Landroid/media/SoundPool;

.field private static final ready:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "message"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "message-new-instant"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "dialog-warning"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "dialog-information"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "complete"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "trash-empty"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "device-added"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "device-removed"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "audio-volume-change"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "service-login"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "service-logout"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "bell"

    aput-object v2, v0, v1

    sput-object v0, Lid/desk/launcher/Sfx;->NAMES:[Ljava/lang/String;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lid/desk/launcher/Sfx;->ids:Ljava/util/Map;

    .line 30
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lid/desk/launcher/Sfx;->ready:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Set;
    .locals 1

    .line 21
    sget-object v0, Lid/desk/launcher/Sfx;->ready:Ljava/util/Set;

    return-object v0
.end method

.method static declared-synchronized init(Landroid/content/Context;)V
    .locals 6
    .param p0, "c"    # Landroid/content/Context;

    const-class v0, Lid/desk/launcher/Sfx;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 35
    :cond_0
    :try_start_1
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 36
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    .line 37
    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 38
    .local v1, "aa":Landroid/media/AudioAttributes;
    new-instance v3, Landroid/media/SoundPool$Builder;

    invoke-direct {v3}, Landroid/media/SoundPool$Builder;-><init>()V

    invoke-virtual {v3, v2}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v2

    sput-object v2, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;

    .line 39
    sget-object v2, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;

    new-instance v3, Lid/desk/launcher/Sfx$1;

    invoke-direct {v3}, Lid/desk/launcher/Sfx$1;-><init>()V

    invoke-virtual {v2, v3}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    .line 44
    sget-object v2, Lid/desk/launcher/Sfx;->NAMES:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .local v5, "n":Ljava/lang/String;
    invoke-static {p0, v5}, Lid/desk/launcher/Sfx;->load(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v5    # "n":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 45
    .end local v1    # "aa":Landroid/media/AudioAttributes;
    :cond_1
    goto :goto_1

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    const/4 v2, 0x0

    :try_start_2
    sput-object v2, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 46
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    monitor-exit v0

    return-void

    .line 32
    .end local p0    # "c":Landroid/content/Context;
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static load(Landroid/content/Context;Ljava/lang/String;)V
    .locals 9
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "n"    # Ljava/lang/String;

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "snd/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".ogg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 51
    .local v0, "asset":Ljava/lang/String;
    const/4 v2, 0x1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v3

    .line 52
    .local v3, "afd":Landroid/content/res/AssetFileDescriptor;
    sget-object v4, Lid/desk/launcher/Sfx;->ids:Ljava/util/Map;

    sget-object v5, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;

    invoke-virtual {v5, v3, v2}, Landroid/media/SoundPool;->load(Landroid/content/res/AssetFileDescriptor;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, p1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    invoke-virtual {v3}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 67
    .end local v3    # "afd":Landroid/content/res/AssetFileDescriptor;
    goto :goto_1

    .line 54
    :catch_0
    move-exception v3

    .line 57
    .local v3, "e":Ljava/lang/Exception;
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "sfx_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v5, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v4

    .line 58
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    .line 59
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 60
    .local v4, "in":Ljava/io/InputStream;
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 61
    .local v5, "out":Ljava/io/FileOutputStream;
    const/16 v6, 0x2000

    new-array v6, v6, [B

    .line 62
    .local v6, "b":[B
    :goto_0
    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    move v8, v7

    .local v8, "r":I
    if-lez v7, :cond_0

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 65
    .end local v4    # "in":Ljava/io/InputStream;
    .end local v5    # "out":Ljava/io/FileOutputStream;
    .end local v6    # "b":[B
    .end local v8    # "r":I
    :cond_1
    sget-object v4, Lid/desk/launcher/Sfx;->ids:Ljava/util/Map;

    sget-object v5, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v2}, Landroid/media/SoundPool;->load(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 66
    nop

    .end local v1    # "f":Ljava/io/File;
    goto :goto_1

    :catch_1
    move-exception v1

    .line 68
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method

.method static declared-synchronized play(Landroid/content/Context;Ljava/lang/String;F)V
    .locals 10
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "vol"    # F

    const-class v0, Lid/desk/launcher/Sfx;

    monitor-enter v0

    .line 72
    :try_start_0
    sget-object v1, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;

    if-nez v1, :cond_0

    invoke-static {p0}, Lid/desk/launcher/Sfx;->init(Landroid/content/Context;)V

    .line 73
    :cond_0
    sget-object v1, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    cmpg-float v1, p2, v1

    if-gtz v1, :cond_1

    goto :goto_1

    .line 74
    :cond_1
    sget-object v1, Lid/desk/launcher/Sfx;->ids:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 75
    .local v1, "id":Ljava/lang/Integer;
    if-eqz v1, :cond_3

    sget-object v2, Lid/desk/launcher/Sfx;->ready:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 76
    :cond_2
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 77
    .local v5, "v":F
    sget-object v3, Lid/desk/launcher/Sfx;->pool:Landroid/media/SoundPool;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    move v6, v5

    invoke-virtual/range {v3 .. v9}, Landroid/media/SoundPool;->play(IFFIIF)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    monitor-exit v0

    return-void

    .line 75
    .end local v5    # "v":F
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    .line 73
    .end local v1    # "id":Ljava/lang/Integer;
    :cond_4
    :goto_1
    monitor-exit v0

    return-void

    .line 71
    .end local p0    # "c":Landroid/content/Context;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "vol":F
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
