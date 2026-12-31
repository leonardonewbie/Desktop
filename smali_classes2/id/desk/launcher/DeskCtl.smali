.class final Lid/desk/launcher/DeskCtl;
.super Ljava/lang/Object;
.source "DeskCtl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/desk/launcher/DeskCtl$Exec;
    }
.end annotation


# static fields
.field private static volatile port:I

.field private static volatile token:Ljava/lang/String;


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final exec:Lid/desk/launcher/DeskCtl$Exec;

.field private ss:Ljava/net/ServerSocket;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-string v0, ""

    sput-object v0, Lid/desk/launcher/DeskCtl;->token:Ljava/lang/String;

    .line 30
    const/4 v0, 0x0

    sput v0, Lid/desk/launcher/DeskCtl;->port:I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lid/desk/launcher/DeskCtl$Exec;)V
    .locals 1
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "e"    # Lid/desk/launcher/DeskCtl$Exec;

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lid/desk/launcher/DeskCtl;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lid/desk/launcher/DeskCtl;->exec:Lid/desk/launcher/DeskCtl$Exec;

    return-void
.end method

.method static synthetic access$000(Lid/desk/launcher/DeskCtl;Ljava/net/Socket;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/DeskCtl;
    .param p1, "x1"    # Ljava/net/Socket;

    .line 26
    invoke-direct {p0, p1}, Lid/desk/launcher/DeskCtl;->serve(Ljava/net/Socket;)V

    return-void
.end method

.method private static loadToken(Landroid/content/Context;)Ljava/lang/String;
    .locals 9
    .param p0, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "deskctl.token"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    const-string v2, "UTF-8"

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x20

    cmp-long v1, v4, v6

    if-ltz v1, :cond_1

    .line 72
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 73
    .local v1, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .local v4, "o":Ljava/io/ByteArrayOutputStream;
    const/16 v5, 0x40

    new-array v5, v5, [B

    .local v5, "b":[B
    :goto_0
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_0

    invoke-virtual {v4, v5, v3, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .end local v7    # "n":I
    :cond_0
    invoke-virtual {v4, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-object v2

    .end local v4    # "o":Ljava/io/ByteArrayOutputStream;
    .end local v5    # "b":[B
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v2

    .line 75
    .end local v1    # "in":Ljava/io/InputStream;
    :cond_1
    const/16 v1, 0x10

    new-array v1, v1, [B

    .line 76
    .local v1, "r":[B
    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v4, v1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 77
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    .local v4, "sb":Ljava/lang/StringBuilder;
    array-length v5, v1

    :goto_1
    if-ge v3, v5, :cond_2

    aget-byte v6, v1, v3

    .local v6, "x":B
    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%02x"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .end local v6    # "x":B
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 79
    :cond_2
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 80
    .local v3, "o":Ljava/io/OutputStream;
    :try_start_1
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 81
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 80
    :catchall_1
    move-exception v2

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw v2
.end method

.method static port()I
    .locals 1

    .line 38
    sget v0, Lid/desk/launcher/DeskCtl;->port:I

    return v0
.end method

.method private static put(Ljava/io/File;[BZ)V
    .locals 3
    .param p0, "f"    # Ljava/io/File;
    .param p1, "data"    # [B
    .param p2, "exe"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 104
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 105
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 106
    .local v0, "o":Ljava/io/OutputStream;
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 107
    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Ljava/io/File;->setReadable(ZZ)Z

    .line 108
    if-eqz p2, :cond_0

    invoke-virtual {p0, v1, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 109
    :cond_0
    return-void

    .line 106
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    throw v1
.end method

.method private serve(Ljava/net/Socket;)V
    .locals 18
    .param p1, "s"    # Ljava/net/Socket;

    .line 115
    const-string v1, "UTF-8"

    const/16 v0, 0x1388

    move-object/from16 v2, p1

    :try_start_0
    invoke-virtual {v2, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 116
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v3, v0

    .line 117
    .local v3, "in":Ljava/io/InputStream;
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v4, v0

    .line 118
    .local v4, "hb":Ljava/io/ByteArrayOutputStream;
    const/4 v0, 0x0

    .line 119
    .local v0, "st":I
    :goto_0
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    const/16 v6, 0x2000

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v5, v6, :cond_5

    .line 120
    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v5

    .line 121
    .local v5, "c":I
    if-gez v5, :cond_0

    goto :goto_3

    .line 122
    :cond_0
    invoke-virtual {v4, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 123
    const/16 v6, 0xd

    if-ne v5, v6, :cond_2

    if-eqz v0, :cond_1

    const/4 v6, 0x2

    if-ne v0, v6, :cond_2

    :cond_1
    :goto_1
    add-int/lit8 v6, v0, 0x1

    goto :goto_2

    :cond_2
    const/16 v6, 0xa

    if-ne v5, v6, :cond_3

    if-eq v0, v8, :cond_1

    const/4 v6, 0x3

    if-ne v0, v6, :cond_3

    goto :goto_1

    :cond_3
    move v6, v7

    :goto_2
    move v0, v6

    .line 124
    const/4 v6, 0x4

    if-ne v0, v6, :cond_4

    move v5, v0

    goto :goto_4

    .line 125
    .end local v5    # "c":I
    :cond_4
    goto :goto_0

    .line 126
    :cond_5
    :goto_3
    move v5, v0

    .end local v0    # "st":I
    .local v5, "st":I
    :goto_4
    invoke-virtual {v4, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "\r\n"

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .line 127
    .local v6, "lines":[Ljava/lang/String;
    aget-object v0, v6, v7

    const-string v9, " "

    invoke-virtual {v0, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 128
    .local v9, "rl":[Ljava/lang/String;
    array-length v0, v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v10, "/"

    if-le v0, v8, :cond_6

    :try_start_1
    aget-object v0, v9, v8

    goto :goto_5

    :cond_6
    move-object v0, v10

    .line 129
    .local v0, "path":Ljava/lang/String;
    :goto_5
    const/16 v11, 0x3f

    invoke-virtual {v0, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    .line 130
    .local v11, "q":I
    if-ltz v11, :cond_7

    invoke-virtual {v0, v7, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    move-object v0, v12

    .line 131
    :cond_7
    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    move-object v0, v8

    goto :goto_6

    :cond_8
    move-object v8, v0

    .line 132
    .end local v0    # "path":Ljava/lang/String;
    .local v8, "path":Ljava/lang/String;
    :goto_6
    const-string v0, ""

    .line 133
    .local v0, "given":Ljava/lang/String;
    const/4 v10, 0x0

    .line 134
    .local v10, "len":I
    array-length v12, v6

    move v14, v7

    move v13, v10

    move-object v10, v0

    .end local v0    # "given":Ljava/lang/String;
    .local v10, "given":Ljava/lang/String;
    .local v13, "len":I
    :goto_7
    if-ge v14, v12, :cond_b

    aget-object v0, v6, v14

    move-object v15, v0

    .line 135
    .local v15, "l":Ljava/lang/String;
    invoke-virtual {v15}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    .line 136
    .local v16, "lo":Ljava/lang/String;
    const-string v0, "x-token:"

    move-object/from16 v7, v16

    .end local v16    # "lo":Ljava/lang/String;
    .local v7, "lo":Ljava/lang/String;
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/16 v0, 0x8

    invoke-virtual {v15, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .end local v10    # "given":Ljava/lang/String;
    .restart local v0    # "given":Ljava/lang/String;
    goto :goto_8

    .line 137
    .end local v0    # "given":Ljava/lang/String;
    .restart local v10    # "given":Ljava/lang/String;
    :cond_9
    const-string v0, "content-length:"

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_a

    const/16 v0, 0xf

    :try_start_2
    invoke-virtual {v15, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v13    # "len":I
    .local v0, "len":I
    move v13, v0

    goto :goto_8

    .end local v0    # "len":I
    .restart local v13    # "len":I
    :catch_0
    move-exception v0

    .line 134
    .end local v7    # "lo":Ljava/lang/String;
    .end local v15    # "l":Ljava/lang/String;
    :cond_a
    :goto_8
    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x0

    goto :goto_7

    .line 139
    :cond_b
    const/high16 v0, 0x10000

    :try_start_3
    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v7, 0x0

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [B

    move-object v7, v0

    .line 140
    .local v7, "body":[B
    const/4 v0, 0x0

    .local v0, "off":I
    :goto_9
    array-length v12, v7

    if-ge v0, v12, :cond_d

    array-length v12, v7

    sub-int/2addr v12, v0

    invoke-virtual {v3, v7, v0, v12}, Ljava/io/InputStream;->read([BII)I

    move-result v12

    .local v12, "n":I
    if-gez v12, :cond_c

    goto :goto_a

    :cond_c
    add-int/2addr v0, v12

    .end local v12    # "n":I
    goto :goto_9

    .line 141
    .end local v0    # "off":I
    :cond_d
    :goto_a
    const/16 v12, 0xc8

    .line 143
    .local v12, "code":I
    sget-object v0, Lid/desk/launcher/DeskCtl;->token:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    sget-object v0, Lid/desk/launcher/DeskCtl;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v10, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v14

    invoke-static {v0, v14}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v0, :cond_e

    move-object/from16 v14, p0

    move-object/from16 v16, v3

    goto :goto_d

    .line 146
    :cond_e
    move-object/from16 v14, p0

    :try_start_4
    iget-object v0, v14, Lid/desk/launcher/DeskCtl;->exec:Lid/desk/launcher/DeskCtl$Exec;

    new-instance v15, Ljava/lang/String;

    invoke-direct {v15, v7, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v2, "\n"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v16, v3

    .end local v3    # "in":Ljava/io/InputStream;
    .local v16, "in":Ljava/io/InputStream;
    const/4 v3, -0x1

    :try_start_5
    invoke-virtual {v15, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v8, v2}, Lid/desk/launcher/DeskCtl$Exec;->run(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 147
    .local v0, "out":Ljava/lang/String;
    goto :goto_e

    .end local v0    # "out":Ljava/lang/String;
    :catch_1
    move-exception v0

    goto :goto_b

    .end local v16    # "in":Ljava/io/InputStream;
    .restart local v3    # "in":Ljava/io/InputStream;
    :catch_2
    move-exception v0

    move-object/from16 v16, v3

    .end local v3    # "in":Ljava/io/InputStream;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v16    # "in":Ljava/io/InputStream;
    :goto_b
    const/16 v12, 0x190

    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_c

    :cond_f
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_c
    move-object v0, v2

    .local v2, "out":Ljava/lang/String;
    goto :goto_e

    .line 143
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "out":Ljava/lang/String;
    .end local v16    # "in":Ljava/io/InputStream;
    .restart local v3    # "in":Ljava/io/InputStream;
    :cond_10
    move-object/from16 v14, p0

    move-object/from16 v16, v3

    .line 144
    .end local v3    # "in":Ljava/io/InputStream;
    .restart local v16    # "in":Ljava/io/InputStream;
    :goto_d
    const/16 v12, 0x193

    const-string v0, "forbidden"

    .line 149
    .local v0, "out":Ljava/lang/String;
    :goto_e
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 150
    .local v2, "ob":[B
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    .line 151
    .local v3, "os":Ljava/io/OutputStream;
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v0

    .end local v0    # "out":Ljava/lang/String;
    .local v17, "out":Ljava/lang/String;
    const-string v0, "HTTP/1.0 "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v15, 0xc8

    if-ne v12, v15, :cond_11

    const-string v15, " OK"

    goto :goto_f

    :cond_11
    const-string v15, " Error"

    :goto_f
    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "\r\nContent-Type: text/plain; charset=utf-8\r\nContent-Length: "

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    array-length v15, v2

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "\r\nConnection: close\r\n\r\n"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/OutputStream;->write([B)V

    .line 152
    invoke-virtual {v3, v2}, Ljava/io/OutputStream;->write([B)V

    .line 153
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 156
    .end local v2    # "ob":[B
    .end local v3    # "os":Ljava/io/OutputStream;
    .end local v4    # "hb":Ljava/io/ByteArrayOutputStream;
    .end local v5    # "st":I
    .end local v6    # "lines":[Ljava/lang/String;
    .end local v7    # "body":[B
    .end local v8    # "path":Ljava/lang/String;
    .end local v9    # "rl":[Ljava/lang/String;
    .end local v10    # "given":Ljava/lang/String;
    .end local v11    # "q":I
    .end local v12    # "code":I
    .end local v13    # "len":I
    .end local v16    # "in":Ljava/io/InputStream;
    .end local v17    # "out":Ljava/lang/String;
    :try_start_7
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_13

    :catchall_0
    move-exception v0

    goto :goto_10

    .line 154
    :catch_3
    move-exception v0

    goto :goto_12

    .line 156
    :catchall_1
    move-exception v0

    move-object/from16 v14, p0

    :goto_10
    move-object v1, v0

    :try_start_8
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_4

    goto :goto_11

    :catch_4
    move-exception v0

    .line 157
    :goto_11
    throw v1

    .line 154
    :catch_5
    move-exception v0

    move-object/from16 v14, p0

    .line 156
    :goto_12
    :try_start_9
    invoke-virtual/range {p1 .. p1}, Ljava/net/Socket;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_13

    :catch_6
    move-exception v0

    .line 157
    nop

    .line 158
    :goto_13
    return-void
.end method

.method static writeFiles(Landroid/content/Context;)V
    .locals 8
    .param p0, "c"    # Landroid/content/Context;

    .line 87
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "kali"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 88
    .local v0, "root":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 89
    :cond_0
    const-string v1, "\"en\""

    const-string v2, "desk"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "lang"

    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "en"

    goto :goto_0

    :cond_1
    const-string v1, "id"

    .line 90
    .local v1, "lang":Ljava/lang/String;
    :goto_0
    new-instance v2, Ljava/io/File;

    const-string v4, "etc/descer.conf"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PORT="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lid/desk/launcher/DeskCtl;->port:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\nTOKEN="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lid/desk/launcher/DeskCtl;->token:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\nLANGUI="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-static {v2, v4, v3}, Lid/desk/launcher/DeskCtl;->put(Ljava/io/File;[BZ)V

    .line 91
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v4, "descer.sh"

    invoke-virtual {v2, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 92
    .local v2, "in":Ljava/io/InputStream;
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 93
    .local v4, "o":Ljava/io/ByteArrayOutputStream;
    const/16 v5, 0x1000

    new-array v5, v5, [B

    .line 94
    .local v5, "b":[B
    :goto_1
    invoke-virtual {v2, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_2

    invoke-virtual {v4, v5, v3, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 95
    .end local v7    # "n":I
    :cond_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 96
    new-instance v3, Ljava/io/File;

    const-string v6, "usr/local/bin/descer"

    invoke-direct {v3, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v3, v6, v7}, Lid/desk/launcher/DeskCtl;->put(Ljava/io/File;[BZ)V

    .line 97
    new-instance v3, Ljava/io/File;

    const-string v6, "etc/deskctl.conf"

    invoke-direct {v3, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 98
    new-instance v3, Ljava/io/File;

    const-string v6, "usr/local/bin/deskctl"

    invoke-direct {v3, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 99
    nop

    .end local v0    # "root":Ljava/io/File;
    .end local v1    # "lang":Ljava/lang/String;
    .end local v2    # "in":Ljava/io/InputStream;
    .end local v4    # "o":Ljava/io/ByteArrayOutputStream;
    .end local v5    # "b":[B
    goto :goto_2

    :catch_0
    move-exception v0

    .line 100
    :goto_2
    return-void
.end method


# virtual methods
.method declared-synchronized start()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 41
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/DeskCtl;->ss:Ljava/net/ServerSocket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 42
    :cond_0
    :try_start_1
    iget-object v0, p0, Lid/desk/launcher/DeskCtl;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lid/desk/launcher/DeskCtl;->loadToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lid/desk/launcher/DeskCtl;->token:Ljava/lang/String;

    .line 43
    new-instance v0, Ljava/net/ServerSocket;

    const-string v1, "127.0.0.1"

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-direct {v0, v2, v3, v1}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    .line 44
    .local v0, "s":Ljava/net/ServerSocket;
    iput-object v0, p0, Lid/desk/launcher/DeskCtl;->ss:Ljava/net/ServerSocket;

    .line 45
    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    sput v1, Lid/desk/launcher/DeskCtl;->port:I

    .line 46
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/desk/launcher/DeskCtl$1;

    invoke-direct {v2, p0, v0}, Lid/desk/launcher/DeskCtl$1;-><init>(Lid/desk/launcher/DeskCtl;Ljava/net/ServerSocket;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 56
    .local v1, "t":Ljava/lang/Thread;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 57
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 58
    iget-object v2, p0, Lid/desk/launcher/DeskCtl;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lid/desk/launcher/DeskCtl;->writeFiles(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    monitor-exit p0

    return-void

    .line 40
    .end local v0    # "s":Ljava/net/ServerSocket;
    .end local v1    # "t":Ljava/lang/Thread;
    .end local p0    # "this":Lid/desk/launcher/DeskCtl;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 62
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/DeskCtl;->ss:Ljava/net/ServerSocket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 63
    :cond_0
    :try_start_1
    iget-object v0, p0, Lid/desk/launcher/DeskCtl;->ss:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .end local p0    # "this":Lid/desk/launcher/DeskCtl;
    :catch_0
    move-exception v0

    .line 64
    :goto_0
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lid/desk/launcher/DeskCtl;->ss:Ljava/net/ServerSocket;

    .line 65
    const/4 v0, 0x0

    sput v0, Lid/desk/launcher/DeskCtl;->port:I

    .line 66
    iget-object v0, p0, Lid/desk/launcher/DeskCtl;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lid/desk/launcher/DeskCtl;->writeFiles(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 67
    monitor-exit p0

    return-void

    .line 61
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method
