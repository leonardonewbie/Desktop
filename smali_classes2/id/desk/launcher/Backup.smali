.class final Lid/desk/launcher/Backup;
.super Ljava/lang/Object;
.source "Backup.java"


# static fields
.field static final APP:Ljava/lang/String; = "id.desk.launcher"

.field private static final DIRS:[Ljava/lang/String;

.field static final FORMAT:I = 0x1

.field private static final KEYS:[Ljava/lang/String;

.field private static final MAX_ENTRIES:I = 0x40

.field private static final MAX_PREF:I = 0x100000

.field private static final MAX_TOTAL:J = 0x60000000L

.field private static final PATH_KEYS:[Ljava/lang/String;

.field private static final PROFILE_KEYS:[Ljava/lang/String;

.field private static final SAFETY:Ljava/lang/String; = "Sebelum_restore_"


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 54
    const/16 v0, 0x3d

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "accent"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "animScale"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "autos"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "barleft"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const/4 v1, 0x4

    const-string v6, "barH"

    aput-object v6, v0, v1

    const/4 v1, 0x5

    const-string v6, "barIcon"

    aput-object v6, v0, v1

    const/4 v1, 0x6

    const-string v6, "barGap"

    aput-object v6, v0, v1

    const/4 v1, 0x7

    const-string v6, "bright"

    aput-object v6, v0, v1

    const/16 v1, 0x8

    const-string v6, "cachespeed"

    aput-object v6, v0, v1

    const/16 v1, 0x9

    const-string v6, "clipOn"

    aput-object v6, v0, v1

    const/16 v1, 0xa

    const-string v6, "compact"

    aput-object v6, v0, v1

    const/16 v1, 0xb

    const-string v6, "curOn"

    aput-object v6, v0, v1

    const/16 v1, 0xc

    const-string v6, "curOther"

    aput-object v6, v0, v1

    const/16 v1, 0xd

    const-string v6, "curSz"

    aput-object v6, v0, v1

    const/16 v1, 0xe

    const-string v6, "dark"

    aput-object v6, v0, v1

    const/16 v1, 0xf

    const-string v6, "gameApps"

    aput-object v6, v0, v1

    const/16 v1, 0x10

    const-string v6, "gameAuto"

    aput-object v6, v0, v1

    const/16 v1, 0x11

    const-string v6, "datefmt"

    aput-object v6, v0, v1

    const/16 v1, 0x12

    const-string v6, "deskTrash"

    aput-object v6, v0, v1

    const/16 v1, 0x13

    const-string v6, "dwidgets"

    aput-object v6, v0, v1

    const/16 v1, 0x14

    const-string v6, "glass"

    aput-object v6, v0, v1

    const/16 v1, 0x15

    const-string v6, "iconPos"

    aput-object v6, v0, v1

    const/16 v1, 0x16

    const-string v6, "idleOn"

    aput-object v6, v0, v1

    const/16 v1, 0x17

    const-string v6, "idleSec"

    aput-object v6, v0, v1

    const/16 v1, 0x18

    const-string v6, "idleSkipCharge"

    aput-object v6, v0, v1

    const/16 v1, 0x19

    const-string v6, "isz"

    aput-object v6, v0, v1

    const/16 v1, 0x1a

    const-string v6, "lang"

    aput-object v6, v0, v1

    const/16 v1, 0x1b

    const-string v6, "listView"

    aput-object v6, v0, v1

    const/16 v1, 0x1c

    const-string v6, "lockFont"

    aput-object v6, v0, v1

    const/16 v1, 0x1d

    const-string v6, "lockMedia"

    aput-object v6, v0, v1

    const/16 v1, 0x1e

    const-string v7, "lockMode"

    aput-object v7, v0, v1

    const/16 v1, 0x1f

    const-string v7, "lockOn"

    aput-object v7, v0, v1

    const/16 v1, 0x20

    const-string v7, "media"

    aput-object v7, v0, v1

    const/16 v1, 0x21

    const-string v8, "mvList"

    aput-object v8, v0, v1

    const/16 v1, 0x22

    const-string v8, "mvRep"

    aput-object v8, v0, v1

    const/16 v1, 0x23

    const-string v8, "mvShuf"

    aput-object v8, v0, v1

    const/16 v1, 0x24

    const-string v8, "mvSlide"

    aput-object v8, v0, v1

    const/16 v1, 0x25

    const-string v8, "mvSpeed"

    aput-object v8, v0, v1

    const/16 v1, 0x26

    const-string v8, "mvSubs"

    aput-object v8, v0, v1

    const/16 v1, 0x27

    const-string v8, "mvVol"

    aput-object v8, v0, v1

    const/16 v1, 0x28

    const-string v8, "viz"

    aput-object v8, v0, v1

    const/16 v1, 0x29

    const-string v8, "nSilent"

    aput-object v8, v0, v1

    const/16 v1, 0x2a

    const-string v8, "petchat"

    aput-object v8, v0, v1

    const/16 v1, 0x2b

    const-string v8, "pets"

    aput-object v8, v0, v1

    const/16 v1, 0x2c

    const-string v8, "pins"

    aput-object v8, v0, v1

    const/16 v1, 0x2d

    const-string v8, "portrait"

    aput-object v8, v0, v1

    const/16 v1, 0x2e

    const-string v8, "recentHide"

    aput-object v8, v0, v1

    const/16 v1, 0x2f

    const-string v8, "sfx"

    aput-object v8, v0, v1

    const/16 v1, 0x30

    const-string v8, "shortcuts"

    aput-object v8, v0, v1

    const/16 v1, 0x31

    const-string v8, "spaces"

    aput-object v8, v0, v1

    const/16 v1, 0x32

    const-string v8, "sysMode"

    aput-object v8, v0, v1

    const/16 v1, 0x33

    const-string v8, "termFont"

    aput-object v8, v0, v1

    const/16 v1, 0x34

    const-string v8, "termPref"

    aput-object v8, v0, v1

    const/16 v1, 0x35

    const-string v8, "time12"

    aput-object v8, v0, v1

    const/16 v1, 0x36

    const-string v8, "ufont"

    aput-object v8, v0, v1

    const/16 v1, 0x37

    const-string v8, "voice"

    aput-object v8, v0, v1

    const/16 v1, 0x38

    const-string v8, "wall"

    aput-object v8, v0, v1

    const/16 v1, 0x39

    const-string v9, "webapps"

    aput-object v9, v0, v1

    const/16 v1, 0x3a

    const-string v9, "xHidden"

    aput-object v9, v0, v1

    const/16 v1, 0x3b

    const-string v9, "xRev"

    aput-object v9, v0, v1

    const/16 v1, 0x3c

    const-string v9, "xSort"

    aput-object v9, v0, v1

    sput-object v0, Lid/desk/launcher/Backup;->KEYS:[Ljava/lang/String;

    .line 60
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "uname"

    aput-object v1, v0, v2

    const-string v1, "avatar"

    aput-object v1, v0, v3

    sput-object v0, Lid/desk/launcher/Backup;->PROFILE_KEYS:[Ljava/lang/String;

    .line 61
    new-array v0, v4, [Ljava/lang/String;

    aput-object v7, v0, v2

    aput-object v6, v0, v3

    sput-object v0, Lid/desk/launcher/Backup;->PATH_KEYS:[Ljava/lang/String;

    .line 62
    new-array v0, v5, [Ljava/lang/String;

    aput-object v8, v0, v2

    const-string v1, "lockwall"

    aput-object v1, v0, v3

    const-string v1, "font"

    aput-object v1, v0, v4

    sput-object v0, Lid/desk/launcher/Backup;->DIRS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static absPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "json"    # Ljava/lang/String;

    .line 180
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONTokener;

    invoke-direct {v1, p1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v1

    .line 181
    .local v1, "p":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/String;

    if-nez v2, :cond_0

    return-object v0

    .line 182
    :cond_0
    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 183
    .local v2, "s":Ljava/lang/String;
    const-string v3, "@files/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    return-object v0

    .line 184
    :cond_1
    const/4 v3, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 185
    .local v3, "rel":Ljava/lang/String;
    const/16 v4, 0x2f

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 186
    .local v4, "slash":I
    if-gez v4, :cond_2

    return-object v0

    .line 187
    :cond_2
    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .local v5, "dn":Ljava/lang/String;
    add-int/lit8 v6, v4, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 188
    .local v6, "fn":Ljava/lang/String;
    const-string v7, "wall"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "lockwall"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    :cond_3
    invoke-static {v6}, Lid/desk/launcher/Backup;->okName(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    :cond_4
    return-object v0

    .line 189
    :cond_5
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    invoke-direct {v8, v9, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v7, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 190
    .local v7, "f":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    return-object v0

    .line 191
    .end local v1    # "p":Ljava/lang/Object;
    .end local v2    # "s":Ljava/lang/String;
    .end local v3    # "rel":Ljava/lang/String;
    .end local v4    # "slash":I
    .end local v5    # "dn":Ljava/lang/String;
    .end local v6    # "fn":Ljava/lang/String;
    .end local v7    # "f":Ljava/io/File;
    :catch_0
    move-exception v1

    .line 192
    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method private static allKeys(Z)Ljava/util/List;
    .locals 2
    .param p0, "profile"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lid/desk/launcher/Backup;->KEYS:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 135
    .local v0, "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz p0, :cond_0

    sget-object v1, Lid/desk/launcher/Backup;->PROFILE_KEYS:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 136
    :cond_0
    return-object v0
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/File;J)J
    .locals 8
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "to"    # Ljava/io/File;
    .param p2, "limit"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 394
    const-wide/16 v0, 0x0

    .line 395
    .local v0, "total":J
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 397
    .local v2, "out":Ljava/io/OutputStream;
    const/high16 v3, 0x10000

    :try_start_0
    new-array v3, v3, [B

    .line 399
    .local v3, "buf":[B
    :goto_0
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    if-lez v4, :cond_1

    .line 400
    int-to-long v6, v5

    add-long/2addr v0, v6

    .line 401
    cmp-long v4, v0, p2

    if-gtz v4, :cond_0

    .line 402
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 401
    :cond_0
    new-instance v4, Ljava/io/IOException;

    const-string v6, "Cadangan terlalu besar"

    invoke-direct {v4, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "total":J
    .end local v2    # "out":Ljava/io/OutputStream;
    .end local p0    # "in":Ljava/io/InputStream;
    .end local p1    # "to":Ljava/io/File;
    .end local p2    # "limit":J
    throw v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 405
    .end local v3    # "buf":[B
    .end local v5    # "n":I
    .restart local v0    # "total":J
    .restart local v2    # "out":Ljava/io/OutputStream;
    .restart local p0    # "in":Ljava/io/InputStream;
    .restart local p1    # "to":Ljava/io/File;
    .restart local p2    # "limit":J
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 406
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 407
    nop

    .line 408
    return-wide v0

    .line 405
    :catchall_0
    move-exception v3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 406
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 407
    throw v3
.end method

.method static create(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)Ljava/io/File;
    .locals 23
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "profile"    # Z
    .param p3, "prefix"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    move/from16 v1, p2

    invoke-static {}, Lid/desk/launcher/Backup;->dir()Ljava/io/File;

    move-result-object v2

    .line 92
    .local v2, "d":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Folder cadangan tidak bisa dibuat. Izinkan akses semua file dulu"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 93
    :cond_1
    :goto_0
    const-string v0, ""

    if-nez p1, :cond_2

    move-object v3, v0

    goto :goto_1

    :cond_2
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 94
    .end local p1    # "title":Ljava/lang/String;
    .local v3, "title":Ljava/lang/String;
    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x3c

    const/4 v6, 0x0

    if-le v4, v5, :cond_3

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 95
    :cond_3
    const-string v4, "[^A-Za-z0-9._-]+"

    const-string v5, "_"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "^_+|_+$"

    invoke-virtual {v4, v7, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "safe":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v7, 0x28

    if-le v4, v7, :cond_4

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 97
    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_5

    const-string v0, "Tampilan"

    :cond_5
    move-object v4, v0

    .line 98
    .end local v0    # "safe":Ljava/lang/String;
    .local v4, "safe":Ljava/lang/String;
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyyMMdd_HHmmss"

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 99
    .local v7, "stamp":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v9, p3

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ".zip"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 100
    .local v5, "out":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ".part"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v2, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v8, v0

    .line 102
    .local v8, "tmp":Ljava/io/File;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v10, v0

    .line 103
    .local v10, "man":Lorg/json/JSONObject;
    const-string v0, "app"

    const-string v11, "id.desk.launcher"

    invoke-virtual {v10, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "format"

    const/4 v12, 0x1

    invoke-virtual {v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_6

    const-string v11, "Tampilan"

    goto :goto_2

    :cond_6
    move-object v11, v3

    :goto_2
    const-string v12, "title"

    invoke-virtual {v0, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const-string v13, "created"

    invoke-virtual {v0, v13, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v11, "profile"

    invoke-virtual {v0, v11, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 106
    :try_start_0
    const-string v0, "version"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v11

    iget-object v11, v11, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v10, v0, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 107
    :catch_0
    move-exception v0

    :goto_3
    nop

    .line 109
    const/4 v11, 0x0

    .line 110
    .local v11, "ok":Z
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v12, Ljava/io/BufferedOutputStream;

    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v12, v13}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v0, v12}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    move-object v12, v0

    .line 112
    .local v12, "z":Ljava/util/zip/ZipOutputStream;
    const/4 v0, 0x6

    :try_start_1
    invoke-virtual {v12, v0}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    .line 113
    const-string v0, "manifest.json"

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v0, v13}, Lid/desk/launcher/Backup;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    const-string v0, "prefs/desk.json"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    move-object/from16 v13, p0

    :try_start_2
    invoke-static {v13, v1}, Lid/desk/launcher/Backup;->deskPrefs(Landroid/content/Context;Z)Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v0, v14}, Lid/desk/launcher/Backup;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    const-string v0, "prefs/guard.json"

    invoke-static/range {p0 .. p0}, Lid/desk/launcher/Backup;->guardPrefs(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v14

    invoke-virtual {v14}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v0, v14}, Lid/desk/launcher/Backup;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    invoke-virtual {v12, v6}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    .line 117
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 118
    .local v0, "fd":Ljava/io/File;
    sget-object v14, Lid/desk/launcher/Backup;->DIRS:[Ljava/lang/String;

    array-length v15, v14

    :goto_4
    if-ge v6, v15, :cond_a

    aget-object v16, v14, v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move-object/from16 v17, v16

    .line 119
    .local v17, "dn":Ljava/lang/String;
    move-object/from16 v16, v2

    .end local v2    # "d":Ljava/io/File;
    .local v16, "d":Ljava/io/File;
    :try_start_3
    new-instance v2, Ljava/io/File;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v18, v3

    move-object/from16 v3, v17

    .end local v17    # "dn":Ljava/lang/String;
    .local v3, "dn":Ljava/lang/String;
    .local v18, "title":Ljava/lang/String;
    :try_start_4
    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 120
    .local v2, "fs":[Ljava/io/File;
    if-eqz v2, :cond_9

    move-object/from16 v17, v4

    .end local v4    # "safe":Ljava/lang/String;
    .local v17, "safe":Ljava/lang/String;
    :try_start_5
    array-length v4, v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v19, v7

    const/4 v7, 0x0

    .end local v7    # "stamp":Ljava/lang/String;
    .local v19, "stamp":Ljava/lang/String;
    :goto_5
    if-ge v7, v4, :cond_8

    :try_start_6
    aget-object v20, v2, v7

    move-object/from16 v21, v20

    .local v21, "f":Ljava/io/File;
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->isFile()Z

    move-result v20

    if-eqz v20, :cond_7

    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v20 .. v20}, Lid/desk/launcher/Backup;->okName(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_7

    move-object/from16 v20, v2

    .end local v2    # "fs":[Ljava/io/File;
    .local v20, "fs":[Ljava/io/File;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v4

    const-string v4, "files/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v4, v21

    .end local v21    # "f":Ljava/io/File;
    .local v4, "f":Ljava/io/File;
    invoke-static {v12, v2, v4}, Lid/desk/launcher/Backup;->putFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V

    goto :goto_6

    .end local v4    # "f":Ljava/io/File;
    .end local v20    # "fs":[Ljava/io/File;
    .restart local v2    # "fs":[Ljava/io/File;
    .restart local v21    # "f":Ljava/io/File;
    :cond_7
    move-object/from16 v20, v2

    move/from16 v22, v4

    move-object/from16 v4, v21

    .end local v2    # "fs":[Ljava/io/File;
    .end local v21    # "f":Ljava/io/File;
    .restart local v20    # "fs":[Ljava/io/File;
    :goto_6
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, v20

    move/from16 v4, v22

    goto :goto_5

    .end local v20    # "fs":[Ljava/io/File;
    .restart local v2    # "fs":[Ljava/io/File;
    :cond_8
    move-object/from16 v20, v2

    .end local v2    # "fs":[Ljava/io/File;
    .restart local v20    # "fs":[Ljava/io/File;
    goto :goto_7

    .line 126
    .end local v0    # "fd":Ljava/io/File;
    .end local v3    # "dn":Ljava/lang/String;
    .end local v19    # "stamp":Ljava/lang/String;
    .end local v20    # "fs":[Ljava/io/File;
    .restart local v7    # "stamp":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object/from16 v19, v7

    move-object v2, v0

    .end local v7    # "stamp":Ljava/lang/String;
    .restart local v19    # "stamp":Ljava/lang/String;
    goto/16 :goto_a

    .line 120
    .end local v17    # "safe":Ljava/lang/String;
    .end local v19    # "stamp":Ljava/lang/String;
    .restart local v0    # "fd":Ljava/io/File;
    .restart local v2    # "fs":[Ljava/io/File;
    .restart local v3    # "dn":Ljava/lang/String;
    .local v4, "safe":Ljava/lang/String;
    .restart local v7    # "stamp":Ljava/lang/String;
    :cond_9
    move-object/from16 v20, v2

    move-object/from16 v17, v4

    move-object/from16 v19, v7

    .line 118
    .end local v2    # "fs":[Ljava/io/File;
    .end local v3    # "dn":Ljava/lang/String;
    .end local v4    # "safe":Ljava/lang/String;
    .end local v7    # "stamp":Ljava/lang/String;
    .restart local v17    # "safe":Ljava/lang/String;
    .restart local v19    # "stamp":Ljava/lang/String;
    :goto_7
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v16

    move-object/from16 v4, v17

    move-object/from16 v3, v18

    move-object/from16 v7, v19

    goto/16 :goto_4

    .line 126
    .end local v0    # "fd":Ljava/io/File;
    .end local v17    # "safe":Ljava/lang/String;
    .end local v19    # "stamp":Ljava/lang/String;
    .restart local v4    # "safe":Ljava/lang/String;
    .restart local v7    # "stamp":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v17, v4

    move-object/from16 v19, v7

    move-object v2, v0

    .end local v4    # "safe":Ljava/lang/String;
    .end local v7    # "stamp":Ljava/lang/String;
    .restart local v17    # "safe":Ljava/lang/String;
    .restart local v19    # "stamp":Ljava/lang/String;
    goto/16 :goto_a

    .end local v17    # "safe":Ljava/lang/String;
    .end local v18    # "title":Ljava/lang/String;
    .end local v19    # "stamp":Ljava/lang/String;
    .local v3, "title":Ljava/lang/String;
    .restart local v4    # "safe":Ljava/lang/String;
    .restart local v7    # "stamp":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v18, v3

    move-object/from16 v17, v4

    move-object/from16 v19, v7

    move-object v2, v0

    .end local v3    # "title":Ljava/lang/String;
    .end local v4    # "safe":Ljava/lang/String;
    .end local v7    # "stamp":Ljava/lang/String;
    .restart local v17    # "safe":Ljava/lang/String;
    .restart local v18    # "title":Ljava/lang/String;
    .restart local v19    # "stamp":Ljava/lang/String;
    goto :goto_a

    .line 122
    .end local v16    # "d":Ljava/io/File;
    .end local v17    # "safe":Ljava/lang/String;
    .end local v18    # "title":Ljava/lang/String;
    .end local v19    # "stamp":Ljava/lang/String;
    .restart local v0    # "fd":Ljava/io/File;
    .local v2, "d":Ljava/io/File;
    .restart local v3    # "title":Ljava/lang/String;
    .restart local v4    # "safe":Ljava/lang/String;
    .restart local v7    # "stamp":Ljava/lang/String;
    :cond_a
    move-object/from16 v16, v2

    move-object/from16 v18, v3

    move-object/from16 v17, v4

    move-object/from16 v19, v7

    .end local v2    # "d":Ljava/io/File;
    .end local v3    # "title":Ljava/lang/String;
    .end local v4    # "safe":Ljava/lang/String;
    .end local v7    # "stamp":Ljava/lang/String;
    .restart local v16    # "d":Ljava/io/File;
    .restart local v17    # "safe":Ljava/lang/String;
    .restart local v18    # "title":Ljava/lang/String;
    .restart local v19    # "stamp":Ljava/lang/String;
    const-string v2, "files/termbg.jpg"

    new-instance v3, Ljava/io/File;

    const-string v4, "termbg.jpg"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v12, v2, v3}, Lid/desk/launcher/Backup;->putFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V

    .line 123
    if-eqz v1, :cond_b

    const-string v2, "files/avatar.png"

    new-instance v3, Ljava/io/File;

    const-string v4, "avatar.png"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v12, v2, v3}, Lid/desk/launcher/Backup;->putFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 124
    :cond_b
    const/4 v2, 0x1

    .line 126
    .end local v0    # "fd":Ljava/io/File;
    .end local v11    # "ok":Z
    .local v2, "ok":Z
    :try_start_7
    invoke-virtual {v12}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_8

    :catch_1
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .local v0, "e":Ljava/io/IOException;
    const/4 v2, 0x0

    .line 127
    .end local v0    # "e":Ljava/io/IOException;
    :goto_8
    if-nez v2, :cond_c

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 129
    :cond_c
    invoke-virtual {v8, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 130
    return-object v5

    .line 129
    :cond_d
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v3, "Cadangan gagal disimpan"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 126
    .end local v2    # "ok":Z
    .restart local v11    # "ok":Z
    :catchall_3
    move-exception v0

    move-object v2, v0

    goto :goto_a

    .end local v16    # "d":Ljava/io/File;
    .end local v17    # "safe":Ljava/lang/String;
    .end local v18    # "title":Ljava/lang/String;
    .end local v19    # "stamp":Ljava/lang/String;
    .local v2, "d":Ljava/io/File;
    .restart local v3    # "title":Ljava/lang/String;
    .restart local v4    # "safe":Ljava/lang/String;
    .restart local v7    # "stamp":Ljava/lang/String;
    :catchall_4
    move-exception v0

    goto :goto_9

    :catchall_5
    move-exception v0

    move-object/from16 v13, p0

    :goto_9
    move-object/from16 v16, v2

    move-object/from16 v18, v3

    move-object/from16 v17, v4

    move-object/from16 v19, v7

    move-object v2, v0

    .end local v2    # "d":Ljava/io/File;
    .end local v3    # "title":Ljava/lang/String;
    .end local v4    # "safe":Ljava/lang/String;
    .end local v7    # "stamp":Ljava/lang/String;
    .restart local v16    # "d":Ljava/io/File;
    .restart local v17    # "safe":Ljava/lang/String;
    .restart local v18    # "title":Ljava/lang/String;
    .restart local v19    # "stamp":Ljava/lang/String;
    :goto_a
    :try_start_8
    invoke-virtual {v12}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_b

    :catch_2
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .restart local v0    # "e":Ljava/io/IOException;
    const/4 v11, 0x0

    .line 127
    .end local v0    # "e":Ljava/io/IOException;
    :goto_b
    if-nez v11, :cond_e

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 128
    :cond_e
    throw v2
.end method

.method static delete(Ljava/io/File;)V
    .locals 3
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 266
    invoke-static {}, Lid/desk/launcher/Backup;->dir()Ljava/io/File;

    move-result-object v0

    .line 267
    .local v0, "d":Ljava/io/File;
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".zip"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 270
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 271
    return-void

    .line 270
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Gagal menghapus"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 268
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Hanya cadangan di folder DesktopLauncher/Cadangan yang bisa dihapus dari sini"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static deleteTree(Ljava/io/File;)V
    .locals 4
    .param p0, "f"    # Ljava/io/File;

    .line 425
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 426
    .local v0, "kids":[Ljava/io/File;
    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .local v3, "k":Ljava/io/File;
    invoke-static {v3}, Lid/desk/launcher/Backup;->deleteTree(Ljava/io/File;)V

    .end local v3    # "k":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 427
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 428
    return-void
.end method

.method private static deskPrefs(Landroid/content/Context;Z)Lorg/json/JSONObject;
    .locals 7
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "profile"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 145
    const-string v0, "desk"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 146
    .local v0, "all":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;*>;"
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 147
    .local v1, "o":Lorg/json/JSONObject;
    invoke-static {p1}, Lid/desk/launcher/Backup;->allKeys(Z)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 148
    .local v3, "k":Ljava/lang/String;
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 149
    .local v4, "v":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/String;

    if-nez v5, :cond_0

    goto :goto_0

    .line 150
    :cond_0
    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 151
    .local v5, "s":Ljava/lang/String;
    invoke-static {v3}, Lid/desk/launcher/Backup;->isPathKey(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {v5}, Lid/desk/launcher/Backup;->relPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 152
    :cond_1
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 153
    .end local v3    # "k":Ljava/lang/String;
    .end local v4    # "v":Ljava/lang/Object;
    .end local v5    # "s":Ljava/lang/String;
    goto :goto_0

    .line 154
    :cond_2
    return-object v1
.end method

.method static dir()Ljava/io/File;
    .locals 3

    .line 72
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "DesktopLauncher/Cadangan"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static ensureDir()Z
    .locals 2

    .line 84
    invoke-static {}, Lid/desk/launcher/Backup;->dir()Ljava/io/File;

    move-result-object v0

    .line 85
    .local v0, "d":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    return v1
.end method

.method private static guardPrefs(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 4
    .param p0, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 158
    const-string v0, "guard"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 159
    .local v0, "sp":Landroid/content/SharedPreferences;
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "on"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0x55

    const-string v3, "limit"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    return-object v1
.end method

.method static info(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 6
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 239
    invoke-static {p0}, Lid/desk/launcher/Backup;->manifestOf(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    .line 240
    .local v0, "m":Lorg/json/JSONObject;
    if-eqz v0, :cond_0

    .line 241
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "title"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    const-string v2, "created"

    invoke-virtual {v0, v2, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    .line 242
    const-string v2, "profile"

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "version"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 243
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-string v4, "size"

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    .line 241
    return-object v1

    .line 240
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Berkas ini bukan cadangan Desktop Launcher"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static isPathKey(Ljava/lang/String;)Z
    .locals 6
    .param p0, "k"    # Ljava/lang/String;

    .line 140
    sget-object v0, Lid/desk/launcher/Backup;->PATH_KEYS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .local v4, "p":Ljava/lang/String;
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v0, 0x1

    return v0

    .end local v4    # "p":Ljava/lang/String;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 141
    :cond_1
    return v2
.end method

.method static list()Lorg/json/JSONArray;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 247
    invoke-static {}, Lid/desk/launcher/Backup;->ensureDir()Z

    .line 248
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 249
    .local v0, "out":Lorg/json/JSONArray;
    invoke-static {}, Lid/desk/launcher/Backup;->dir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 250
    .local v1, "fs":[Ljava/io/File;
    if-nez v1, :cond_0

    return-object v0

    .line 251
    :cond_0
    new-instance v2, Lid/desk/launcher/Backup$1;

    invoke-direct {v2}, Lid/desk/launcher/Backup$1;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 254
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_4

    aget-object v5, v1, v4

    .line 255
    .local v5, "f":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, ".zip"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 256
    :cond_1
    invoke-static {v5}, Lid/desk/launcher/Backup;->manifestOf(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v6

    .line 257
    .local v6, "m":Lorg/json/JSONObject;
    if-nez v6, :cond_2

    goto :goto_1

    .line 258
    :cond_2
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "name"

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "path"

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "size"

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    .line 259
    const-string v8, "title"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    const-string v10, "created"

    invoke-virtual {v6, v10, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    invoke-virtual {v7, v10, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    .line 260
    const-string v8, "profile"

    invoke-virtual {v6, v8, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v7

    .line 258
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 254
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "m":Lorg/json/JSONObject;
    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 262
    :cond_4
    return-object v0
.end method

.method static manifestOf(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 8
    .param p0, "f"    # Ljava/io/File;

    .line 223
    const-string v0, "format"

    const/4 v1, 0x0

    .line 225
    .local v1, "zf":Ljava/util/zip/ZipFile;
    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    move-object v1, v3

    .line 226
    const-string v3, "manifest.json"

    invoke-virtual {v1, v3}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    .line 227
    .local v3, "e":Ljava/util/zip/ZipEntry;
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v4

    const-wide/32 v6, 0x10000

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    goto :goto_3

    .line 228
    :cond_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-virtual {v1, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    const/high16 v6, 0x10000

    invoke-static {v5, v6}, Lid/desk/launcher/Backup;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 229
    .local v4, "m":Lorg/json/JSONObject;
    const-string v5, "id.desk.launcher"

    const-string v6, "app"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v7, 0x1

    if-lt v6, v7, :cond_2

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-le v0, v7, :cond_1

    goto :goto_1

    .line 230
    :cond_1
    nop

    .line 234
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 230
    :goto_0
    return-object v4

    .line 234
    :cond_2
    :goto_1
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 229
    :goto_2
    return-object v2

    .line 234
    .end local v4    # "m":Lorg/json/JSONObject;
    :cond_3
    :goto_3
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 227
    :goto_4
    return-object v2

    .line 234
    .end local v3    # "e":Ljava/util/zip/ZipEntry;
    :catchall_0
    move-exception v0

    if-eqz v1, :cond_4

    :try_start_4
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_5

    :catch_3
    move-exception v2

    .line 235
    :cond_4
    :goto_5
    throw v0

    .line 231
    :catch_4
    move-exception v0

    .line 232
    .local v0, "e":Ljava/lang/Exception;
    nop

    .line 234
    if-eqz v1, :cond_5

    :try_start_5
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_6

    :catch_5
    move-exception v3

    .line 232
    :cond_5
    :goto_6
    return-object v2
.end method

.method private static move(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .param p0, "from"    # Ljava/io/File;
    .param p1, "to"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 387
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 388
    :cond_0
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 389
    :cond_1
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-wide v1, 0x7fffffffffffffffL

    invoke-static {v0, p1, v1, v2}, Lid/desk/launcher/Backup;->copy(Ljava/io/InputStream;Ljava/io/File;J)J

    .line 390
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 391
    return-void
.end method

.method private static okName(Ljava/lang/String;)Z
    .locals 3
    .param p0, "n"    # Ljava/lang/String;

    .line 197
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x96

    if-gt v0, v2, :cond_0

    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 198
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 197
    :goto_0
    return v1
.end method

.method private static pruneSafety()V
    .locals 7

    .line 371
    invoke-static {}, Lid/desk/launcher/Backup;->dir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 372
    .local v0, "fs":[Ljava/io/File;
    if-nez v0, :cond_0

    return-void

    .line 373
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 374
    .local v1, "mine":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .local v4, "f":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Sebelum_restore_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".zip"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v4    # "f":Ljava/io/File;
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 375
    :cond_2
    new-instance v2, Lid/desk/launcher/Backup$2;

    invoke-direct {v2}, Lid/desk/launcher/Backup$2;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 378
    const/4 v2, 0x1

    .local v2, "i":I
    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 379
    .end local v2    # "i":I
    :cond_3
    return-void
.end method

.method private static putFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    .locals 4
    .param p0, "z"    # Ljava/util/zip/ZipOutputStream;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 209
    :cond_0
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 210
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 212
    .local v0, "in":Ljava/io/InputStream;
    const/high16 v1, 0x10000

    :try_start_0
    new-array v1, v1, [B

    .line 214
    .local v1, "buf":[B
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    move v3, v2

    .local v3, "n":I
    if-lez v2, :cond_1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 215
    .end local v1    # "buf":[B
    .end local v3    # "n":I
    :cond_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 216
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 217
    return-void

    .line 215
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    throw v1
.end method

.method private static putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0, "z"    # Ljava/util/zip/ZipOutputStream;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 203
    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 204
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 205
    return-void
.end method

.method private static readText(Ljava/io/InputStream;I)Ljava/lang/String;
    .locals 5
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "max"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 412
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 414
    .local v0, "b":Ljava/io/ByteArrayOutputStream;
    const/16 v1, 0x2000

    :try_start_0
    new-array v1, v1, [B

    .line 416
    .local v1, "buf":[B
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    move v3, v2

    .local v3, "n":I
    if-lez v2, :cond_1

    .line 417
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    add-int/2addr v2, v3

    if-gt v2, p1, :cond_0

    .line 418
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 417
    :cond_0
    new-instance v2, Ljava/io/IOException;

    const-string v4, "Cadangan tidak valid"

    invoke-direct {v2, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "b":Ljava/io/ByteArrayOutputStream;
    .end local p0    # "in":Ljava/io/InputStream;
    .end local p1    # "max":I
    throw v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 420
    .end local v1    # "buf":[B
    .end local v3    # "n":I
    .restart local v0    # "b":Ljava/io/ByteArrayOutputStream;
    .restart local p0    # "in":Ljava/io/InputStream;
    .restart local p1    # "max":I
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 421
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 420
    :catchall_0
    move-exception v1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    throw v1
.end method

.method private static relPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p0, "json"    # Ljava/lang/String;

    .line 165
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONTokener;

    invoke-direct {v1, p0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v1

    .line 166
    .local v1, "p":Ljava/lang/Object;
    instance-of v2, v1, Ljava/lang/String;

    if-nez v2, :cond_0

    return-object v0

    .line 167
    :cond_0
    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 168
    .local v2, "s":Ljava/lang/String;
    const-string v3, "/files/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 169
    .local v3, "i":I
    if-gez v3, :cond_1

    return-object v0

    .line 170
    :cond_1
    add-int/lit8 v4, v3, 0x7

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 171
    .local v4, "rel":Ljava/lang/String;
    const-string v5, "wall/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "lockwall/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    return-object v0

    .line 172
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "@files/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 173
    .end local v1    # "p":Ljava/lang/Object;
    .end local v2    # "s":Ljava/lang/String;
    .end local v3    # "i":I
    .end local v4    # "rel":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 174
    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method private static replaceOne(Ljava/io/File;Ljava/io/File;)V
    .locals 1
    .param p0, "live"    # Ljava/io/File;
    .param p1, "fresh"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 382
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 383
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1, p0}, Lid/desk/launcher/Backup;->move(Ljava/io/File;Ljava/io/File;)V

    .line 384
    :cond_0
    return-void
.end method

.method static restore(Landroid/content/Context;Ljava/io/File;)Lorg/json/JSONObject;
    .locals 25
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "zip"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 276
    move-object/from16 v1, p0

    const-string v2, "limit"

    const-string v3, "on"

    const-string v4, "title"

    invoke-static/range {p1 .. p1}, Lid/desk/launcher/Backup;->manifestOf(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v5

    .line 277
    .local v5, "man":Lorg/json/JSONObject;
    if-eqz v5, :cond_12

    .line 278
    const-string v0, "profile"

    const/4 v6, 0x0

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 281
    .local v7, "profile":Z
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "restore_tmp"

    invoke-direct {v0, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v8, v0

    .line 282
    .local v8, "tmp":Ljava/io/File;
    invoke-static {v8}, Lid/desk/launcher/Backup;->deleteTree(Ljava/io/File;)V

    .line 283
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 284
    const/4 v9, 0x0

    .local v9, "desk":Lorg/json/JSONObject;
    const/4 v10, 0x0

    .line 285
    .local v10, "guard":Lorg/json/JSONObject;
    const/4 v11, 0x0

    .line 287
    .local v11, "files":I
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    move-object/from16 v12, p1

    invoke-direct {v0, v12}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    move-object v13, v0

    .line 289
    .local v13, "zf":Ljava/util/zip/ZipFile;
    const-wide/16 v14, 0x0

    .line 290
    .local v14, "total":J
    const/4 v0, 0x0

    .line 291
    .local v0, "n":I
    :try_start_1
    invoke-virtual {v13}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v16

    .line 292
    .local v16, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v17
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v17, :cond_5

    .line 293
    :try_start_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/zip/ZipEntry;

    move-object/from16 v18, v17

    .line 294
    .local v18, "e":Ljava/util/zip/ZipEntry;
    invoke-virtual/range {v18 .. v18}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v17

    if-eqz v17, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    add-int/lit8 v0, v0, 0x1

    const/16 v6, 0x40

    if-gt v0, v6, :cond_4

    .line 296
    invoke-virtual/range {v18 .. v18}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 297
    .local v6, "name":Ljava/lang/String;
    move/from16 v19, v0

    .end local v0    # "n":I
    .local v19, "n":I
    const-string v0, "prefs/desk.json"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lorg/json/JSONObject;

    move-object/from16 v12, v18

    move-object/from16 v18, v4

    .end local v18    # "e":Ljava/util/zip/ZipEntry;
    .local v12, "e":Ljava/util/zip/ZipEntry;
    invoke-virtual {v13, v12}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v20, v5

    .end local v5    # "man":Lorg/json/JSONObject;
    .local v20, "man":Lorg/json/JSONObject;
    const/high16 v5, 0x400000

    :try_start_3
    invoke-static {v4, v5}, Lid/desk/launcher/Backup;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v9, v0

    .end local v9    # "desk":Lorg/json/JSONObject;
    .local v0, "desk":Lorg/json/JSONObject;
    goto :goto_1

    .line 298
    .end local v0    # "desk":Lorg/json/JSONObject;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .end local v20    # "man":Lorg/json/JSONObject;
    .restart local v5    # "man":Lorg/json/JSONObject;
    .restart local v9    # "desk":Lorg/json/JSONObject;
    .restart local v18    # "e":Ljava/util/zip/ZipEntry;
    :cond_1
    move-object/from16 v20, v5

    move-object/from16 v12, v18

    move-object/from16 v18, v4

    .end local v5    # "man":Lorg/json/JSONObject;
    .end local v18    # "e":Ljava/util/zip/ZipEntry;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v20    # "man":Lorg/json/JSONObject;
    const-string v0, "prefs/guard.json"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v13, v12}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    const/high16 v5, 0x10000

    invoke-static {v4, v5}, Lid/desk/launcher/Backup;->readText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v10, v0

    .end local v10    # "guard":Lorg/json/JSONObject;
    .local v0, "guard":Lorg/json/JSONObject;
    goto :goto_1

    .line 300
    .end local v0    # "guard":Lorg/json/JSONObject;
    .restart local v10    # "guard":Lorg/json/JSONObject;
    :cond_2
    invoke-static {v8, v6, v7}, Lid/desk/launcher/Backup;->target(Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v0

    .line 301
    .local v0, "dst":Ljava/io/File;
    if-nez v0, :cond_3

    move-object/from16 v12, p1

    move-object/from16 v4, v18

    move/from16 v0, v19

    move-object/from16 v5, v20

    const/4 v6, 0x0

    goto :goto_0

    .line 302
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 303
    invoke-virtual {v13, v12}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    const-wide/32 v21, 0x60000000

    move-object/from16 v23, v6

    .end local v6    # "name":Ljava/lang/String;
    .local v23, "name":Ljava/lang/String;
    sub-long v5, v21, v14

    invoke-static {v4, v0, v5, v6}, Lid/desk/launcher/Backup;->copy(Ljava/io/InputStream;Ljava/io/File;J)J

    move-result-wide v4

    add-long/2addr v14, v4

    .line 304
    add-int/lit8 v11, v11, 0x1

    .line 306
    .end local v0    # "dst":Ljava/io/File;
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .end local v23    # "name":Ljava/lang/String;
    :goto_1
    move-object/from16 v12, p1

    move-object/from16 v4, v18

    move/from16 v0, v19

    move-object/from16 v5, v20

    const/4 v6, 0x0

    goto/16 :goto_0

    .line 295
    .end local v19    # "n":I
    .end local v20    # "man":Lorg/json/JSONObject;
    .local v0, "n":I
    .restart local v5    # "man":Lorg/json/JSONObject;
    .restart local v18    # "e":Ljava/util/zip/ZipEntry;
    :cond_4
    move/from16 v19, v0

    move-object/from16 v20, v5

    move-object/from16 v12, v18

    .end local v0    # "n":I
    .end local v5    # "man":Lorg/json/JSONObject;
    .end local v18    # "e":Ljava/util/zip/ZipEntry;
    .restart local v12    # "e":Ljava/util/zip/ZipEntry;
    .restart local v19    # "n":I
    .restart local v20    # "man":Lorg/json/JSONObject;
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Cadangan tidak valid (terlalu banyak berkas)"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v7    # "profile":Z
    .end local v8    # "tmp":Ljava/io/File;
    .end local v9    # "desk":Lorg/json/JSONObject;
    .end local v10    # "guard":Lorg/json/JSONObject;
    .end local v11    # "files":I
    .end local v13    # "zf":Ljava/util/zip/ZipFile;
    .end local v20    # "man":Lorg/json/JSONObject;
    .end local p0    # "c":Landroid/content/Context;
    .end local p1    # "zip":Ljava/io/File;
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 307
    .end local v12    # "e":Ljava/util/zip/ZipEntry;
    .end local v14    # "total":J
    .end local v16    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .end local v19    # "n":I
    .restart local v7    # "profile":Z
    .restart local v8    # "tmp":Ljava/io/File;
    .restart local v9    # "desk":Lorg/json/JSONObject;
    .restart local v10    # "guard":Lorg/json/JSONObject;
    .restart local v11    # "files":I
    .restart local v13    # "zf":Ljava/util/zip/ZipFile;
    .restart local v20    # "man":Lorg/json/JSONObject;
    .restart local p0    # "c":Landroid/content/Context;
    .restart local p1    # "zip":Ljava/io/File;
    :catchall_0
    move-exception v0

    move-object/from16 v3, v20

    goto/16 :goto_9

    .end local v20    # "man":Lorg/json/JSONObject;
    .restart local v5    # "man":Lorg/json/JSONObject;
    :catchall_1
    move-exception v0

    move-object/from16 v20, v5

    move-object/from16 v3, v20

    .end local v5    # "man":Lorg/json/JSONObject;
    .restart local v20    # "man":Lorg/json/JSONObject;
    goto/16 :goto_9

    .line 292
    .end local v20    # "man":Lorg/json/JSONObject;
    .restart local v0    # "n":I
    .restart local v5    # "man":Lorg/json/JSONObject;
    .restart local v14    # "total":J
    .restart local v16    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    :cond_5
    move-object/from16 v18, v4

    move-object/from16 v20, v5

    .line 307
    .end local v0    # "n":I
    .end local v5    # "man":Lorg/json/JSONObject;
    .end local v14    # "total":J
    .end local v16    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<+Ljava/util/zip/ZipEntry;>;"
    .restart local v20    # "man":Lorg/json/JSONObject;
    :try_start_4
    invoke-virtual {v13}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 308
    if-eqz v9, :cond_11

    .line 312
    :try_start_5
    const-string v0, "otomatis"

    const-string v4, "Sebelum_restore_"

    const/4 v5, 0x1

    invoke-static {v1, v0, v5, v4}, Lid/desk/launcher/Backup;->create(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)Ljava/io/File;

    .line 313
    invoke-static {}, Lid/desk/launcher/Backup;->pruneSafety()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    .line 352
    .end local v13    # "zf":Ljava/util/zip/ZipFile;
    :catchall_2
    move-exception v0

    move-object/from16 v3, v20

    goto/16 :goto_a

    .line 314
    .restart local v13    # "zf":Ljava/util/zip/ZipFile;
    :catch_0
    move-exception v0

    :goto_2
    nop

    .line 317
    :try_start_6
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    move-object v4, v0

    .line 318
    .local v4, "fd":Ljava/io/File;
    sget-object v0, Lid/desk/launcher/Backup;->DIRS:[Ljava/lang/String;

    array-length v5, v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v5, :cond_a

    :try_start_7
    aget-object v12, v0, v6

    .line 319
    .local v12, "dn":Ljava/lang/String;
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v4, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 320
    .local v14, "live":Ljava/io/File;
    invoke-virtual {v14}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v15

    .line 321
    .local v15, "old":[Ljava/io/File;
    if-eqz v15, :cond_6

    move-object/from16 v16, v0

    array-length v0, v15

    move/from16 v19, v5

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v0, :cond_7

    aget-object v21, v15, v5

    .local v21, "f":Ljava/io/File;
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->delete()Z

    .end local v21    # "f":Ljava/io/File;
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_6
    move-object/from16 v16, v0

    move/from16 v19, v5

    .line 322
    :cond_7
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v15

    .end local v15    # "old":[Ljava/io/File;
    .local v21, "old":[Ljava/io/File;
    const-string v15, "files/"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 323
    .local v0, "nu":[Ljava/io/File;
    if-eqz v0, :cond_9

    .line 324
    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    .line 325
    array-length v5, v0

    const/4 v15, 0x0

    :goto_5
    if-ge v15, v5, :cond_8

    aget-object v22, v0, v15

    move-object/from16 v23, v22

    move-object/from16 v22, v0

    .end local v0    # "nu":[Ljava/io/File;
    .local v22, "nu":[Ljava/io/File;
    .local v23, "f":Ljava/io/File;
    new-instance v0, Ljava/io/File;

    move/from16 v24, v5

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v14, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v5, v23

    .end local v23    # "f":Ljava/io/File;
    .local v5, "f":Ljava/io/File;
    invoke-static {v5, v0}, Lid/desk/launcher/Backup;->move(Ljava/io/File;Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v5    # "f":Ljava/io/File;
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v22

    move/from16 v5, v24

    goto :goto_5

    .end local v22    # "nu":[Ljava/io/File;
    .restart local v0    # "nu":[Ljava/io/File;
    :cond_8
    move-object/from16 v22, v0

    .end local v0    # "nu":[Ljava/io/File;
    .restart local v22    # "nu":[Ljava/io/File;
    goto :goto_6

    .line 323
    .end local v22    # "nu":[Ljava/io/File;
    .restart local v0    # "nu":[Ljava/io/File;
    :cond_9
    move-object/from16 v22, v0

    .line 318
    .end local v0    # "nu":[Ljava/io/File;
    .end local v12    # "dn":Ljava/lang/String;
    .end local v14    # "live":Ljava/io/File;
    .end local v21    # "old":[Ljava/io/File;
    :goto_6
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, v16

    move/from16 v5, v19

    goto :goto_3

    .line 328
    :cond_a
    :try_start_8
    new-instance v0, Ljava/io/File;

    const-string v5, "termbg.jpg"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    const-string v6, "files/termbg.jpg"

    invoke-direct {v5, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v5}, Lid/desk/launcher/Backup;->replaceOne(Ljava/io/File;Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 329
    if-eqz v7, :cond_b

    :try_start_9
    new-instance v0, Ljava/io/File;

    const-string v5, "avatar.png"

    invoke-direct {v0, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    const-string v6, "files/avatar.png"

    invoke-direct {v5, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v5}, Lid/desk/launcher/Backup;->replaceOne(Ljava/io/File;Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 332
    :cond_b
    :try_start_a
    const-string v0, "desk"

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object v5, v0

    .line 333
    .local v5, "ed":Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x0

    .line 334
    .local v0, "prefs":I
    invoke-static {v7}, Lid/desk/launcher/Backup;->allKeys(Z)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v12, v0

    .end local v0    # "prefs":I
    .local v12, "prefs":I
    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    if-eqz v0, :cond_f

    :try_start_b
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v14, v0

    .line 335
    .local v14, "k":Ljava/lang/String;
    invoke-interface {v5, v14}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 336
    const/4 v0, 0x0

    invoke-virtual {v9, v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 337
    .local v15, "s":Ljava/lang/String;
    if-eqz v15, :cond_e

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    move-object/from16 v16, v4

    .end local v4    # "fd":Ljava/io/File;
    .local v16, "fd":Ljava/io/File;
    const/high16 v4, 0x100000

    if-le v0, v4, :cond_c

    goto :goto_8

    .line 338
    :cond_c
    :try_start_c
    new-instance v0, Lorg/json/JSONTokener;

    invoke-direct {v0, v15}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 339
    :try_start_d
    invoke-static {v14}, Lid/desk/launcher/Backup;->isPathKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {v1, v15}, Lid/desk/launcher/Backup;->absPath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    if-nez v15, :cond_d

    goto :goto_8

    .line 340
    :cond_d
    invoke-interface {v5, v14, v15}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 341
    nop

    .end local v14    # "k":Ljava/lang/String;
    .end local v15    # "s":Ljava/lang/String;
    add-int/lit8 v12, v12, 0x1

    .line 342
    move-object/from16 v4, v16

    goto :goto_7

    .line 338
    .restart local v14    # "k":Ljava/lang/String;
    .restart local v15    # "s":Ljava/lang/String;
    :catch_1
    move-exception v0

    .local v0, "bad":Ljava/lang/Exception;
    goto :goto_8

    .line 337
    .end local v0    # "bad":Ljava/lang/Exception;
    .end local v16    # "fd":Ljava/io/File;
    .restart local v4    # "fd":Ljava/io/File;
    :cond_e
    move-object/from16 v16, v4

    .line 334
    .end local v4    # "fd":Ljava/io/File;
    .end local v14    # "k":Ljava/lang/String;
    .end local v15    # "s":Ljava/lang/String;
    .restart local v16    # "fd":Ljava/io/File;
    :goto_8
    move-object/from16 v4, v16

    goto :goto_7

    .line 343
    .end local v16    # "fd":Ljava/io/File;
    .restart local v4    # "fd":Ljava/io/File;
    :cond_f
    move-object/from16 v16, v4

    .end local v4    # "fd":Ljava/io/File;
    .restart local v16    # "fd":Ljava/io/File;
    :try_start_e
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    .line 344
    if-eqz v10, :cond_10

    .line 345
    :try_start_f
    const-string v0, "guard"

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 346
    invoke-virtual {v10, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 347
    const/16 v3, 0x55

    invoke-virtual {v10, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const/16 v4, 0x64

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v4, 0x32

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 348
    invoke-static/range {p0 .. p0}, Lid/desk/launcher/ChargeGuard;->sync(Landroid/content/Context;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 350
    :cond_10
    :try_start_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, ""
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    move-object/from16 v4, v18

    move-object/from16 v3, v20

    .end local v20    # "man":Lorg/json/JSONObject;
    .local v3, "man":Lorg/json/JSONObject;
    :try_start_11
    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "prefs"

    invoke-virtual {v0, v2, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "files"

    invoke-virtual {v0, v2, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 352
    invoke-static {v8}, Lid/desk/launcher/Backup;->deleteTree(Ljava/io/File;)V

    .line 350
    return-object v0

    .line 308
    .end local v3    # "man":Lorg/json/JSONObject;
    .end local v5    # "ed":Landroid/content/SharedPreferences$Editor;
    .end local v12    # "prefs":I
    .end local v16    # "fd":Ljava/io/File;
    .restart local v20    # "man":Lorg/json/JSONObject;
    :cond_11
    move-object/from16 v3, v20

    .end local v20    # "man":Lorg/json/JSONObject;
    .restart local v3    # "man":Lorg/json/JSONObject;
    :try_start_12
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Cadangan rusak: berkas setelan tidak ada"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v3    # "man":Lorg/json/JSONObject;
    .end local v7    # "profile":Z
    .end local v8    # "tmp":Ljava/io/File;
    .end local v9    # "desk":Lorg/json/JSONObject;
    .end local v10    # "guard":Lorg/json/JSONObject;
    .end local v11    # "files":I
    .end local p0    # "c":Landroid/content/Context;
    .end local p1    # "zip":Ljava/io/File;
    throw v0

    .line 352
    .end local v13    # "zf":Ljava/util/zip/ZipFile;
    .restart local v7    # "profile":Z
    .restart local v8    # "tmp":Ljava/io/File;
    .restart local v9    # "desk":Lorg/json/JSONObject;
    .restart local v10    # "guard":Lorg/json/JSONObject;
    .restart local v11    # "files":I
    .restart local v20    # "man":Lorg/json/JSONObject;
    .restart local p0    # "c":Landroid/content/Context;
    .restart local p1    # "zip":Ljava/io/File;
    :catchall_3
    move-exception v0

    move-object/from16 v3, v20

    .end local v20    # "man":Lorg/json/JSONObject;
    .restart local v3    # "man":Lorg/json/JSONObject;
    goto :goto_a

    .line 307
    .end local v3    # "man":Lorg/json/JSONObject;
    .local v5, "man":Lorg/json/JSONObject;
    .restart local v13    # "zf":Ljava/util/zip/ZipFile;
    :catchall_4
    move-exception v0

    move-object v3, v5

    .end local v5    # "man":Lorg/json/JSONObject;
    .restart local v3    # "man":Lorg/json/JSONObject;
    :goto_9
    invoke-virtual {v13}, Ljava/util/zip/ZipFile;->close()V

    .end local v3    # "man":Lorg/json/JSONObject;
    .end local v7    # "profile":Z
    .end local v8    # "tmp":Ljava/io/File;
    .end local v9    # "desk":Lorg/json/JSONObject;
    .end local v10    # "guard":Lorg/json/JSONObject;
    .end local v11    # "files":I
    .end local p0    # "c":Landroid/content/Context;
    .end local p1    # "zip":Ljava/io/File;
    throw v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    .line 352
    .end local v13    # "zf":Ljava/util/zip/ZipFile;
    .restart local v3    # "man":Lorg/json/JSONObject;
    .restart local v7    # "profile":Z
    .restart local v8    # "tmp":Ljava/io/File;
    .restart local v9    # "desk":Lorg/json/JSONObject;
    .restart local v10    # "guard":Lorg/json/JSONObject;
    .restart local v11    # "files":I
    .restart local p0    # "c":Landroid/content/Context;
    .restart local p1    # "zip":Ljava/io/File;
    :catchall_5
    move-exception v0

    goto :goto_a

    .end local v3    # "man":Lorg/json/JSONObject;
    .restart local v5    # "man":Lorg/json/JSONObject;
    :catchall_6
    move-exception v0

    move-object v3, v5

    .end local v5    # "man":Lorg/json/JSONObject;
    .restart local v3    # "man":Lorg/json/JSONObject;
    :goto_a
    invoke-static {v8}, Lid/desk/launcher/Backup;->deleteTree(Ljava/io/File;)V

    .line 353
    throw v0

    .line 277
    .end local v3    # "man":Lorg/json/JSONObject;
    .end local v7    # "profile":Z
    .end local v8    # "tmp":Ljava/io/File;
    .end local v9    # "desk":Lorg/json/JSONObject;
    .end local v10    # "guard":Lorg/json/JSONObject;
    .end local v11    # "files":I
    .restart local v5    # "man":Lorg/json/JSONObject;
    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Berkas ini bukan cadangan Desktop Launcher"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static storageAccess(Landroid/content/Context;)Z
    .locals 2
    .param p0, "c"    # Landroid/content/Context;

    .line 77
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 77
    :goto_0
    return v0
.end method

.method private static target(Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;
    .locals 8
    .param p0, "tmp"    # Ljava/io/File;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "profile"    # Z

    .line 358
    const-string v0, "files/termbg.jpg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    .line 359
    :cond_0
    const-string v0, "files/avatar.png"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_1
    return-object v1

    .line 360
    :cond_2
    sget-object v0, Lid/desk/launcher/Backup;->DIRS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v4, v0, v3

    .line 361
    .local v4, "dn":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "files/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 362
    .local v5, "pre":Ljava/lang/String;
    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 363
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 364
    .local v0, "fn":Ljava/lang/String;
    invoke-static {v0}, Lid/desk/launcher/Backup;->okName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_3
    return-object v1

    .line 360
    .end local v0    # "fn":Ljava/lang/String;
    .end local v4    # "dn":Ljava/lang/String;
    .end local v5    # "pre":Ljava/lang/String;
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 367
    :cond_5
    return-object v1
.end method
