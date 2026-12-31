.class final Lid/desk/launcher/WallPrep;
.super Ljava/lang/Object;
.source "WallPrep.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/desk/launcher/WallPrep$Progress;,
        Lid/desk/launcher/WallPrep$GlIn;,
        Lid/desk/launcher/WallPrep$GlOut;
    }
.end annotation


# static fields
.field private static final KEEP_PHOTO_SIDE:I = 0x2000

.field private static final MAX_LONG:I = 0x780

.field private static final MAX_SHORT:I = 0x438

.field static final MAX_VIDEO_US:J = 0xaba9500L

.field private static final REENCODE_VIDEO:Z = true


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static align16(D)I
    .locals 4
    .param p0, "v"    # D

    .line 390
    const-wide/high16 v0, 0x4030000000000000L    # 16.0

    div-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    const-wide/16 v2, 0x10

    mul-long/2addr v0, v2

    long-to-int v0, v0

    const/16 v1, 0x10

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method static copy(Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Ljava/lang/String;)Ljava/io/File;
    .locals 20
    .param p0, "src"    # Ljava/io/File;
    .param p1, "dst"    # Ljava/io/File;
    .param p2, "pr"    # Lid/desk/launcher/WallPrep$Progress;
    .param p3, "msg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 411
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-wide/16 v3, 0x1

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .local v3, "total":J
    const-wide/16 v5, 0x0

    .local v5, "done":J
    const-wide/16 v7, 0x0

    .line 412
    .local v7, "lastT":J
    new-instance v0, Ljava/io/FileInputStream;

    move-object/from16 v9, p0

    invoke-direct {v0, v9}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v10, v0

    .line 413
    .local v10, "in":Ljava/io/InputStream;
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v11, v0

    .line 415
    .local v11, "out":Ljava/io/OutputStream;
    const/high16 v0, 0x40000

    :try_start_0
    new-array v0, v0, [B

    .line 417
    .local v0, "buf":[B
    :goto_0
    invoke-virtual {v10, v0}, Ljava/io/InputStream;->read([B)I

    move-result v12

    move v13, v12

    .local v13, "r":I
    if-lez v12, :cond_1

    .line 418
    const/4 v12, 0x0

    invoke-virtual {v11, v0, v12, v13}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 419
    int-to-long v14, v13

    add-long/2addr v5, v14

    .line 420
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 421
    .local v14, "now":J
    if-eqz v2, :cond_0

    sub-long v16, v14, v7

    const-wide/16 v18, 0x1f4

    cmp-long v12, v16, v18

    if-lez v12, :cond_0

    move-wide v7, v14

    const-wide/16 v16, 0x64

    mul-long v16, v16, v5

    move-wide/from16 v18, v5

    .end local v5    # "done":J
    .local v18, "done":J
    :try_start_2
    div-long v5, v16, v3
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    long-to-int v5, v5

    move-object/from16 v12, p3

    :try_start_3
    invoke-interface {v2, v5, v12}, Lid/desk/launcher/WallPrep$Progress;->on(ILjava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    .line 427
    .end local v0    # "buf":[B
    .end local v13    # "r":I
    .end local v14    # "now":J
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 423
    :catch_0
    move-exception v0

    goto :goto_2

    .line 427
    :catchall_1
    move-exception v0

    move-object/from16 v12, p3

    :goto_1
    move-object v13, v0

    move-wide/from16 v5, v18

    goto :goto_8

    .line 423
    :catch_1
    move-exception v0

    move-object/from16 v12, p3

    :goto_2
    move-wide/from16 v5, v18

    goto :goto_7

    .line 421
    .end local v18    # "done":J
    .restart local v0    # "buf":[B
    .restart local v5    # "done":J
    .restart local v13    # "r":I
    .restart local v14    # "now":J
    :cond_0
    move-object/from16 v12, p3

    move-wide/from16 v18, v5

    .line 422
    .end local v5    # "done":J
    .end local v14    # "now":J
    .restart local v18    # "done":J
    :goto_3
    move-wide/from16 v5, v18

    goto :goto_0

    .line 427
    .end local v0    # "buf":[B
    .end local v13    # "r":I
    .end local v18    # "done":J
    .restart local v5    # "done":J
    :catchall_2
    move-exception v0

    move-object/from16 v12, p3

    move-wide/from16 v18, v5

    move-object v13, v0

    .end local v5    # "done":J
    .restart local v18    # "done":J
    goto :goto_8

    .line 423
    .end local v18    # "done":J
    .restart local v5    # "done":J
    :catch_2
    move-exception v0

    move-object/from16 v12, p3

    move-wide/from16 v18, v5

    .end local v5    # "done":J
    .restart local v18    # "done":J
    goto :goto_7

    .line 417
    .end local v18    # "done":J
    .restart local v0    # "buf":[B
    .restart local v5    # "done":J
    .restart local v13    # "r":I
    :cond_1
    move-object/from16 v12, p3

    .line 427
    .end local v0    # "buf":[B
    .end local v13    # "r":I
    :try_start_4
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_4

    :catch_3
    move-exception v0

    .line 428
    :goto_4
    :try_start_5
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    .line 429
    nop

    .line 430
    :goto_5
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/16 v15, 0x0

    cmp-long v0, v13, v15

    if-lez v0, :cond_2

    .line 431
    return-object v1

    .line 430
    :cond_2
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v13, "Wallpaper gagal disalin"

    invoke-direct {v0, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 427
    :catchall_3
    move-exception v0

    move-object/from16 v12, p3

    :goto_6
    move-object v13, v0

    goto :goto_8

    .line 423
    :catch_5
    move-exception v0

    move-object/from16 v12, p3

    .line 424
    .local v0, "e":Ljava/io/IOException;
    :goto_7
    :try_start_6
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->delete()Z

    .line 425
    nop

    .end local v3    # "total":J
    .end local v5    # "done":J
    .end local v7    # "lastT":J
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v11    # "out":Ljava/io/OutputStream;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dst":Ljava/io/File;
    .end local p2    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .end local p3    # "msg":Ljava/lang/String;
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 427
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v3    # "total":J
    .restart local v5    # "done":J
    .restart local v7    # "lastT":J
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v11    # "out":Ljava/io/OutputStream;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dst":Ljava/io/File;
    .restart local p2    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .restart local p3    # "msg":Ljava/lang/String;
    :catchall_4
    move-exception v0

    goto :goto_6

    :goto_8
    :try_start_7
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_9

    :catch_6
    move-exception v0

    .line 428
    :goto_9
    :try_start_8
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_7

    goto :goto_a

    :catch_7
    move-exception v0

    .line 429
    :goto_a
    throw v13
.end method

.method static exifDeg(Ljava/lang/String;)I
    .locals 4
    .param p0, "path"    # Ljava/lang/String;

    .line 151
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/media/ExifInterface;

    invoke-direct {v1, p0}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    const-string v2, "Orientation"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    .local v1, "o":I
    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    const/16 v0, 0x5a

    goto :goto_0

    :cond_0
    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    const/16 v0, 0xb4

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    if-ne v1, v2, :cond_2

    const/16 v0, 0x10e

    :cond_2
    :goto_0
    return v0

    .line 153
    .end local v1    # "o":I
    :catchall_0
    move-exception v1

    .line 154
    .local v1, "e":Ljava/lang/Throwable;
    return v0
.end method

.method private static extOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;

    .line 400
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 401
    .local v0, "dot":I
    if-gez v0, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private static heavy(Ljava/lang/String;ZIIID)Z
    .locals 5
    .param p0, "mime"    # Ljava/lang/String;
    .param p1, "box"    # Z
    .param p2, "w"    # I
    .param p3, "h"    # I
    .param p4, "fps"    # I
    .param p5, "bps"    # D

    .line 209
    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 210
    :cond_0
    int-to-long v1, p2

    int-to-long v3, p3

    mul-long/2addr v1, v3

    const/16 v3, 0x18

    invoke-static {p4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-long v3, v3

    mul-long/2addr v1, v3

    const-wide/32 v3, 0x78a1400

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    return v0

    .line 211
    :cond_1
    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0xa00

    if-gt v1, v2, :cond_3

    const-wide v1, 0x417312d000000000L    # 2.0E7

    cmpl-double v1, p5, v1

    if-lez v1, :cond_2

    goto :goto_0

    .line 212
    :cond_2
    invoke-static {p0, p2, p3, p4}, Lid/desk/launcher/WallPrep;->hwDecodes(Ljava/lang/String;III)Z

    move-result v1

    xor-int/2addr v0, v1

    return v0

    .line 211
    :cond_3
    :goto_0
    return v0
.end method

.method private static hwDecodes(Ljava/lang/String;III)Z
    .locals 16
    .param p0, "mime"    # Ljava/lang/String;
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "fps"    # I

    .line 218
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    if-lez p3, :cond_0

    move/from16 v0, p3

    goto :goto_0

    :cond_0
    const/16 v0, 0x1e

    .line 219
    .local v0, "f":I
    :goto_0
    const/4 v4, 0x1

    :try_start_0
    new-instance v5, Landroid/media/MediaCodecList;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v5}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v5

    array-length v7, v5

    move v8, v6

    :goto_1
    if-ge v8, v7, :cond_a

    aget-object v9, v5, v8

    .line 220
    .local v9, "ci":Landroid/media/MediaCodecInfo;
    invoke-virtual {v9}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result v10

    if-eqz v10, :cond_1

    goto/16 :goto_5

    .line 221
    :cond_1
    const/4 v10, 0x0

    .line 222
    .local v10, "has":Z
    invoke-virtual {v9}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    move v13, v6

    :goto_2
    if-ge v13, v12, :cond_3

    aget-object v14, v11, v13

    .local v14, "t":Ljava/lang/String;
    invoke-virtual {v14, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_2

    const/4 v10, 0x1

    .end local v14    # "t":Ljava/lang/String;
    :cond_2
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 223
    :cond_3
    if-nez v10, :cond_4

    goto :goto_5

    .line 224
    :cond_4
    invoke-virtual {v9}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    .line 225
    .local v11, "n":Ljava/lang/String;
    const-string v12, "omx.google."

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_6

    const-string v12, "c2.android."

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_6

    const-string v12, ".sw."

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_6

    const-string v12, "software"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_3

    :cond_5
    move v12, v6

    goto :goto_4

    :cond_6
    :goto_3
    move v12, v4

    .line 226
    .local v12, "sw":Z
    :goto_4
    if-eqz v12, :cond_7

    goto :goto_5

    .line 227
    :cond_7
    invoke-virtual {v9, v1}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v13

    invoke-virtual {v13}, Landroid/media/MediaCodecInfo$CodecCapabilities;->getVideoCapabilities()Landroid/media/MediaCodecInfo$VideoCapabilities;

    move-result-object v13

    .line 228
    .local v13, "vc":Landroid/media/MediaCodecInfo$VideoCapabilities;
    if-eqz v13, :cond_9

    int-to-double v14, v0

    invoke-virtual {v13, v2, v3, v14, v15}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result v14

    if-nez v14, :cond_8

    int-to-double v14, v0

    invoke-virtual {v13, v3, v2, v14, v15}, Landroid/media/MediaCodecInfo$VideoCapabilities;->areSizeAndRateSupported(IID)Z

    move-result v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v14, :cond_9

    :cond_8
    return v4

    .line 219
    .end local v9    # "ci":Landroid/media/MediaCodecInfo;
    .end local v10    # "has":Z
    .end local v11    # "n":Ljava/lang/String;
    .end local v12    # "sw":Z
    .end local v13    # "vc":Landroid/media/MediaCodecInfo$VideoCapabilities;
    :cond_9
    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 230
    :cond_a
    return v6

    .line 231
    .end local v0    # "f":I
    :catchall_0
    move-exception v0

    .line 232
    .local v0, "e":Ljava/lang/Throwable;
    return v4
.end method

.method static info(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 20
    .param p0, "src"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 238
    const-string v0, "durationUs"

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    .line 240
    .local v1, "ex":Landroid/media/MediaExtractor;
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 241
    const/4 v2, 0x0

    .line 242
    .local v2, "vf":Landroid/media/MediaFormat;
    const-string v3, ""

    move-object v4, v3

    .line 243
    .local v4, "mime":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const-string v7, "video/"

    if-ge v5, v6, :cond_1

    .line 244
    :try_start_2
    invoke-virtual {v1, v5}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v6

    .line 245
    .local v6, "f":Landroid/media/MediaFormat;
    const-string v8, "mime"

    invoke-virtual {v6, v8}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 246
    .local v8, "m":Ljava/lang/String;
    if-eqz v8, :cond_0

    invoke-virtual {v8, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v9, :cond_0

    move-object v2, v6

    move-object v4, v8

    goto :goto_1

    .line 243
    .end local v6    # "f":Landroid/media/MediaFormat;
    .end local v8    # "m":Ljava/lang/String;
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 259
    .end local v2    # "vf":Landroid/media/MediaFormat;
    .end local v4    # "mime":Ljava/lang/String;
    .end local v5    # "i":I
    :catchall_0
    move-exception v0

    move-object v15, v1

    move-object v1, v0

    goto/16 :goto_8

    .line 248
    .restart local v2    # "vf":Landroid/media/MediaFormat;
    .restart local v4    # "mime":Ljava/lang/String;
    :cond_1
    :goto_1
    if-eqz v2, :cond_8

    .line 249
    :try_start_3
    const-string v5, "width"

    const/4 v6, 0x0

    invoke-static {v2, v5, v6}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v10

    .local v10, "w":I
    const-string v5, "height"

    invoke-static {v2, v5, v6}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v11

    .line 250
    .local v11, "h":I
    const-string v5, "rotation-degrees"

    invoke-static {v2, v5, v6}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v5

    rem-int/lit16 v5, v5, 0x168

    add-int/lit16 v5, v5, 0x168

    rem-int/lit16 v5, v5, 0x168

    .line 251
    .local v5, "rot":I
    const-string v8, "frame-rate"

    invoke-static {v2, v8, v6}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v6

    .line 252
    .local v6, "fps":I
    invoke-virtual {v2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v8, :cond_2

    :try_start_4
    invoke-virtual {v2, v0}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :cond_2
    const-wide/16 v8, 0x0

    :goto_2
    move-wide v13, v8

    .line 253
    .local v13, "durUs":J
    const-wide/32 v8, 0xf4240

    cmp-long v0, v13, v8

    if-lez v0, :cond_3

    :try_start_5
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    long-to-double v8, v8

    const-wide/high16 v15, 0x4020000000000000L    # 8.0

    mul-double/2addr v8, v15

    move-object v15, v1

    .end local v1    # "ex":Landroid/media/MediaExtractor;
    .local v15, "ex":Landroid/media/MediaExtractor;
    long-to-double v0, v13

    const-wide v16, 0x412e848000000000L    # 1000000.0

    div-double v0, v0, v16

    div-double/2addr v8, v0

    goto :goto_3

    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local v1    # "ex":Landroid/media/MediaExtractor;
    :cond_3
    move-object v15, v1

    .end local v1    # "ex":Landroid/media/MediaExtractor;
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    const-wide/16 v8, 0x0

    :goto_3
    move-wide/from16 v16, v8

    .line 254
    .local v16, "bps":D
    :try_start_6
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/WallPrep;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/WallPrep;->isBox(Ljava/lang/String;)Z

    move-result v9

    move-object v8, v4

    move v12, v6

    move-wide/from16 v18, v13

    .end local v13    # "durUs":J
    .local v18, "durUs":J
    move-wide/from16 v13, v16

    invoke-static/range {v8 .. v14}, Lid/desk/launcher/WallPrep;->heavy(Ljava/lang/String;ZIIID)Z

    move-result v0

    move v1, v0

    .line 255
    .local v1, "heavy":Z
    const-string v0, "video/avc"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "H.264"

    goto :goto_4

    :cond_4
    const-string v0, "video/hevc"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "H.265"

    goto :goto_4

    :cond_5
    invoke-virtual {v4, v7, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_4
    move-object v3, v0

    .line 256
    .local v3, "codec":Ljava/lang/String;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "w"

    rem-int/lit16 v8, v5, 0xb4

    if-nez v8, :cond_6

    move v8, v10

    goto :goto_5

    :cond_6
    move v8, v11

    :goto_5
    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "h"

    rem-int/lit16 v8, v5, 0xb4

    if-nez v8, :cond_7

    move v8, v11

    goto :goto_6

    :cond_7
    move v8, v10

    :goto_6
    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "fps"

    invoke-virtual {v0, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "codec"

    invoke-virtual {v0, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "durMs"

    const-wide/16 v8, 0x3e8

    div-long v13, v18, v8

    .line 257
    invoke-virtual {v0, v7, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "mbps"

    const-wide v8, 0x40f86a0000000000L    # 100000.0

    div-double v8, v16, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-double v8, v8

    const-wide/high16 v12, 0x4024000000000000L    # 10.0

    div-double/2addr v8, v12

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-result-object v0

    const-string v7, "heavy"

    invoke-virtual {v0, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 259
    :try_start_7
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    .line 256
    :goto_7
    return-object v7

    .line 248
    .end local v3    # "codec":Ljava/lang/String;
    .end local v5    # "rot":I
    .end local v6    # "fps":I
    .end local v10    # "w":I
    .end local v11    # "h":I
    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .end local v16    # "bps":D
    .end local v18    # "durUs":J
    .local v1, "ex":Landroid/media/MediaExtractor;
    :cond_8
    move-object v15, v1

    .end local v1    # "ex":Landroid/media/MediaExtractor;
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    :try_start_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Tidak ada trek video"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .end local p0    # "src":Ljava/io/File;
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 259
    .end local v2    # "vf":Landroid/media/MediaFormat;
    .end local v4    # "mime":Ljava/lang/String;
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local p0    # "src":Ljava/io/File;
    :catchall_2
    move-exception v0

    move-object v1, v0

    goto :goto_8

    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local v1    # "ex":Landroid/media/MediaExtractor;
    :catchall_3
    move-exception v0

    move-object v15, v1

    move-object v1, v0

    .end local v1    # "ex":Landroid/media/MediaExtractor;
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    :goto_8
    :try_start_9
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_9

    :catchall_4
    move-exception v0

    .line 260
    :goto_9
    throw v1
.end method

.method private static intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I
    .locals 2
    .param p0, "f"    # Landroid/media/MediaFormat;
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "def"    # I

    .line 393
    invoke-virtual {p0, p1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return p2

    .line 394
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 395
    .local v0, "e":Ljava/lang/Exception;
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/media/MediaFormat;->getFloat(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return v1

    :catch_1
    move-exception v1

    .local v1, "e2":Ljava/lang/Exception;
    return p2
.end method

.method private static isBox(Ljava/lang/String;)Z
    .locals 1
    .param p0, "ext"    # Ljava/lang/String;

    .line 204
    const-string v0, "mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "m4v"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "mov"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "3gp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method static optimized(Ljava/io/File;)Z
    .locals 2
    .param p0, "f"    # Ljava/io/File;

    .line 62
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".o."

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method static prepare(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;)Ljava/io/File;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "src"    # Ljava/io/File;
    .param p2, "dir"    # Ljava/io/File;
    .param p3, "pr"    # Lid/desk/launcher/WallPrep$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lid/desk/launcher/WallPrep;->prepare(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Z)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static prepare(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Z)Ljava/io/File;
    .locals 11
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "src"    # Ljava/io/File;
    .param p2, "dir"    # Ljava/io/File;
    .param p3, "pr"    # Lid/desk/launcher/WallPrep$Progress;
    .param p4, "force"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Folder wallpaper tidak bisa dibuat"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 71
    .local v0, "name":Ljava/lang/String;
    invoke-static {v0}, Lid/desk/launcher/WallPrep;->extOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 72
    .local v7, "ext":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wall_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 73
    .local v8, "base":Ljava/lang/String;
    invoke-static {v0}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "video/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    .line 74
    .local v9, "video":Z
    const/4 v10, 0x0

    .line 76
    .local v10, "out":Ljava/io/File;
    if-eqz v9, :cond_2

    move-object v1, p1

    move-object v2, p2

    move-object v3, v8

    move-object v4, v7

    move-object v5, p3

    move v6, p4

    :try_start_0
    invoke-static/range {v1 .. v6}, Lid/desk/launcher/WallPrep;->prepareVideo(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lid/desk/launcher/WallPrep$Progress;Z)Ljava/io/File;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, v8

    move-object v5, v7

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lid/desk/launcher/WallPrep;->prepareImage(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lid/desk/launcher/WallPrep$Progress;)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    .end local v10    # "out":Ljava/io/File;
    .local v1, "out":Ljava/io/File;
    :goto_1
    goto :goto_2

    .line 77
    .end local v1    # "out":Ljava/io/File;
    .restart local v10    # "out":Ljava/io/File;
    :catchall_0
    move-exception v1

    .line 78
    .local v1, "e":Ljava/lang/Throwable;
    const/4 v2, 0x0

    move-object v1, v2

    .line 80
    .end local v10    # "out":Ljava/io/File;
    .local v1, "out":Ljava/io/File;
    :goto_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_3

    return-object v1

    .line 81
    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 82
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 83
    .local v2, "parent":Ljava/io/File;
    if-eqz v2, :cond_5

    invoke-virtual {v2, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    return-object p1

    .line 84
    :cond_5
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".raw"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, ""

    goto :goto_3

    :cond_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_3
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "Menyalin wallpaper"

    invoke-static {p1, v3, p3, v4}, Lid/desk/launcher/WallPrep;->copy(Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    return-object v3
.end method

.method private static prepareImage(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lid/desk/launcher/WallPrep$Progress;)Ljava/io/File;
    .locals 38
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "src"    # Ljava/io/File;
    .param p2, "dir"    # Ljava/io/File;
    .param p3, "base"    # Ljava/lang/String;
    .param p4, "ext"    # Ljava/lang/String;
    .param p5, "pr"    # Lid/desk/launcher/WallPrep$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    const-string v0, "gif"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "Menyalin wallpaper"

    if-eqz v0, :cond_0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/32 v9, 0x1900000

    cmp-long v0, v7, v9

    if-gtz v0, :cond_0

    .line 91
    new-instance v0, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".o.gif"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v0, v5, v6}, Lid/desk/launcher/WallPrep;->copy(Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 93
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    .line 94
    .local v7, "path":Ljava/lang/String;
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v8, v0

    .line 95
    .local v8, "o":Landroid/graphics/BitmapFactory$Options;
    const/4 v9, 0x1

    iput-boolean v9, v8, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 96
    invoke-static {v7, v8}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 97
    iget v0, v8, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v0, :cond_19

    iget v0, v8, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v0, :cond_19

    .line 98
    iget v10, v8, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .local v10, "rawW":I
    iget v11, v8, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 99
    .local v11, "rawH":I
    invoke-static {v7}, Lid/desk/launcher/WallPrep;->exifDeg(Ljava/lang/String;)I

    move-result v12

    .line 100
    .local v12, "deg":I
    const/16 v0, 0x5a

    const/4 v13, 0x0

    if-eq v12, v0, :cond_2

    const/16 v0, 0x10e

    if-ne v12, v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v13

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v9

    :goto_1
    move v14, v0

    .line 101
    .local v14, "swap":Z
    if-eqz v14, :cond_3

    move v0, v11

    goto :goto_2

    :cond_3
    move v0, v10

    :goto_2
    move v15, v0

    .local v15, "w":I
    if-eqz v14, :cond_4

    move v0, v10

    goto :goto_3

    :cond_4
    move v0, v11

    :goto_3
    move/from16 v16, v0

    .line 103
    .local v16, "h":I
    invoke-static/range {p0 .. p0}, Lid/desk/launcher/WallPrep;->screen(Landroid/content/Context;)[I

    move-result-object v17

    .line 104
    .local v17, "sc":[I
    aget v0, v17, v13

    move/from16 v19, v14

    .end local v14    # "swap":Z
    .local v19, "swap":Z
    int-to-double v13, v0

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    .end local v7    # "path":Ljava/lang/String;
    .end local v8    # "o":Landroid/graphics/BitmapFactory$Options;
    .local v20, "path":Ljava/lang/String;
    .local v21, "o":Landroid/graphics/BitmapFactory$Options;
    int-to-double v7, v15

    div-double/2addr v13, v7

    aget v0, v17, v9

    int-to-double v7, v0

    move/from16 v23, v11

    move/from16 v9, v16

    move/from16 v16, v10

    .end local v10    # "rawW":I
    .end local v11    # "rawH":I
    .local v9, "h":I
    .local v16, "rawW":I
    .local v23, "rawH":I
    int-to-double v10, v9

    div-double/2addr v7, v10

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    const-wide v10, 0x3ff2666666666666L    # 1.15

    mul-double/2addr v7, v10

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    invoke-static {v10, v11, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    .line 105
    .local v7, "s":D
    invoke-static {v15, v9}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-double v10, v0

    const-wide v13, 0x40b7700000000000L    # 6000.0

    div-double/2addr v13, v10

    invoke-static {v7, v8, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    .line 106
    const-string v10, "jpg"

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v11, "png"

    const-string v13, "jpeg"

    if-nez v0, :cond_6

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "webp"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v0, 0x1

    :goto_5
    move v14, v0

    .line 107
    .local v14, "plain":Z
    move-object/from16 v24, v11

    const-string v11, ".o."

    if-nez v12, :cond_7

    if-eqz v14, :cond_7

    invoke-static {v15, v9}, Ljava/lang/Math;->max(II)I

    move-result v0

    move/from16 v25, v14

    .end local v14    # "plain":Z
    .local v25, "plain":Z
    const/16 v14, 0x2000

    if-gt v0, v14, :cond_8

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v26

    const-wide/32 v28, 0x2800000

    cmp-long v0, v26, v28

    if-gtz v0, :cond_8

    .line 108
    new-instance v0, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v2, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v0, v5, v6}, Lid/desk/launcher/WallPrep;->copy(Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 107
    .end local v25    # "plain":Z
    .restart local v14    # "plain":Z
    :cond_7
    move/from16 v25, v14

    .line 111
    .end local v14    # "plain":Z
    .restart local v25    # "plain":Z
    :cond_8
    if-eqz v5, :cond_9

    const/4 v0, -0x1

    const-string v6, "Mengecilkan gambar"

    invoke-interface {v5, v0, v6}, Lid/desk/launcher/WallPrep$Progress;->on(ILjava/lang/String;)V

    .line 112
    :cond_9
    int-to-double v0, v15

    mul-double/2addr v0, v7

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v6

    .local v6, "tw":I
    int-to-double v1, v9

    mul-double/2addr v1, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 113
    .local v2, "th":I
    if-eqz v19, :cond_a

    move v0, v2

    goto :goto_6

    :cond_a
    move v0, v6

    :goto_6
    move v14, v0

    .local v14, "rtw":I
    if-eqz v19, :cond_b

    move v0, v6

    goto :goto_7

    :cond_b
    move v0, v2

    :goto_7
    move/from16 v22, v0

    .line 114
    .local v22, "rth":I
    const/4 v0, 0x1

    .line 115
    .local v0, "sample":I
    :goto_8
    mul-int/lit8 v26, v0, 0x2

    div-int v1, v16, v26

    if-lt v1, v14, :cond_c

    mul-int/lit8 v1, v0, 0x2

    div-int v1, v23, v1

    move/from16 v26, v2

    move/from16 v2, v22

    .end local v22    # "rth":I
    .local v2, "rth":I
    .local v26, "th":I
    if-lt v1, v2, :cond_d

    mul-int/lit8 v0, v0, 0x2

    move/from16 v22, v2

    move/from16 v2, v26

    const/4 v1, 0x1

    goto :goto_8

    .end local v26    # "th":I
    .local v2, "th":I
    .restart local v22    # "rth":I
    :cond_c
    move/from16 v26, v2

    move/from16 v2, v22

    .line 116
    .end local v22    # "rth":I
    .local v2, "rth":I
    .restart local v26    # "th":I
    :cond_d
    const/4 v1, 0x0

    .line 117
    .local v1, "bmp":Landroid/graphics/Bitmap;
    const/16 v22, 0x0

    move/from16 v5, v22

    move/from16 v22, v2

    move-object v2, v1

    move v1, v0

    .end local v0    # "sample":I
    .local v1, "sample":I
    .local v2, "bmp":Landroid/graphics/Bitmap;
    .local v5, "i":I
    .restart local v22    # "rth":I
    :goto_9
    const/16 v0, 0x8

    if-ge v5, v0, :cond_f

    if-nez v2, :cond_f

    .line 118
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object/from16 v28, v0

    .line 119
    .local v28, "d":Landroid/graphics/BitmapFactory$Options;
    move/from16 v35, v6

    move-object/from16 v6, v28

    .end local v28    # "d":Landroid/graphics/BitmapFactory$Options;
    .local v6, "d":Landroid/graphics/BitmapFactory$Options;
    .local v35, "tw":I
    iput v1, v6, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 120
    move-wide/from16 v36, v7

    move-object/from16 v7, v20

    .end local v20    # "path":Ljava/lang/String;
    .local v7, "path":Ljava/lang/String;
    .local v36, "s":D
    :try_start_0
    invoke-static {v7, v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v0

    .end local v2    # "bmp":Landroid/graphics/Bitmap;
    .local v0, "bmp":Landroid/graphics/Bitmap;
    goto :goto_a

    .end local v0    # "bmp":Landroid/graphics/Bitmap;
    .restart local v2    # "bmp":Landroid/graphics/Bitmap;
    :catch_0
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .local v0, "e":Ljava/lang/OutOfMemoryError;
    const/4 v2, 0x0

    .line 121
    .end local v0    # "e":Ljava/lang/OutOfMemoryError;
    :goto_a
    if-nez v2, :cond_e

    mul-int/lit8 v1, v1, 0x2

    .line 117
    .end local v6    # "d":Landroid/graphics/BitmapFactory$Options;
    :cond_e
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v20, v7

    move/from16 v6, v35

    move-wide/from16 v7, v36

    goto :goto_9

    .end local v35    # "tw":I
    .end local v36    # "s":D
    .local v6, "tw":I
    .local v7, "s":D
    .restart local v20    # "path":Ljava/lang/String;
    :cond_f
    move/from16 v35, v6

    move-wide/from16 v36, v7

    move-object/from16 v7, v20

    .line 123
    .end local v5    # "i":I
    .end local v6    # "tw":I
    .end local v20    # "path":Ljava/lang/String;
    .local v7, "path":Ljava/lang/String;
    .restart local v35    # "tw":I
    .restart local v36    # "s":D
    if-eqz v2, :cond_18

    .line 125
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    const/16 v27, 0x1

    goto :goto_b

    :cond_10
    const/16 v27, 0x0

    :goto_b
    move/from16 v5, v27

    .line 126
    .local v5, "alpha":Z
    int-to-float v0, v14

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v0, v6

    .line 127
    .local v6, "f":F
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    move-object v8, v0

    .line 128
    .local v8, "mx":Landroid/graphics/Matrix;
    const v0, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v6, v0

    if-gez v0, :cond_11

    invoke-virtual {v8, v6, v6}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 129
    :cond_11
    if-eqz v12, :cond_12

    int-to-float v0, v12

    invoke-virtual {v8, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 130
    :cond_12
    invoke-virtual {v8}, Landroid/graphics/Matrix;->isIdentity()Z

    move-result v0

    if-nez v0, :cond_14

    .line 131
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v31

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v32

    const/16 v34, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v28, v2

    move-object/from16 v33, v8

    invoke-static/range {v28 .. v34}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 132
    .local v0, "b2":Landroid/graphics/Bitmap;
    if-eq v0, v2, :cond_13

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 133
    :cond_13
    move-object v2, v0

    .line 135
    .end local v0    # "b2":Landroid/graphics/Bitmap;
    :cond_14
    new-instance v0, Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    if-eqz v5, :cond_15

    move-object/from16 v10, v24

    :cond_15
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v11, p2

    invoke-direct {v0, v11, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v10, v0

    .line 136
    .local v10, "dst":Ljava/io/File;
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move/from16 v18, v1

    .end local v1    # "sample":I
    .local v18, "sample":I
    const/high16 v1, 0x10000

    invoke-direct {v0, v13, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-object v1, v0

    .line 137
    .local v1, "os":Ljava/io/OutputStream;
    const/4 v13, 0x0

    .line 139
    .local v13, "ok":Z
    if-eqz v5, :cond_16

    :try_start_1
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    goto :goto_c

    :cond_16
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    :goto_c
    const/16 v3, 0x5c

    invoke-virtual {v2, v0, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v0

    move v13, v0

    .line 140
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 142
    :try_start_2
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_d

    :catch_1
    move-exception v0

    .line 143
    :goto_d
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 144
    nop

    .line 145
    if-eqz v13, :cond_17

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v27

    const-wide/16 v29, 0x0

    cmp-long v0, v27, v29

    if-lez v0, :cond_17

    .line 146
    return-object v10

    .line 145
    :cond_17
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v3, "Gambar gagal disimpan"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 142
    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_e

    :catch_2
    move-exception v0

    .line 143
    :goto_e
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 144
    throw v3

    .line 123
    .end local v5    # "alpha":Z
    .end local v6    # "f":F
    .end local v8    # "mx":Landroid/graphics/Matrix;
    .end local v10    # "dst":Ljava/io/File;
    .end local v13    # "ok":Z
    .end local v18    # "sample":I
    .local v1, "sample":I
    :cond_18
    move/from16 v18, v1

    .end local v1    # "sample":I
    .restart local v18    # "sample":I
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Gambar terlalu besar atau rusak"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    .end local v2    # "bmp":Landroid/graphics/Bitmap;
    .end local v9    # "h":I
    .end local v12    # "deg":I
    .end local v14    # "rtw":I
    .end local v15    # "w":I
    .end local v16    # "rawW":I
    .end local v17    # "sc":[I
    .end local v18    # "sample":I
    .end local v19    # "swap":Z
    .end local v21    # "o":Landroid/graphics/BitmapFactory$Options;
    .end local v22    # "rth":I
    .end local v23    # "rawH":I
    .end local v25    # "plain":Z
    .end local v26    # "th":I
    .end local v35    # "tw":I
    .end local v36    # "s":D
    .local v8, "o":Landroid/graphics/BitmapFactory$Options;
    :cond_19
    move-object v11, v2

    move-object/from16 v21, v8

    .end local v8    # "o":Landroid/graphics/BitmapFactory$Options;
    .restart local v21    # "o":Landroid/graphics/BitmapFactory$Options;
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Gambar tidak bisa dibaca"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static prepareVideo(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lid/desk/launcher/WallPrep$Progress;Z)Ljava/io/File;
    .locals 32
    .param p0, "src"    # Ljava/io/File;
    .param p1, "dir"    # Ljava/io/File;
    .param p2, "base"    # Ljava/lang/String;
    .param p3, "ext"    # Ljava/lang/String;
    .param p4, "pr"    # Lid/desk/launcher/WallPrep$Progress;
    .param p5, "force"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v14, p4

    const-string v0, "durationUs"

    new-instance v3, Landroid/media/MediaExtractor;

    invoke-direct {v3}, Landroid/media/MediaExtractor;-><init>()V

    move-object v15, v3

    .line 162
    .local v15, "ex":Landroid/media/MediaExtractor;
    const/4 v3, 0x0

    .line 164
    .local v3, "dst":Ljava/io/File;
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Landroid/media/MediaExtractor;->setDataSource(Ljava/lang/String;)V

    .line 165
    const/4 v4, -0x1

    .line 166
    .local v4, "vt":I
    const/4 v5, 0x0

    .line 167
    .local v5, "vf":Landroid/media/MediaFormat;
    const-string v6, ""

    .line 168
    .local v6, "mime":Ljava/lang/String;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_0
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v8

    if-ge v7, v8, :cond_1

    .line 169
    invoke-virtual {v15, v7}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v8

    .line 170
    .local v8, "f":Landroid/media/MediaFormat;
    const-string v9, "mime"

    invoke-virtual {v8, v9}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 171
    .local v9, "m":Ljava/lang/String;
    if-eqz v9, :cond_0

    const-string v10, "video/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    move v4, v7

    move-object v5, v8

    move-object v6, v9

    move v13, v4

    move-object v12, v5

    move-object/from16 v23, v6

    goto :goto_1

    .line 168
    .end local v8    # "f":Landroid/media/MediaFormat;
    .end local v9    # "m":Ljava/lang/String;
    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    move v13, v4

    move-object v12, v5

    move-object/from16 v23, v6

    .line 173
    .end local v4    # "vt":I
    .end local v5    # "vf":Landroid/media/MediaFormat;
    .end local v6    # "mime":Ljava/lang/String;
    .end local v7    # "i":I
    .local v12, "vf":Landroid/media/MediaFormat;
    .local v13, "vt":I
    .local v23, "mime":Ljava/lang/String;
    :goto_1
    if-ltz v13, :cond_a

    if-eqz v12, :cond_a

    .line 174
    const-string v4, "width"

    const/4 v5, 0x0

    invoke-static {v12, v4, v5}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v4

    move/from16 v24, v4

    .local v24, "w":I
    const-string v4, "height"

    invoke-static {v12, v4, v5}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v4

    move/from16 v25, v4

    .line 175
    .local v25, "h":I
    if-lez v24, :cond_9

    if-lez v25, :cond_9

    .line 176
    const-string v4, "rotation-degrees"

    invoke-static {v12, v4, v5}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v4

    rem-int/lit16 v4, v4, 0x168

    add-int/lit16 v4, v4, 0x168

    rem-int/lit16 v4, v4, 0x168

    .line 177
    .local v4, "rot":I
    rem-int/lit8 v6, v4, 0x5a

    if-eqz v6, :cond_2

    const/4 v4, 0x0

    :cond_2
    move/from16 v26, v4

    .line 178
    .end local v4    # "rot":I
    .local v26, "rot":I
    const-string v4, "frame-rate"

    invoke-static {v12, v4, v5}, Lid/desk/launcher/WallPrep;->intKey(Landroid/media/MediaFormat;Ljava/lang/String;I)I

    move-result v20

    .line 179
    .local v20, "fps":I
    invoke-virtual {v12, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    const-wide/16 v27, 0x0

    if-eqz v4, :cond_3

    invoke-virtual {v12, v0}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_2

    :cond_3
    move-wide/from16 v6, v27

    :goto_2
    move-wide v10, v6

    .line 180
    .local v10, "durUs":J
    const-wide/32 v6, 0xf4240

    cmp-long v0, v10, v6

    if-lez v0, :cond_4

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-double v6, v6

    const-wide/high16 v8, 0x4020000000000000L    # 8.0

    mul-double/2addr v6, v8

    long-to-double v8, v10

    const-wide v16, 0x412e848000000000L    # 1000000.0

    div-double v8, v8, v16

    div-double/2addr v6, v8

    goto :goto_3

    :cond_4
    const-wide/16 v6, 0x0

    :goto_3
    move-wide/from16 v21, v6

    .line 182
    .local v21, "bps":D
    invoke-static/range {p3 .. p3}, Lid/desk/launcher/WallPrep;->isBox(Ljava/lang/String;)Z

    move-result v17

    .line 183
    .local v17, "box":Z
    move-object/from16 v16, v23

    move/from16 v18, v24

    move/from16 v19, v25

    invoke-static/range {v16 .. v22}, Lid/desk/launcher/WallPrep;->heavy(Ljava/lang/String;ZIIID)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move/from16 v16, v0

    .line 184
    .local v16, "heavy":Z
    if-nez p5, :cond_6

    if-nez v16, :cond_6

    :try_start_1
    new-instance v0, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".o."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v5
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v5, :cond_5

    :try_start_2
    const-string v5, "mp4"
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    goto :goto_4

    :cond_5
    move-object/from16 v5, p3

    :goto_4
    :try_start_3
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "Menyalin wallpaper"
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v9, p0

    :try_start_4
    invoke-static {v9, v0, v14, v4}, Lid/desk/launcher/WallPrep;->copy(Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 199
    :try_start_5
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    .line 184
    :goto_5
    return-object v4

    .line 199
    .end local v10    # "durUs":J
    .end local v12    # "vf":Landroid/media/MediaFormat;
    .end local v13    # "vt":I
    .end local v16    # "heavy":Z
    .end local v17    # "box":Z
    .end local v20    # "fps":I
    .end local v21    # "bps":D
    .end local v23    # "mime":Ljava/lang/String;
    .end local v24    # "w":I
    .end local v25    # "h":I
    .end local v26    # "rot":I
    :catchall_1
    move-exception v0

    move-object/from16 v9, p0

    goto/16 :goto_7

    .line 195
    :catch_0
    move-exception v0

    move-object/from16 v9, p0

    goto/16 :goto_8

    .line 192
    :catch_1
    move-exception v0

    move-object/from16 v9, p0

    goto/16 :goto_9

    .line 184
    .restart local v10    # "durUs":J
    .restart local v12    # "vf":Landroid/media/MediaFormat;
    .restart local v13    # "vt":I
    .restart local v16    # "heavy":Z
    .restart local v17    # "box":Z
    .restart local v20    # "fps":I
    .restart local v21    # "bps":D
    .restart local v23    # "mime":Ljava/lang/String;
    .restart local v24    # "w":I
    .restart local v25    # "h":I
    .restart local v26    # "rot":I
    :cond_6
    move-object/from16 v9, p0

    .line 186
    if-eqz v14, :cond_7

    :try_start_6
    const-string v0, "Mengoptimalkan video"

    invoke-interface {v14, v5, v0}, Lid/desk/launcher/WallPrep$Progress;->on(ILjava/lang/String;)V

    .line 187
    :cond_7
    new-instance v0, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".o.t.mp4"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    move-object/from16 v18, v0

    .line 188
    .end local v3    # "dst":Ljava/io/File;
    .local v18, "dst":Ljava/io/File;
    :try_start_7
    invoke-virtual {v15, v13}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 189
    move-object v3, v15

    move-object v4, v12

    move-object/from16 v5, v23

    move/from16 v6, v24

    move/from16 v7, v25

    move/from16 v8, v26

    move/from16 v9, v20

    move-wide/from16 v29, v10

    .end local v10    # "durUs":J
    .local v29, "durUs":J
    move-object/from16 v19, v12

    .end local v12    # "vf":Landroid/media/MediaFormat;
    .local v19, "vf":Landroid/media/MediaFormat;
    move-object/from16 v12, v18

    move/from16 v31, v13

    .end local v13    # "vt":I
    .local v31, "vt":I
    move-object/from16 v13, p4

    invoke-static/range {v3 .. v13}, Lid/desk/launcher/WallPrep;->transcode(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;Ljava/lang/String;IIIIJLjava/io/File;Lid/desk/launcher/WallPrep$Progress;)V

    .line 190
    invoke-virtual/range {v18 .. v18}, Ljava/io/File;->length()J

    move-result-wide v3
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    cmp-long v0, v3, v27

    if-lez v0, :cond_8

    .line 191
    nop

    .line 199
    :try_start_8
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    .line 191
    :goto_6
    return-object v18

    .line 190
    :cond_8
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Hasil video kosong"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .end local v18    # "dst":Ljava/io/File;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dir":Ljava/io/File;
    .end local p2    # "base":Ljava/lang/String;
    .end local p3    # "ext":Ljava/lang/String;
    .end local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .end local p5    # "force":Z
    throw v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 199
    .end local v16    # "heavy":Z
    .end local v17    # "box":Z
    .end local v19    # "vf":Landroid/media/MediaFormat;
    .end local v20    # "fps":I
    .end local v21    # "bps":D
    .end local v23    # "mime":Ljava/lang/String;
    .end local v24    # "w":I
    .end local v25    # "h":I
    .end local v26    # "rot":I
    .end local v29    # "durUs":J
    .end local v31    # "vt":I
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local v18    # "dst":Ljava/io/File;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dir":Ljava/io/File;
    .restart local p2    # "base":Ljava/lang/String;
    .restart local p3    # "ext":Ljava/lang/String;
    .restart local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .restart local p5    # "force":Z
    :catchall_3
    move-exception v0

    move-object v4, v0

    move-object/from16 v3, v18

    goto :goto_a

    .line 195
    :catch_2
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_8

    .line 192
    :catch_3
    move-exception v0

    move-object/from16 v3, v18

    goto :goto_9

    .line 175
    .end local v18    # "dst":Ljava/io/File;
    .restart local v3    # "dst":Ljava/io/File;
    .restart local v12    # "vf":Landroid/media/MediaFormat;
    .restart local v13    # "vt":I
    .restart local v23    # "mime":Ljava/lang/String;
    .restart local v24    # "w":I
    .restart local v25    # "h":I
    :cond_9
    move-object/from16 v19, v12

    move/from16 v31, v13

    .end local v12    # "vf":Landroid/media/MediaFormat;
    .end local v13    # "vt":I
    .restart local v19    # "vf":Landroid/media/MediaFormat;
    .restart local v31    # "vt":I
    :try_start_a
    new-instance v0, Ljava/io/IOException;

    const-string v4, "Ukuran video tidak terbaca"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v3    # "dst":Ljava/io/File;
    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dir":Ljava/io/File;
    .end local p2    # "base":Ljava/lang/String;
    .end local p3    # "ext":Ljava/lang/String;
    .end local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .end local p5    # "force":Z
    throw v0

    .line 173
    .end local v19    # "vf":Landroid/media/MediaFormat;
    .end local v24    # "w":I
    .end local v25    # "h":I
    .end local v31    # "vt":I
    .restart local v3    # "dst":Ljava/io/File;
    .restart local v12    # "vf":Landroid/media/MediaFormat;
    .restart local v13    # "vt":I
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dir":Ljava/io/File;
    .restart local p2    # "base":Ljava/lang/String;
    .restart local p3    # "ext":Ljava/lang/String;
    .restart local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .restart local p5    # "force":Z
    :cond_a
    move-object/from16 v19, v12

    move/from16 v31, v13

    .end local v12    # "vf":Landroid/media/MediaFormat;
    .end local v13    # "vt":I
    .restart local v19    # "vf":Landroid/media/MediaFormat;
    .restart local v31    # "vt":I
    new-instance v0, Ljava/io/IOException;

    const-string v4, "Tidak ada trek video"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v3    # "dst":Ljava/io/File;
    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dir":Ljava/io/File;
    .end local p2    # "base":Ljava/lang/String;
    .end local p3    # "ext":Ljava/lang/String;
    .end local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .end local p5    # "force":Z
    throw v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 199
    .end local v19    # "vf":Landroid/media/MediaFormat;
    .end local v23    # "mime":Ljava/lang/String;
    .end local v31    # "vt":I
    .restart local v3    # "dst":Ljava/io/File;
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dir":Ljava/io/File;
    .restart local p2    # "base":Ljava/lang/String;
    .restart local p3    # "ext":Ljava/lang/String;
    .restart local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .restart local p5    # "force":Z
    :catchall_4
    move-exception v0

    :goto_7
    move-object v4, v0

    goto :goto_a

    .line 195
    :catch_4
    move-exception v0

    .line 196
    .local v0, "e":Ljava/lang/RuntimeException;
    :goto_8
    if-eqz v3, :cond_b

    :try_start_b
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 197
    :cond_b
    new-instance v4, Ljava/io/IOException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v3    # "dst":Ljava/io/File;
    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dir":Ljava/io/File;
    .end local p2    # "base":Ljava/lang/String;
    .end local p3    # "ext":Ljava/lang/String;
    .end local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .end local p5    # "force":Z
    throw v4

    .line 192
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .restart local v3    # "dst":Ljava/io/File;
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dir":Ljava/io/File;
    .restart local p2    # "base":Ljava/lang/String;
    .restart local p3    # "ext":Ljava/lang/String;
    .restart local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .restart local p5    # "force":Z
    :catch_5
    move-exception v0

    .line 193
    .local v0, "e":Ljava/io/IOException;
    :goto_9
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 194
    :cond_c
    nop

    .end local v3    # "dst":Ljava/io/File;
    .end local v15    # "ex":Landroid/media/MediaExtractor;
    .end local p0    # "src":Ljava/io/File;
    .end local p1    # "dir":Ljava/io/File;
    .end local p2    # "base":Ljava/lang/String;
    .end local p3    # "ext":Ljava/lang/String;
    .end local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .end local p5    # "force":Z
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 199
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v3    # "dst":Ljava/io/File;
    .restart local v15    # "ex":Landroid/media/MediaExtractor;
    .restart local p0    # "src":Ljava/io/File;
    .restart local p1    # "dir":Ljava/io/File;
    .restart local p2    # "base":Ljava/lang/String;
    .restart local p3    # "ext":Ljava/lang/String;
    .restart local p4    # "pr":Lid/desk/launcher/WallPrep$Progress;
    .restart local p5    # "force":Z
    :goto_a
    :try_start_c
    invoke-virtual {v15}, Landroid/media/MediaExtractor;->release()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_b

    :catchall_5
    move-exception v0

    .line 200
    :goto_b
    throw v4
.end method

.method private static screen(Landroid/content/Context;)[I
    .locals 4
    .param p0, "c"    # Landroid/content/Context;

    .line 405
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 406
    .local v0, "dm":Landroid/util/DisplayMetrics;
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 407
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    filled-new-array {v1, v2}, [I

    move-result-object v1

    return-object v1
.end method

.method private static transcode(Landroid/media/MediaExtractor;Landroid/media/MediaFormat;Ljava/lang/String;IIIIJLjava/io/File;Lid/desk/launcher/WallPrep$Progress;)V
    .locals 53
    .param p0, "ex"    # Landroid/media/MediaExtractor;
    .param p1, "vf"    # Landroid/media/MediaFormat;
    .param p2, "mime"    # Ljava/lang/String;
    .param p3, "w"    # I
    .param p4, "h"    # I
    .param p5, "rot"    # I
    .param p6, "fps"    # I
    .param p7, "durUs"    # J
    .param p9, "dst"    # Ljava/io/File;
    .param p10, "pr"    # Lid/desk/launcher/WallPrep$Progress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 265
    move-object/from16 v1, p1

    move/from16 v2, p5

    move/from16 v3, p6

    move-wide/from16 v4, p7

    move-object/from16 v6, p10

    const-string v0, "video/avc"

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-double v7, v7

    const-wide/high16 v9, 0x409e000000000000L    # 1920.0

    div-double/2addr v9, v7

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-double v7, v7

    const-wide v11, 0x4090e00000000000L    # 1080.0

    div-double/2addr v11, v7

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    .line 266
    .local v7, "k":D
    move/from16 v9, p3

    int-to-double v10, v9

    mul-double/2addr v10, v7

    invoke-static {v10, v11}, Lid/desk/launcher/WallPrep;->align16(D)I

    move-result v10

    move/from16 v11, p4

    .local v10, "ow":I
    int-to-double v12, v11

    mul-double/2addr v12, v7

    invoke-static {v12, v13}, Lid/desk/launcher/WallPrep;->align16(D)I

    move-result v12

    .line 267
    .local v12, "oh":I
    const/16 v13, 0x1e

    if-gtz v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v13, v3}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 268
    .local v13, "ofps":I
    :goto_0
    int-to-double v14, v10

    move-wide/from16 v16, v7

    .end local v7    # "k":D
    .local v16, "k":D
    int-to-double v7, v12

    mul-double/2addr v14, v7

    int-to-double v7, v13

    mul-double/2addr v14, v7

    const-wide v7, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double/2addr v14, v7

    const-wide v7, 0x41612a8800000000L    # 9000000.0

    invoke-static {v7, v8, v14, v15}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    const-wide v14, 0x4136e36000000000L    # 1500000.0

    invoke-static {v14, v15, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    double-to-int v7, v7

    .line 269
    .local v7, "br":I
    const-wide v14, 0x412e848000000000L    # 1000000.0

    int-to-double v8, v13

    div-double/2addr v14, v8

    const-wide v8, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v14, v8

    double-to-long v8, v14

    .line 270
    .local v8, "minGap":J
    const-wide/16 v14, 0x0

    cmp-long v18, v4, v14

    const-wide/32 v14, 0xaba9500

    if-lez v18, :cond_1

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v21

    goto :goto_1

    :cond_1
    move-wide/from16 v21, v14

    .line 272
    .local v21, "span":J
    :goto_1
    const/16 v18, 0x0

    .local v18, "dec":Landroid/media/MediaCodec;
    const/16 v23, 0x0

    .line 273
    .local v23, "enc":Landroid/media/MediaCodec;
    const/16 v24, 0x0

    .line 274
    .local v24, "mux":Landroid/media/MediaMuxer;
    const/16 v25, 0x0

    .line 275
    .local v25, "gin":Lid/desk/launcher/WallPrep$GlIn;
    const/16 v26, 0x0

    .line 276
    .local v26, "gout":Lid/desk/launcher/WallPrep$GlOut;
    const/16 v27, 0x0

    .line 277
    .local v27, "decSurf":Landroid/view/Surface;
    const/16 v28, 0x0

    .line 279
    .local v28, "muxOn":Z
    :try_start_0
    invoke-static {v0, v10, v12}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v29

    move-object/from16 v30, v29

    .line 280
    .local v30, "of":Landroid/media/MediaFormat;
    const-string v14, "color-format"

    const v15, 0x7f000789

    move-object/from16 v3, v30

    .end local v30    # "of":Landroid/media/MediaFormat;
    .local v3, "of":Landroid/media/MediaFormat;
    invoke-virtual {v3, v14, v15}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 281
    const-string v14, "bitrate"

    invoke-virtual {v3, v14, v7}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 282
    const-string v14, "frame-rate"

    invoke-virtual {v3, v14, v13}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 283
    const-string v14, "i-frame-interval"

    const/4 v15, 0x1

    invoke-virtual {v3, v14, v15}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 284
    invoke-static {v0}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1c

    move-object v14, v0

    .line 285
    .end local v23    # "enc":Landroid/media/MediaCodec;
    .local v14, "enc":Landroid/media/MediaCodec;
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {v14, v3, v0, v0, v15}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 286
    new-instance v15, Lid/desk/launcher/WallPrep$GlIn;

    invoke-virtual {v14}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-direct {v15, v0}, Lid/desk/launcher/WallPrep$GlIn;-><init>(Landroid/view/Surface;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1b

    .line 287
    .end local v25    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .local v15, "gin":Lid/desk/launcher/WallPrep$GlIn;
    :try_start_2
    invoke-virtual {v14}, Landroid/media/MediaCodec;->start()V

    .line 288
    invoke-virtual {v15}, Lid/desk/launcher/WallPrep$GlIn;->makeCurrent()V

    .line 289
    new-instance v0, Lid/desk/launcher/WallPrep$GlOut;

    invoke-direct {v0}, Lid/desk/launcher/WallPrep$GlOut;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1a

    move-object/from16 v25, v0

    .line 290
    .end local v26    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .local v25, "gout":Lid/desk/launcher/WallPrep$GlOut;
    :try_start_3
    new-instance v0, Landroid/view/Surface;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_19

    move-object/from16 v30, v3

    move-object/from16 v3, v25

    .end local v25    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .local v3, "gout":Lid/desk/launcher/WallPrep$GlOut;
    .restart local v30    # "of":Landroid/media/MediaFormat;
    :try_start_4
    iget-object v4, v3, Lid/desk/launcher/WallPrep$GlOut;->tex:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v4}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_18

    move-object v4, v0

    .line 291
    .end local v27    # "decSurf":Landroid/view/Surface;
    .local v4, "decSurf":Landroid/view/Surface;
    :try_start_5
    const-string v0, "rotation-degrees"

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 292
    invoke-static/range {p2 .. p2}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_17

    move-object/from16 v18, v0

    .line 293
    move/from16 v40, v7

    move-object/from16 v7, v18

    const/4 v0, 0x0

    .end local v18    # "dec":Landroid/media/MediaCodec;
    .local v7, "dec":Landroid/media/MediaCodec;
    .local v40, "br":I
    :try_start_6
    invoke-virtual {v7, v1, v4, v0, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 294
    invoke-virtual {v7}, Landroid/media/MediaCodec;->start()V

    .line 295
    new-instance v0, Landroid/media/MediaMuxer;

    invoke-virtual/range {p9 .. p9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const/4 v1, 0x0

    invoke-direct {v0, v5, v1}, Landroid/media/MediaMuxer;-><init>(Ljava/lang/String;I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_16

    move-object v1, v0

    .line 296
    .end local v24    # "mux":Landroid/media/MediaMuxer;
    .local v1, "mux":Landroid/media/MediaMuxer;
    if-eqz v2, :cond_2

    :try_start_7
    invoke-virtual {v1, v2}, Landroid/media/MediaMuxer;->setOrientationHint(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_2

    .line 374
    .end local v30    # "of":Landroid/media/MediaFormat;
    :catchall_0
    move-exception v0

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    goto/16 :goto_1e

    .line 298
    .restart local v30    # "of":Landroid/media/MediaFormat;
    :cond_2
    :goto_2
    :try_start_8
    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .local v0, "di":Landroid/media/MediaCodec$BufferInfo;
    new-instance v5, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v5}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 299
    .local v5, "ei":Landroid/media/MediaCodec$BufferInfo;
    const/16 v18, -0x1

    .line 300
    .local v18, "mt":I
    const/16 v24, 0x0

    .local v24, "inDone":Z
    const/16 v25, 0x0

    .local v25, "decDone":Z
    const/16 v26, 0x0

    .line 301
    .local v26, "encDone":Z
    const-wide/16 v33, -0x1

    .local v33, "first":J
    const-wide/16 v35, -0x1

    .local v35, "last":J
    const-wide/16 v37, 0x0

    .local v37, "lastPr":J
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v41
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_15

    move-wide/from16 v43, v35

    move-wide/from16 v45, v37

    move-wide/from16 v47, v41

    move-wide/from16 v41, v33

    .line 302
    .end local v33    # "first":J
    .end local v35    # "last":J
    .end local v37    # "lastPr":J
    .local v41, "first":J
    .local v43, "last":J
    .local v45, "lastPr":J
    .local v47, "lastAct":J
    :goto_3
    if-nez v26, :cond_1c

    .line 303
    const/16 v27, 0x0

    .line 304
    .local v27, "act":Z
    move/from16 v49, v10

    .end local v10    # "ow":I
    .local v49, "ow":I
    if-nez v24, :cond_7

    .line 305
    const-wide/16 v10, 0x1388

    :try_start_9
    invoke-virtual {v7, v10, v11}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v33

    move/from16 v10, v33

    .line 306
    .local v10, "ii":I
    if-ltz v10, :cond_6

    .line 307
    invoke-virtual {v7, v10}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v11
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 308
    .local v11, "ib":Ljava/nio/ByteBuffer;
    if-nez v11, :cond_3

    const/16 v33, -0x1

    move-object/from16 v2, p0

    move/from16 v50, v13

    goto :goto_4

    :cond_3
    move-object/from16 v2, p0

    move/from16 v50, v13

    const/4 v13, 0x0

    .end local v13    # "ofps":I
    .local v50, "ofps":I
    :try_start_a
    invoke-virtual {v2, v11, v13}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v33

    :goto_4
    move/from16 v13, v33

    .line 309
    .local v13, "n":I
    invoke-virtual/range {p0 .. p0}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v33

    move-wide/from16 v51, v33

    .line 310
    .local v51, "pt":J
    if-ltz v13, :cond_5

    const-wide/32 v31, 0xaba9500

    cmp-long v33, v51, v31

    if-lez v33, :cond_4

    goto :goto_5

    .line 314
    :cond_4
    const/16 v35, 0x0

    const/16 v39, 0x0

    move-object/from16 v33, v7

    move/from16 v34, v10

    move/from16 v36, v13

    move-wide/from16 v37, v51

    invoke-virtual/range {v33 .. v39}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 315
    invoke-virtual/range {p0 .. p0}, Landroid/media/MediaExtractor;->advance()Z

    goto :goto_6

    .line 310
    :cond_5
    const-wide/32 v31, 0xaba9500

    .line 311
    :goto_5
    const-wide/16 v37, 0x0

    const/16 v39, 0x4

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v33, v7

    move/from16 v34, v10

    invoke-virtual/range {v33 .. v39}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 312
    const/16 v24, 0x1

    .line 317
    :goto_6
    const/16 v27, 0x1

    move/from16 v10, v18

    goto :goto_8

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "ii":I
    .end local v11    # "ib":Ljava/nio/ByteBuffer;
    .end local v13    # "n":I
    .end local v18    # "mt":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .end local v51    # "pt":J
    :catchall_1
    move-exception v0

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-wide/from16 v33, v8

    move/from16 v35, v12

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    goto/16 :goto_1e

    .line 306
    .end local v50    # "ofps":I
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v10    # "ii":I
    .local v13, "ofps":I
    .restart local v18    # "mt":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_6
    const-wide/32 v31, 0xaba9500

    move-object/from16 v2, p0

    move/from16 v50, v13

    .end local v13    # "ofps":I
    .restart local v50    # "ofps":I
    goto :goto_7

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "ii":I
    .end local v18    # "mt":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .end local v50    # "ofps":I
    .restart local v13    # "ofps":I
    :catchall_2
    move-exception v0

    move-object/from16 v2, p0

    move/from16 v50, v13

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-wide/from16 v33, v8

    move/from16 v35, v12

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    .end local v13    # "ofps":I
    .restart local v50    # "ofps":I
    goto/16 :goto_1e

    .line 304
    .end local v50    # "ofps":I
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v13    # "ofps":I
    .restart local v18    # "mt":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_7
    const-wide/32 v31, 0xaba9500

    move-object/from16 v2, p0

    move/from16 v50, v13

    .line 321
    .end local v13    # "ofps":I
    .restart local v50    # "ofps":I
    :goto_7
    move/from16 v10, v18

    .end local v18    # "mt":I
    .local v10, "mt":I
    :goto_8
    if-eqz v25, :cond_8

    const-wide/16 v33, 0x2710

    move v13, v12

    move-wide/from16 v11, v33

    goto :goto_9

    :cond_8
    move v13, v12

    const-wide/16 v11, 0x0

    .end local v12    # "oh":I
    .local v13, "oh":I
    :goto_9
    :try_start_b
    invoke-virtual {v14, v5, v11, v12}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v11
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    .line 322
    .local v11, "eo":I
    const/4 v12, -0x1

    if-ne v11, v12, :cond_9

    move/from16 v18, v13

    const/4 v12, 0x0

    goto/16 :goto_b

    .line 323
    :cond_9
    const/16 v27, 0x1

    .line 324
    const/4 v12, -0x2

    if-ne v11, v12, :cond_b

    .line 325
    if-nez v28, :cond_a

    .line 326
    :try_start_c
    invoke-virtual {v14}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v12

    invoke-virtual {v1, v12}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v12

    move v10, v12

    .line 327
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->start()V

    .line 328
    const/16 v28, 0x1

    move-wide/from16 v33, v8

    move/from16 v35, v13

    const/4 v8, -0x1

    const-wide/16 v12, 0x1388

    const-wide/16 v18, 0x0

    goto/16 :goto_13

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "mt":I
    .end local v11    # "eo":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    :catchall_3
    move-exception v0

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-wide/from16 v33, v8

    move/from16 v35, v13

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    goto/16 :goto_1e

    .line 325
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v10    # "mt":I
    .restart local v11    # "eo":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_a
    new-instance v12, Ljava/io/IOException;

    const-string v2, "Format encoder berubah dua kali"

    invoke-direct {v12, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "mux":Landroid/media/MediaMuxer;
    .end local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .end local v4    # "decSurf":Landroid/view/Surface;
    .end local v7    # "dec":Landroid/media/MediaCodec;
    .end local v8    # "minGap":J
    .end local v13    # "oh":I
    .end local v14    # "enc":Landroid/media/MediaCodec;
    .end local v15    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .end local v16    # "k":D
    .end local v21    # "span":J
    .end local v28    # "muxOn":Z
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .end local p0    # "ex":Landroid/media/MediaExtractor;
    .end local p1    # "vf":Landroid/media/MediaFormat;
    .end local p2    # "mime":Ljava/lang/String;
    .end local p3    # "w":I
    .end local p4    # "h":I
    .end local p5    # "rot":I
    .end local p6    # "fps":I
    .end local p7    # "durUs":J
    .end local p9    # "dst":Ljava/io/File;
    .end local p10    # "pr":Lid/desk/launcher/WallPrep$Progress;
    throw v12
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 329
    .restart local v1    # "mux":Landroid/media/MediaMuxer;
    .restart local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .restart local v4    # "decSurf":Landroid/view/Surface;
    .restart local v7    # "dec":Landroid/media/MediaCodec;
    .restart local v8    # "minGap":J
    .restart local v13    # "oh":I
    .restart local v14    # "enc":Landroid/media/MediaCodec;
    .restart local v15    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .restart local v16    # "k":D
    .restart local v21    # "span":J
    .restart local v28    # "muxOn":Z
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    .restart local p0    # "ex":Landroid/media/MediaExtractor;
    .restart local p1    # "vf":Landroid/media/MediaFormat;
    .restart local p2    # "mime":Ljava/lang/String;
    .restart local p3    # "w":I
    .restart local p4    # "h":I
    .restart local p5    # "rot":I
    .restart local p6    # "fps":I
    .restart local p7    # "durUs":J
    .restart local p9    # "dst":Ljava/io/File;
    .restart local p10    # "pr":Lid/desk/launcher/WallPrep$Progress;
    :cond_b
    if-ltz v11, :cond_1b

    .line 330
    :try_start_d
    invoke-virtual {v14, v11}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 331
    .local v2, "ob":Ljava/nio/ByteBuffer;
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->flags:I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    and-int/lit8 v12, v12, 0x2

    if-eqz v12, :cond_c

    const/4 v12, 0x0

    :try_start_e
    iput v12, v5, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    .line 332
    :cond_c
    :try_start_f
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    if-lez v12, :cond_d

    if-eqz v28, :cond_d

    if-eqz v2, :cond_d

    .line 333
    :try_start_10
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v2, v12}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 334
    iget v12, v5, Landroid/media/MediaCodec$BufferInfo;->offset:I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    move/from16 v18, v13

    .end local v13    # "oh":I
    .local v18, "oh":I
    :try_start_11
    iget v13, v5, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v12, v13

    invoke-virtual {v2, v12}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 335
    invoke-virtual {v1, v10, v2, v5}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_a

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v2    # "ob":Ljava/nio/ByteBuffer;
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "mt":I
    .end local v11    # "eo":I
    .end local v18    # "oh":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .restart local v13    # "oh":I
    :catchall_4
    move-exception v0

    move/from16 v18, v13

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-wide/from16 v33, v8

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move/from16 v35, v18

    move-object v1, v0

    move-object/from16 v18, v7

    .end local v13    # "oh":I
    .restart local v18    # "oh":I
    goto/16 :goto_1e

    .line 332
    .end local v18    # "oh":I
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v2    # "ob":Ljava/nio/ByteBuffer;
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v10    # "mt":I
    .restart local v11    # "eo":I
    .restart local v13    # "oh":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_d
    move/from16 v18, v13

    .line 337
    .end local v13    # "oh":I
    .restart local v18    # "oh":I
    :goto_a
    const/4 v12, 0x0

    :try_start_12
    invoke-virtual {v14, v11, v12}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 338
    iget v13, v5, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v13, v13, 0x4

    if-eqz v13, :cond_1a

    const/4 v13, 0x1

    move/from16 v26, v13

    .line 341
    .end local v2    # "ob":Ljava/nio/ByteBuffer;
    .end local v11    # "eo":I
    :goto_b
    if-eqz v26, :cond_e

    move-wide/from16 v33, v8

    move/from16 v35, v18

    move/from16 v18, v10

    goto/16 :goto_14

    .line 342
    :cond_e
    if-nez v25, :cond_17

    .line 343
    const-wide/16 v12, 0x1388

    invoke-virtual {v7, v0, v12, v13}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v2

    .line 344
    .local v2, "dout":I
    if-ltz v2, :cond_16

    .line 345
    const/16 v27, 0x1

    .line 346
    iget v11, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v11, v11, 0x4

    if-eqz v11, :cond_f

    const/4 v11, 0x1

    goto :goto_c

    :cond_f
    const/4 v11, 0x0

    .line 347
    .local v11, "eos":Z
    :goto_c
    iget v12, v0, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    if-lez v12, :cond_11

    const-wide/16 v12, 0x0

    cmp-long v33, v43, v12

    if-ltz v33, :cond_10

    :try_start_13
    iget-wide v12, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_5

    sub-long v12, v12, v43

    cmp-long v12, v12, v8

    if-ltz v12, :cond_11

    goto :goto_d

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v2    # "dout":I
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "mt":I
    .end local v11    # "eos":Z
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    :catchall_5
    move-exception v0

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-wide/from16 v33, v8

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move/from16 v35, v18

    move-object v1, v0

    move-object/from16 v18, v7

    goto/16 :goto_1e

    .line 347
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v2    # "dout":I
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v10    # "mt":I
    .restart local v11    # "eos":Z
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_10
    :goto_d
    const/4 v12, 0x1

    goto :goto_e

    :cond_11
    const/4 v12, 0x0

    .line 348
    .local v12, "draw":Z
    :goto_e
    :try_start_14
    invoke-virtual {v7, v2, v12}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    .line 349
    if-eqz v12, :cond_14

    .line 350
    const-wide/16 v19, 0x0

    cmp-long v13, v41, v19

    if-gez v13, :cond_12

    move-wide/from16 v33, v8

    .end local v8    # "minGap":J
    .local v33, "minGap":J
    :try_start_15
    iget-wide v8, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    move-wide/from16 v41, v8

    goto :goto_f

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v2    # "dout":I
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "mt":I
    .end local v11    # "eos":Z
    .end local v12    # "draw":Z
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    :catchall_6
    move-exception v0

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move/from16 v35, v18

    move-object v1, v0

    move-object/from16 v18, v7

    goto/16 :goto_1e

    .line 350
    .end local v33    # "minGap":J
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v2    # "dout":I
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v8    # "minGap":J
    .restart local v10    # "mt":I
    .restart local v11    # "eos":Z
    .restart local v12    # "draw":Z
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_12
    move-wide/from16 v33, v8

    .line 351
    .end local v8    # "minGap":J
    .restart local v33    # "minGap":J
    :goto_f
    :try_start_16
    invoke-virtual {v3}, Lid/desk/launcher/WallPrep$GlOut;->await()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    .line 352
    move/from16 v9, v18

    move/from16 v8, v49

    .end local v18    # "oh":I
    .end local v49    # "ow":I
    .local v8, "ow":I
    .local v9, "oh":I
    :try_start_17
    invoke-virtual {v3, v8, v9}, Lid/desk/launcher/WallPrep$GlOut;->draw(II)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    .line 353
    move/from16 v49, v8

    move/from16 v35, v9

    .end local v8    # "ow":I
    .end local v9    # "oh":I
    .local v35, "oh":I
    .restart local v49    # "ow":I
    :try_start_18
    iget-wide v8, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    sub-long v8, v8, v41

    const-wide/16 v36, 0x3e8

    mul-long v8, v8, v36

    invoke-virtual {v15, v8, v9}, Lid/desk/launcher/WallPrep$GlIn;->stamp(J)V

    .line 354
    invoke-virtual {v15}, Lid/desk/launcher/WallPrep$GlIn;->swap()V

    .line 355
    iget-wide v8, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-wide/from16 v43, v8

    .line 356
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 357
    .local v8, "now":J
    if-eqz v6, :cond_13

    sub-long v36, v8, v45

    const-wide/16 v38, 0x2bc

    cmp-long v13, v36, v38

    if-lez v13, :cond_13

    .line 358
    move-wide/from16 v45, v8

    .line 359
    move-wide/from16 v36, v8

    .end local v8    # "now":J
    .local v36, "now":J
    iget-wide v8, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    sub-long v8, v8, v41

    const-wide/16 v38, 0x64

    mul-long v8, v8, v38

    div-long v8, v8, v21

    move/from16 v18, v12

    .end local v12    # "draw":Z
    .local v18, "draw":Z
    const-wide/16 v12, 0x63

    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    const-wide/16 v12, 0x0

    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    const-string v9, "Mengoptimalkan video"

    invoke-interface {v6, v8, v9}, Lid/desk/launcher/WallPrep$Progress;->on(ILjava/lang/String;)V

    goto :goto_10

    .line 357
    .end local v18    # "draw":Z
    .end local v36    # "now":J
    .restart local v8    # "now":J
    .restart local v12    # "draw":Z
    :cond_13
    move-wide/from16 v36, v8

    move/from16 v18, v12

    const-wide/16 v12, 0x0

    .end local v8    # "now":J
    .end local v12    # "draw":Z
    .restart local v18    # "draw":Z
    .restart local v36    # "now":J
    goto :goto_10

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v2    # "dout":I
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "mt":I
    .end local v11    # "eos":Z
    .end local v18    # "draw":Z
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v35    # "oh":I
    .end local v36    # "now":J
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .end local v49    # "ow":I
    .local v8, "ow":I
    .restart local v9    # "oh":I
    :catchall_7
    move-exception v0

    move/from16 v49, v8

    move/from16 v35, v9

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    .end local v8    # "ow":I
    .end local v9    # "oh":I
    .restart local v35    # "oh":I
    .restart local v49    # "ow":I
    goto/16 :goto_1e

    .end local v35    # "oh":I
    .local v18, "oh":I
    :catchall_8
    move-exception v0

    move/from16 v35, v18

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    .end local v18    # "oh":I
    .restart local v35    # "oh":I
    goto/16 :goto_1e

    .line 349
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v2    # "dout":I
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .local v8, "minGap":J
    .restart local v10    # "mt":I
    .restart local v11    # "eos":Z
    .restart local v12    # "draw":Z
    .restart local v18    # "oh":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_14
    move-wide/from16 v33, v8

    move/from16 v35, v18

    move/from16 v18, v12

    const-wide/16 v12, 0x0

    .line 362
    .end local v8    # "minGap":J
    .end local v12    # "draw":Z
    .local v18, "draw":Z
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    :goto_10
    if-eqz v11, :cond_15

    invoke-virtual {v14}, Landroid/media/MediaCodec;->signalEndOfInputStream()V

    const/16 v25, 0x1

    .line 363
    .end local v11    # "eos":Z
    .end local v18    # "draw":Z
    :cond_15
    goto :goto_11

    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .restart local v8    # "minGap":J
    .local v18, "oh":I
    :cond_16
    move-wide/from16 v33, v8

    move/from16 v35, v18

    const-wide/16 v12, 0x0

    .end local v8    # "minGap":J
    .end local v18    # "oh":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    const/4 v8, -0x1

    if-eq v2, v8, :cond_15

    .line 364
    const/16 v27, 0x1

    goto :goto_11

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v2    # "dout":I
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "mt":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .restart local v8    # "minGap":J
    .restart local v18    # "oh":I
    :catchall_9
    move-exception v0

    move-wide/from16 v33, v8

    move/from16 v35, v18

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    .end local v8    # "minGap":J
    .end local v18    # "oh":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    goto/16 :goto_1e

    .line 342
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v8    # "minGap":J
    .restart local v10    # "mt":I
    .restart local v18    # "oh":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v27    # "act":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_17
    move-wide/from16 v33, v8

    move/from16 v35, v18

    const-wide/16 v12, 0x0

    .line 367
    .end local v8    # "minGap":J
    .end local v18    # "oh":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    :goto_11
    if-eqz v27, :cond_18

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    move-wide/from16 v47, v8

    .end local v47    # "lastAct":J
    .local v8, "lastAct":J
    goto :goto_12

    .line 368
    .end local v8    # "lastAct":J
    .restart local v47    # "lastAct":J
    :cond_18
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    sub-long v8, v8, v47

    const-wide v18, 0x6fc23ac00L

    cmp-long v2, v8, v18

    if-gtz v2, :cond_19

    .line 369
    .end local v27    # "act":Z
    :goto_12
    move/from16 v11, p4

    move/from16 v2, p5

    move/from16 v18, v10

    move-wide/from16 v8, v33

    move/from16 v12, v35

    move/from16 v10, v49

    move/from16 v13, v50

    goto/16 :goto_3

    .line 368
    .restart local v27    # "act":Z
    :cond_19
    new-instance v2, Ljava/io/IOException;

    const-string v8, "Pengolahan video macet"

    invoke-direct {v2, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "mux":Landroid/media/MediaMuxer;
    .end local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .end local v4    # "decSurf":Landroid/view/Surface;
    .end local v7    # "dec":Landroid/media/MediaCodec;
    .end local v14    # "enc":Landroid/media/MediaCodec;
    .end local v15    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .end local v16    # "k":D
    .end local v21    # "span":J
    .end local v28    # "muxOn":Z
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .end local p0    # "ex":Landroid/media/MediaExtractor;
    .end local p1    # "vf":Landroid/media/MediaFormat;
    .end local p2    # "mime":Ljava/lang/String;
    .end local p3    # "w":I
    .end local p4    # "h":I
    .end local p5    # "rot":I
    .end local p6    # "fps":I
    .end local p7    # "durUs":J
    .end local p9    # "dst":Ljava/io/File;
    .end local p10    # "pr":Lid/desk/launcher/WallPrep$Progress;
    throw v2

    .line 338
    .restart local v1    # "mux":Landroid/media/MediaMuxer;
    .local v2, "ob":Ljava/nio/ByteBuffer;
    .restart local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .restart local v4    # "decSurf":Landroid/view/Surface;
    .restart local v7    # "dec":Landroid/media/MediaCodec;
    .local v8, "minGap":J
    .local v11, "eo":I
    .restart local v14    # "enc":Landroid/media/MediaCodec;
    .restart local v15    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .restart local v16    # "k":D
    .restart local v18    # "oh":I
    .restart local v21    # "span":J
    .restart local v28    # "muxOn":Z
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    .restart local p0    # "ex":Landroid/media/MediaExtractor;
    .restart local p1    # "vf":Landroid/media/MediaFormat;
    .restart local p2    # "mime":Ljava/lang/String;
    .restart local p3    # "w":I
    .restart local p4    # "h":I
    .restart local p5    # "rot":I
    .restart local p6    # "fps":I
    .restart local p7    # "durUs":J
    .restart local p9    # "dst":Ljava/io/File;
    .restart local p10    # "pr":Lid/desk/launcher/WallPrep$Progress;
    :cond_1a
    move-wide/from16 v33, v8

    move/from16 v35, v18

    const/4 v8, -0x1

    const-wide/16 v12, 0x1388

    const-wide/16 v18, 0x0

    .end local v8    # "minGap":J
    .end local v18    # "oh":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    goto :goto_13

    .line 329
    .end local v2    # "ob":Ljava/nio/ByteBuffer;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .restart local v8    # "minGap":J
    .restart local v13    # "oh":I
    :cond_1b
    move-wide/from16 v33, v8

    move/from16 v35, v13

    const/4 v8, -0x1

    const-wide/16 v12, 0x1388

    const-wide/16 v18, 0x0

    .line 340
    .end local v8    # "minGap":J
    .end local v11    # "eo":I
    .end local v13    # "oh":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    :goto_13
    move-object/from16 v2, p0

    move-wide/from16 v8, v33

    move/from16 v12, v35

    goto/16 :goto_8

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v10    # "mt":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v27    # "act":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .restart local v8    # "minGap":J
    .restart local v13    # "oh":I
    :catchall_a
    move-exception v0

    move-wide/from16 v33, v8

    move/from16 v35, v13

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    .end local v8    # "minGap":J
    .end local v13    # "oh":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    goto/16 :goto_1e

    .line 302
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v8    # "minGap":J
    .local v10, "ow":I
    .local v12, "oh":I
    .local v13, "ofps":I
    .local v18, "mt":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_1c
    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    .line 370
    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    :goto_14
    if-eqz v28, :cond_22

    .line 371
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->stop()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_14

    .line 372
    const/4 v2, 0x0

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v18    # "mt":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v28    # "muxOn":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .local v2, "muxOn":Z
    if-eqz v7, :cond_1d

    :try_start_19
    invoke-virtual {v7}, Landroid/media/MediaCodec;->stop()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    goto :goto_15

    :catchall_b
    move-exception v0

    .line 375
    :cond_1d
    :goto_15
    if-eqz v7, :cond_1e

    :try_start_1a
    invoke-virtual {v7}, Landroid/media/MediaCodec;->release()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_c

    goto :goto_16

    :catchall_c
    move-exception v0

    .line 376
    :cond_1e
    :goto_16
    if-eqz v14, :cond_1f

    :try_start_1b
    invoke-virtual {v14}, Landroid/media/MediaCodec;->stop()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_d

    goto :goto_17

    :catchall_d
    move-exception v0

    .line 377
    :cond_1f
    :goto_17
    if-eqz v14, :cond_20

    :try_start_1c
    invoke-virtual {v14}, Landroid/media/MediaCodec;->release()V
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_e

    goto :goto_18

    :catchall_e
    move-exception v0

    .line 378
    :cond_20
    :goto_18
    nop

    .line 379
    if-eqz v2, :cond_21

    :try_start_1d
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->stop()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_f

    goto :goto_19

    :catchall_f
    move-exception v0

    .line 380
    :cond_21
    :goto_19
    :try_start_1e
    invoke-virtual {v1}, Landroid/media/MediaMuxer;->release()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_10

    goto :goto_1a

    :catchall_10
    move-exception v0

    .line 382
    :goto_1a
    :try_start_1f
    invoke-virtual {v4}, Landroid/view/Surface;->release()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_11

    goto :goto_1b

    :catchall_11
    move-exception v0

    .line 383
    :goto_1b
    :try_start_20
    invoke-virtual {v3}, Lid/desk/launcher/WallPrep$GlOut;->release()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_12

    goto :goto_1c

    :catchall_12
    move-exception v0

    .line 384
    :goto_1c
    :try_start_21
    invoke-virtual {v15}, Lid/desk/launcher/WallPrep$GlIn;->release()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_13

    goto :goto_1d

    :catchall_13
    move-exception v0

    .line 385
    nop

    .line 386
    :goto_1d
    return-void

    .line 374
    .end local v2    # "muxOn":Z
    .restart local v28    # "muxOn":Z
    :catchall_14
    move-exception v0

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    goto/16 :goto_1e

    .line 370
    .restart local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .restart local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .restart local v18    # "mt":I
    .restart local v24    # "inDone":Z
    .restart local v25    # "decDone":Z
    .restart local v26    # "encDone":Z
    .restart local v30    # "of":Landroid/media/MediaFormat;
    .restart local v41    # "first":J
    .restart local v43    # "last":J
    .restart local v45    # "lastPr":J
    .restart local v47    # "lastAct":J
    :cond_22
    :try_start_22
    new-instance v2, Ljava/io/IOException;

    const-string v8, "Tidak ada frame yang dihasilkan"

    invoke-direct {v2, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v1    # "mux":Landroid/media/MediaMuxer;
    .end local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .end local v4    # "decSurf":Landroid/view/Surface;
    .end local v7    # "dec":Landroid/media/MediaCodec;
    .end local v14    # "enc":Landroid/media/MediaCodec;
    .end local v15    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .end local v16    # "k":D
    .end local v21    # "span":J
    .end local v28    # "muxOn":Z
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .end local p0    # "ex":Landroid/media/MediaExtractor;
    .end local p1    # "vf":Landroid/media/MediaFormat;
    .end local p2    # "mime":Ljava/lang/String;
    .end local p3    # "w":I
    .end local p4    # "h":I
    .end local p5    # "rot":I
    .end local p6    # "fps":I
    .end local p7    # "durUs":J
    .end local p9    # "dst":Ljava/io/File;
    .end local p10    # "pr":Lid/desk/launcher/WallPrep$Progress;
    throw v2
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_14

    .line 374
    .end local v0    # "di":Landroid/media/MediaCodec$BufferInfo;
    .end local v5    # "ei":Landroid/media/MediaCodec$BufferInfo;
    .end local v18    # "mt":I
    .end local v24    # "inDone":Z
    .end local v25    # "decDone":Z
    .end local v26    # "encDone":Z
    .end local v30    # "of":Landroid/media/MediaFormat;
    .end local v41    # "first":J
    .end local v43    # "last":J
    .end local v45    # "lastPr":J
    .end local v47    # "lastAct":J
    .restart local v1    # "mux":Landroid/media/MediaMuxer;
    .restart local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .restart local v4    # "decSurf":Landroid/view/Surface;
    .restart local v7    # "dec":Landroid/media/MediaCodec;
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .restart local v14    # "enc":Landroid/media/MediaCodec;
    .restart local v15    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .restart local v16    # "k":D
    .restart local v21    # "span":J
    .restart local v28    # "muxOn":Z
    .restart local v40    # "br":I
    .restart local p0    # "ex":Landroid/media/MediaExtractor;
    .restart local p1    # "vf":Landroid/media/MediaFormat;
    .restart local p2    # "mime":Ljava/lang/String;
    .restart local p3    # "w":I
    .restart local p4    # "h":I
    .restart local p5    # "rot":I
    .restart local p6    # "fps":I
    .restart local p7    # "durUs":J
    .restart local p9    # "dst":Ljava/io/File;
    .restart local p10    # "pr":Lid/desk/launcher/WallPrep$Progress;
    :catchall_15
    move-exception v0

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object/from16 v24, v1

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    move-object v1, v0

    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    goto/16 :goto_1e

    .end local v1    # "mux":Landroid/media/MediaMuxer;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .local v24, "mux":Landroid/media/MediaMuxer;
    :catchall_16
    move-exception v0

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object v1, v0

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v18, v7

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    goto/16 :goto_1e

    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .local v7, "br":I
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .local v18, "dec":Landroid/media/MediaCodec;
    :catchall_17
    move-exception v0

    move/from16 v40, v7

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object v1, v0

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    .end local v7    # "br":I
    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    goto/16 :goto_1e

    .end local v4    # "decSurf":Landroid/view/Surface;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .restart local v7    # "br":I
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .local v27, "decSurf":Landroid/view/Surface;
    :catchall_18
    move-exception v0

    move/from16 v40, v7

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object v1, v0

    move-object/from16 v26, v3

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    .end local v7    # "br":I
    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    goto :goto_1e

    .end local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .restart local v7    # "br":I
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .local v25, "gout":Lid/desk/launcher/WallPrep$GlOut;
    :catchall_19
    move-exception v0

    move/from16 v40, v7

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object/from16 v3, v25

    move-object v1, v0

    move-object/from16 v26, v3

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    .end local v7    # "br":I
    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .end local v25    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .restart local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    goto :goto_1e

    .end local v3    # "gout":Lid/desk/launcher/WallPrep$GlOut;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .restart local v7    # "br":I
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .local v26, "gout":Lid/desk/launcher/WallPrep$GlOut;
    :catchall_1a
    move-exception v0

    move/from16 v40, v7

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object v1, v0

    move-object/from16 v23, v14

    move-object/from16 v25, v15

    .end local v7    # "br":I
    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    goto :goto_1e

    .end local v15    # "gin":Lid/desk/launcher/WallPrep$GlIn;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .restart local v7    # "br":I
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .local v25, "gin":Lid/desk/launcher/WallPrep$GlIn;
    :catchall_1b
    move-exception v0

    move/from16 v40, v7

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object v1, v0

    move-object/from16 v23, v14

    .end local v7    # "br":I
    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    goto :goto_1e

    .end local v14    # "enc":Landroid/media/MediaCodec;
    .end local v33    # "minGap":J
    .end local v35    # "oh":I
    .end local v40    # "br":I
    .end local v49    # "ow":I
    .end local v50    # "ofps":I
    .restart local v7    # "br":I
    .restart local v8    # "minGap":J
    .restart local v10    # "ow":I
    .restart local v12    # "oh":I
    .restart local v13    # "ofps":I
    .restart local v23    # "enc":Landroid/media/MediaCodec;
    :catchall_1c
    move-exception v0

    move/from16 v40, v7

    move-wide/from16 v33, v8

    move/from16 v49, v10

    move/from16 v35, v12

    move/from16 v50, v13

    move-object v1, v0

    .end local v7    # "br":I
    .end local v8    # "minGap":J
    .end local v10    # "ow":I
    .end local v12    # "oh":I
    .end local v13    # "ofps":I
    .restart local v33    # "minGap":J
    .restart local v35    # "oh":I
    .restart local v40    # "br":I
    .restart local v49    # "ow":I
    .restart local v50    # "ofps":I
    :goto_1e
    if-eqz v18, :cond_23

    :try_start_23
    invoke-virtual/range {v18 .. v18}, Landroid/media/MediaCodec;->stop()V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_1d

    goto :goto_1f

    :catchall_1d
    move-exception v0

    .line 375
    :cond_23
    :goto_1f
    if-eqz v18, :cond_24

    :try_start_24
    invoke-virtual/range {v18 .. v18}, Landroid/media/MediaCodec;->release()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_1e

    goto :goto_20

    :catchall_1e
    move-exception v0

    .line 376
    :cond_24
    :goto_20
    if-eqz v23, :cond_25

    :try_start_25
    invoke-virtual/range {v23 .. v23}, Landroid/media/MediaCodec;->stop()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_1f

    goto :goto_21

    :catchall_1f
    move-exception v0

    .line 377
    :cond_25
    :goto_21
    if-eqz v23, :cond_26

    :try_start_26
    invoke-virtual/range {v23 .. v23}, Landroid/media/MediaCodec;->release()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_20

    goto :goto_22

    :catchall_20
    move-exception v0

    .line 378
    :cond_26
    :goto_22
    if-eqz v24, :cond_28

    .line 379
    if-eqz v28, :cond_27

    :try_start_27
    invoke-virtual/range {v24 .. v24}, Landroid/media/MediaMuxer;->stop()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_21

    goto :goto_23

    :catchall_21
    move-exception v0

    .line 380
    :cond_27
    :goto_23
    :try_start_28
    invoke-virtual/range {v24 .. v24}, Landroid/media/MediaMuxer;->release()V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_22

    goto :goto_24

    :catchall_22
    move-exception v0

    .line 382
    :cond_28
    :goto_24
    if-eqz v27, :cond_29

    :try_start_29
    invoke-virtual/range {v27 .. v27}, Landroid/view/Surface;->release()V
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_23

    goto :goto_25

    :catchall_23
    move-exception v0

    .line 383
    :cond_29
    :goto_25
    if-eqz v26, :cond_2a

    :try_start_2a
    invoke-virtual/range {v26 .. v26}, Lid/desk/launcher/WallPrep$GlOut;->release()V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_24

    goto :goto_26

    :catchall_24
    move-exception v0

    .line 384
    :cond_2a
    :goto_26
    if-eqz v25, :cond_2b

    :try_start_2b
    invoke-virtual/range {v25 .. v25}, Lid/desk/launcher/WallPrep$GlIn;->release()V
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_25

    goto :goto_27

    :catchall_25
    move-exception v0

    .line 385
    :cond_2b
    :goto_27
    throw v1
.end method
