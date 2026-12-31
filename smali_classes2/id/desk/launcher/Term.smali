.class final Lid/desk/launcher/Term;
.super Ljava/lang/Object;
.source "Term.java"


# static fields
.field private static final FIX:Ljava/lang/String; = "g(){ getent group \"$1\" >/dev/null || echo \"$1:x:$2:\" >> /etc/group; }\nu(){ g \"$1\" \"$2\"; getent passwd \"$1\" >/dev/null || { echo \"$1:x:$2:$2::/nonexistent:/usr/sbin/nologin\" >> /etc/passwd; echo \"$1:!:20000::::::\" >> /etc/shadow; }; }\ng _ssh 901; u messagebus 902; u systemd-timesync 903; u systemd-network 904; u systemd-resolve 905; u tss 906\nprintf \'#!/bin/sh\\nexit 101\\n\' > /usr/sbin/policy-rc.d; chmod 755 /usr/sbin/policy-rc.d\nfor f in /usr/bin/systemctl /usr/bin/systemd-machine-id-setup /usr/bin/journalctl /usr/bin/systemd-sysusers /usr/bin/systemd-tmpfiles /usr/bin/udevadm; do\n  [ \"$(readlink $f)\" = /bin/true ] && continue\n  dpkg-divert --local --rename --add $f && ln -sf /bin/true $f\ndone\ngrep -qsE \'^[0-9a-f]{32}$\' /etc/machine-id || { rm -f /etc/machine-id; tr -d - </proc/sys/kernel/random/uuid >/etc/machine-id; }\n"

.field private static final REG:Ljava/lang/String; = "https://registry-1.docker.io/v2/kalilinux/kali-rolling"

.field private static final REPO:Ljava/lang/String; = "kalilinux/kali-rolling"

.field private static final TOOL_FILES:[Ljava/lang/String;


# instance fields
.field private final ctx:Landroid/content/Context;

.field private volatile installing:Z

.field private ocCfgCache:Ljava/lang/String;

.field private ocServePort:I

.field private ocServeProc:Ljava/lang/Process;

.field private volatile ocSetupRunning:Z

.field private final ready:Ljava/io/File;

.field private final root:Ljava/io/File;

.field private final shells:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Process;",
            ">;"
        }
    .end annotation
.end field

.field private final tmp:Ljava/io/File;

.field private final tools:Ljava/io/File;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 53
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "proot"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "loader"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "libtalloc.so.2"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "libandroid-shmem.so"

    aput-object v2, v0, v1

    sput-object v0, Lid/desk/launcher/Term;->TOOL_FILES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/webkit/WebView;)V
    .locals 3
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "w"    # Landroid/webkit/WebView;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/Term;->installing:Z

    .line 340
    iput-boolean v0, p0, Lid/desk/launcher/Term;->ocSetupRunning:Z

    .line 438
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/Term;->ocCfgCache:Ljava/lang/String;

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lid/desk/launcher/Term;->web:Landroid/webkit/WebView;

    .line 35
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "proot"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    .line 36
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "kali"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    .line 37
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "ptmp"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lid/desk/launcher/Term;->tmp:Ljava/io/File;

    .line 38
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "kali.ready"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    .line 39
    return-void
.end method

.method static synthetic access$000(Lid/desk/launcher/Term;)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Term;

    .line 23
    iget-object v0, p0, Lid/desk/launcher/Term;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$100(Lid/desk/launcher/Term;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Lid/desk/launcher/Term;->doInstall()V

    return-void
.end method

.method static synthetic access$202(Lid/desk/launcher/Term;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .param p1, "x1"    # Z

    .line 23
    iput-boolean p1, p0, Lid/desk/launcher/Term;->installing:Z

    return p1
.end method

.method static synthetic access$300(Lid/desk/launcher/Term;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .param p1, "x1"    # Ljava/lang/String;

    .line 23
    invoke-direct {p0, p1}, Lid/desk/launcher/Term;->js(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lid/desk/launcher/Term;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Term;

    .line 23
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$502(Lid/desk/launcher/Term;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .param p1, "x1"    # I

    .line 23
    iput p1, p0, Lid/desk/launcher/Term;->ocServePort:I

    return p1
.end method

.method static synthetic access$600(Lid/desk/launcher/Term;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .param p1, "x1"    # [Ljava/lang/String;

    .line 23
    invoke-direct {p0, p1}, Lid/desk/launcher/Term;->guest([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700(Lid/desk/launcher/Term;Ljava/util/List;)Ljava/lang/ProcessBuilder;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .param p1, "x1"    # Ljava/util/List;

    .line 23
    invoke-direct {p0, p1}, Lid/desk/launcher/Term;->proot(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$802(Lid/desk/launcher/Term;Ljava/lang/Process;)Ljava/lang/Process;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .param p1, "x1"    # Ljava/lang/Process;

    .line 23
    iput-object p1, p0, Lid/desk/launcher/Term;->ocServeProc:Ljava/lang/Process;

    return-object p1
.end method

.method static synthetic access$902(Lid/desk/launcher/Term;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Term;
    .param p1, "x1"    # Z

    .line 23
    iput-boolean p1, p0, Lid/desk/launcher/Term;->ocSetupRunning:Z

    return p1
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 3
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    .line 97
    .local v0, "b":[B
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    move v2, v1

    .local v2, "n":I
    if-lez v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 98
    .end local v2    # "n":I
    :cond_0
    return-void
.end method

.method private static delete(Ljava/io/File;)V
    .locals 5
    .param p0, "f"    # Ljava/io/File;

    .line 260
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v0

    iget v0, v0, Landroid/system/StructStat;->st_mode:I
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    const v1, 0xf000

    and-int/2addr v0, v1

    const v1, 0xa000

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    .line 261
    .local v0, "link":Z
    :goto_0
    nop

    .line 262
    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 263
    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    .line 264
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 265
    .local v1, "c":[Ljava/io/File;
    if-eqz v1, :cond_1

    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_1

    aget-object v4, v1, v2

    .local v4, "x":Ljava/io/File;
    invoke-static {v4}, Lid/desk/launcher/Term;->delete(Ljava/io/File;)V

    .end local v4    # "x":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 267
    .end local v1    # "c":[Ljava/io/File;
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 268
    return-void

    .line 261
    .end local v0    # "link":Z
    :catch_0
    move-exception v0

    .local v0, "e":Landroid/system/ErrnoException;
    return-void
.end method

.method private doInstall()V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 168
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "arm64-v8a"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 169
    iget-object v0, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    const-wide v2, 0x80000000L

    cmp-long v0, v0, v2

    if-ltz v0, :cond_8

    .line 170
    const-string v0, "Menghubungi server..."

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->say(Ljava/lang/String;)V

    .line 171
    invoke-direct {p0}, Lid/desk/launcher/Term;->tools()V

    .line 172
    const-string v0, "https://auth.docker.io/token?service=registry.docker.io&scope=repository:kalilinux/kali-rolling:pull"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lid/desk/launcher/Term;->json(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 173
    const-string v1, "token"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 174
    .local v0, "token":Ljava/lang/String;
    const-string v1, "application/vnd.docker.distribution.manifest.list.v2+json, application/vnd.oci.image.index.v1+json, application/vnd.docker.distribution.manifest.v2+json, application/vnd.oci.image.manifest.v1+json"

    .line 176
    .local v1, "accept":Ljava/lang/String;
    const-string v2, "https://registry-1.docker.io/v2/kalilinux/kali-rolling/manifests/latest"

    invoke-direct {p0, v2, v0, v1}, Lid/desk/launcher/Term;->json(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 177
    .local v2, "m":Lorg/json/JSONObject;
    const-string v3, "manifests"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    const-string v9, "digest"

    if-eqz v4, :cond_3

    .line 178
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 179
    .local v3, "list":Lorg/json/JSONArray;
    const/4 v4, 0x0

    .line 180
    .local v4, "digest":Ljava/lang/String;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 181
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "platform"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 182
    .local v6, "p":Lorg/json/JSONObject;
    if-eqz v6, :cond_0

    const-string v7, "architecture"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "arm64"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 180
    .end local v6    # "p":Lorg/json/JSONObject;
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 184
    .end local v5    # "i":I
    :cond_1
    :goto_1
    if-eqz v4, :cond_2

    .line 185
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "https://registry-1.docker.io/v2/kalilinux/kali-rolling/manifests/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v0, v1}, Lid/desk/launcher/Term;->json(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    move-object v10, v2

    goto :goto_2

    .line 184
    :cond_2
    new-instance v5, Ljava/io/IOException;

    const-string v6, "Kali arm64 tidak ditemukan"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 177
    .end local v3    # "list":Lorg/json/JSONArray;
    .end local v4    # "digest":Ljava/lang/String;
    :cond_3
    move-object v10, v2

    .line 187
    .end local v2    # "m":Lorg/json/JSONObject;
    .local v10, "m":Lorg/json/JSONObject;
    :goto_2
    iget-object v2, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    invoke-static {v2}, Lid/desk/launcher/Term;->delete(Ljava/io/File;)V

    iget-object v2, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 188
    const-string v2, "layers"

    invoke-virtual {v10, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 189
    .local v11, "layers":Lorg/json/JSONArray;
    const/4 v2, 0x0

    move v12, v2

    .local v12, "i":I
    :goto_3
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v12, v2, :cond_4

    .line 190
    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 191
    .local v13, "l":Lorg/json/JSONObject;
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "kali.part"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v14, v2

    .line 193
    .local v14, "part":Ljava/io/File;
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://registry-1.docker.io/v2/kalilinux/kali-rolling/blobs/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v2, "size"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v2, p0

    move-object v4, v0

    move-object v5, v14

    invoke-direct/range {v2 .. v8}, Lid/desk/launcher/Term;->download(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;JLjava/lang/String;)V

    .line 194
    const-string v2, "Mengekstrak Kali (beberapa menit)..."

    invoke-direct {p0, v2}, Lid/desk/launcher/Term;->say(Ljava/lang/String;)V

    .line 195
    invoke-direct {p0, v14}, Lid/desk/launcher/Term;->extract(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 196
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 189
    .end local v13    # "l":Lorg/json/JSONObject;
    .end local v14    # "part":Ljava/io/File;
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 196
    .restart local v13    # "l":Lorg/json/JSONObject;
    .restart local v14    # "part":Ljava/io/File;
    :catchall_0
    move-exception v2

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    throw v2

    .line 198
    .end local v12    # "i":I
    .end local v13    # "l":Lorg/json/JSONObject;
    .end local v14    # "part":Ljava/io/File;
    :cond_4
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    const-string v4, "usr/bin/bash"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    const-string v4, "usr/bin/script"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 200
    const-string v2, "etc/resolv.conf"

    const-string v3, "nameserver 8.8.8.8\nnameserver 1.1.1.1\n"

    invoke-direct {p0, v2, v3}, Lid/desk/launcher/Term;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    const-string v2, "etc/apt/apt.conf.d/99launcher"

    const-string v3, "APT::Sandbox::User \"root\";\n"

    invoke-direct {p0, v2, v3}, Lid/desk/launcher/Term;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    iget-object v2, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_4

    :cond_5
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Gagal menyimpan status"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 203
    :cond_6
    :goto_4
    return-void

    .line 199
    :cond_7
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Hasil ekstrak tidak lengkap"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 169
    .end local v0    # "token":Ljava/lang/String;
    .end local v1    # "accept":Ljava/lang/String;
    .end local v10    # "m":Lorg/json/JSONObject;
    .end local v11    # "layers":Lorg/json/JSONArray;
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ruang kosong kurang dari 2 GB"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 168
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "HP ini bukan arm64"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private download(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;JLjava/lang/String;)V
    .locals 18
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;
    .param p3, "to"    # Ljava/io/File;
    .param p4, "size"    # J
    .param p6, "digest"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 206
    move-object/from16 v1, p0

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 207
    .local v2, "sha":Ljava/security/MessageDigest;
    const/4 v0, 0x0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-direct {v1, v3, v4, v0}, Lid/desk/launcher/Term;->get(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 208
    .local v5, "in":Ljava/io/InputStream;
    new-instance v0, Ljava/io/FileOutputStream;

    move-object/from16 v6, p3

    invoke-direct {v0, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v7, v0

    .line 210
    .local v7, "out":Ljava/io/OutputStream;
    const/high16 v0, 0x10000

    :try_start_0
    new-array v0, v0, [B

    .line 211
    .local v0, "b":[B
    const-wide/16 v8, 0x0

    .local v8, "done":J
    const-wide/16 v10, 0x0

    .line 212
    .local v10, "last":J
    :goto_0
    invoke-virtual {v5, v0}, Ljava/io/InputStream;->read([B)I

    move-result v12

    move v13, v12

    .local v13, "n":I
    const/4 v14, 0x0

    if-lez v12, :cond_1

    .line 213
    invoke-virtual {v7, v0, v14, v13}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v2, v0, v14, v13}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v14, v13

    add-long/2addr v8, v14

    .line 214
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v10

    const-wide/16 v16, 0x2bc

    cmp-long v12, v14, v16

    if-lez v12, :cond_0

    .line 215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    move-wide v10, v14

    .line 216
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Mengunduh Kali: "

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const/16 v14, 0x14

    shr-long v3, v8, v14

    invoke-virtual {v12, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    shr-long v14, p4, v14

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " MB"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lid/desk/launcher/Term;->say(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    goto :goto_0

    .line 214
    :cond_0
    move-object/from16 v3, p1

    move-object/from16 v4, p2

    goto :goto_0

    .line 219
    .end local v0    # "b":[B
    .end local v8    # "done":J
    .end local v10    # "last":J
    .end local v13    # "n":I
    :cond_1
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "sha256:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 221
    .local v0, "hex":Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v3

    array-length v4, v3

    :goto_1
    if-ge v14, v4, :cond_2

    aget-byte v8, v3, v14

    .local v8, "x":B
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v10, v8, 0xff

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%02x"

    invoke-static {v9, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .end local v8    # "x":B
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 222
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p6

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 223
    return-void

    .line 222
    :cond_3
    new-instance v3, Ljava/io/IOException;

    const-string v8, "Unduhan rusak, coba lagi"

    invoke-direct {v3, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 219
    .end local v0    # "hex":Ljava/lang/StringBuilder;
    :catchall_0
    move-exception v0

    move-object/from16 v4, p6

    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    throw v0
.end method

.method private extract(Ljava/io/File;)V
    .locals 8
    .param p1, "gz"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 226
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "--link2symlink"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "/system/bin/tar"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "-xf"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "-"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "-C"

    aput-object v2, v0, v1

    iget-object v1, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->proot(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 227
    .local v0, "p":Ljava/lang/Process;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 228
    .local v1, "log":Ljava/lang/StringBuilder;
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lid/desk/launcher/Term$3;

    invoke-direct {v3, p0, v0, v1}, Lid/desk/launcher/Term$3;-><init>(Lid/desk/launcher/Term;Ljava/lang/Process;Ljava/lang/StringBuilder;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 236
    .local v2, "drain":Ljava/lang/Thread;
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 238
    const-wide/16 v3, 0x7d0

    :try_start_0
    new-instance v5, Ljava/util/zip/GZIPInputStream;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v7, 0x10000

    invoke-direct {v5, v6, v7}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 239
    .local v5, "in":Ljava/io/InputStream;
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    .local v6, "out":Ljava/io/OutputStream;
    :try_start_1
    invoke-static {v5, v6}, Lid/desk/launcher/Term;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 245
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v6    # "out":Ljava/io/OutputStream;
    nop

    .line 246
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 247
    invoke-virtual {v2, v3, v4}, Ljava/lang/Thread;->join(J)V

    .line 248
    return-void

    .line 240
    .restart local v5    # "in":Ljava/io/InputStream;
    .restart local v6    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v7

    :try_start_3
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .end local v0    # "p":Ljava/lang/Process;
    .end local v1    # "log":Ljava/lang/StringBuilder;
    .end local v2    # "drain":Ljava/lang/Thread;
    .end local p1    # "gz":Ljava/io/File;
    throw v7
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 241
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v6    # "out":Ljava/io/OutputStream;
    .restart local v0    # "p":Ljava/lang/Process;
    .restart local v1    # "log":Ljava/lang/StringBuilder;
    .restart local v2    # "drain":Ljava/lang/Thread;
    .restart local p1    # "gz":Ljava/io/File;
    :catch_0
    move-exception v5

    .line 242
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 243
    invoke-virtual {v2, v3, v4}, Ljava/lang/Thread;->join(J)V

    .line 244
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ekstrak gagal: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v5}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private get(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;
    .param p3, "accept"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x6

    if-ge v0, v1, :cond_4

    .line 143
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    .line 144
    .local v1, "c":Ljava/net/HttpURLConnection;
    const/16 v2, 0x7530

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v2, 0xea60

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 145
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 146
    if-eqz p2, :cond_0

    const-string v2, "https://registry-1.docker.io/v2/kalilinux/kali-rolling"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Bearer "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Authorization"

    invoke-virtual {v1, v3, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :cond_0
    if-eqz p3, :cond_1

    const-string v2, "Accept"

    invoke-virtual {v1, v2, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    :cond_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 149
    .local v2, "code":I
    const/16 v3, 0xc8

    if-ne v2, v3, :cond_2

    return-object v1

    .line 150
    :cond_2
    const/16 v3, 0x12d

    if-lt v2, v3, :cond_3

    const/16 v3, 0x134

    if-gt v2, v3, :cond_3

    const-string v3, "Location"

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 151
    new-instance v4, Ljava/net/URL;

    new-instance v5, Ljava/net/URL;

    invoke-direct {v5, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    .line 152
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 153
    nop

    .line 142
    .end local v1    # "c":Ljava/net/HttpURLConnection;
    .end local v2    # "code":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 155
    .restart local v1    # "c":Ljava/net/HttpURLConnection;
    .restart local v2    # "code":I
    :cond_3
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Server menjawab "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 157
    .end local v0    # "i":I
    .end local v1    # "c":Ljava/net/HttpURLConnection;
    .end local v2    # "code":I
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Terlalu banyak pengalihan"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private varargs guest([Ljava/lang/String;)Ljava/util/List;
    .locals 16
    .param p1, "command"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 115
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0x10

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "--link2symlink"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "--sysvipc"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "--kill-on-exit"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-string v3, "-0"

    const/4 v7, 0x3

    aput-object v3, v2, v7

    const-string v3, "-r"

    const/4 v8, 0x4

    aput-object v3, v2, v8

    iget-object v3, v0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    .line 116
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x5

    aput-object v3, v2, v9

    const/4 v3, 0x6

    const-string v10, "-b"

    aput-object v10, v2, v3

    const-string v11, "/dev"

    const/4 v12, 0x7

    aput-object v11, v2, v12

    const/16 v11, 0x8

    aput-object v10, v2, v11

    const-string v13, "/proc"

    const/16 v14, 0x9

    aput-object v13, v2, v14

    const/16 v13, 0xa

    aput-object v10, v2, v13

    const/16 v13, 0xb

    const-string v15, "/sys"

    aput-object v15, v2, v13

    const/16 v13, 0xc

    aput-object v10, v2, v13

    const/16 v13, 0xd

    const-string v15, "/dev/urandom:/dev/random"

    aput-object v15, v2, v13

    const/16 v13, 0xe

    aput-object v10, v2, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v0, Lid/desk/launcher/Term;->tmp:Ljava/io/File;

    .line 118
    invoke-virtual {v15}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, ":/dev/shm"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/16 v15, 0xf

    aput-object v13, v2, v15

    .line 115
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 119
    .local v1, "a":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/io/File;

    const-string v13, "/sdcard"

    invoke-direct {v2, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "/sdcard:/sdcard"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    :cond_0
    new-array v2, v14, [Ljava/lang/String;

    const-string v10, "-w"

    aput-object v10, v2, v4

    const-string v4, "/root"

    aput-object v4, v2, v5

    const-string v4, "/usr/bin/env"

    aput-object v4, v2, v6

    const-string v4, "-i"

    aput-object v4, v2, v7

    const-string v4, "HOME=/root"

    aput-object v4, v2, v8

    const-string v4, "USER=root"

    aput-object v4, v2, v9

    const-string v4, "TERM=xterm-256color"

    aput-object v4, v2, v3

    const-string v3, "LANG=C.UTF-8"

    aput-object v3, v2, v12

    const-string v3, "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

    aput-object v3, v2, v11

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 122
    invoke-static/range {p1 .. p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 123
    return-object v1
.end method

.method private js(Ljava/lang/String;)V
    .locals 2
    .param p1, "code"    # Ljava/lang/String;

    .line 48
    iget-object v0, p0, Lid/desk/launcher/Term;->web:Landroid/webkit/WebView;

    new-instance v1, Lid/desk/launcher/Term$1;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/Term$1;-><init>(Lid/desk/launcher/Term;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 49
    return-void
.end method

.method private json(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "token"    # Ljava/lang/String;
    .param p3, "accept"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    invoke-direct {p0, p1, p2, p3}, Lid/desk/launcher/Term;->get(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 162
    .local v0, "in":Ljava/io/InputStream;
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 163
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    invoke-static {v0, v1}, Lid/desk/launcher/Term;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 164
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 163
    :catchall_0
    move-exception v2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    throw v2
.end method

.method private ocListening()Z
    .locals 8

    .line 425
    const/4 v0, 0x0

    .line 426
    .local v0, "other":I
    :try_start_0
    invoke-virtual {p0}, Lid/desk/launcher/Term;->ocPort()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 427
    :goto_0
    iget v1, p0, Lid/desk/launcher/Term;->ocServePort:I

    filled-new-array {v1, v0}, [I

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    const/4 v4, 0x2

    if-ge v3, v4, :cond_1

    aget v4, v1, v3

    .line 428
    .local v4, "p":I
    if-gtz v4, :cond_0

    goto :goto_4

    .line 429
    :cond_0
    new-instance v5, Ljava/net/Socket;

    invoke-direct {v5}, Ljava/net/Socket;-><init>()V

    .line 430
    .local v5, "s":Ljava/net/Socket;
    :try_start_1
    new-instance v6, Ljava/net/InetSocketAddress;

    const-string v7, "127.0.0.1"

    invoke-direct {v6, v7, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v7, 0xc8

    invoke-virtual {v5, v6, v7}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 432
    :try_start_2
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    .line 430
    :goto_2
    const/4 v1, 0x1

    return v1

    .line 432
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_2
    move-exception v2

    :goto_3
    throw v1

    .line 431
    :catch_3
    move-exception v6

    .line 432
    :try_start_4
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception v6

    .line 427
    .end local v4    # "p":I
    .end local v5    # "s":Ljava/net/Socket;
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 434
    :cond_1
    return v2
.end method

.method private proot(Ljava/util/List;)Ljava/lang/ProcessBuilder;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/ProcessBuilder;"
        }
    .end annotation

    .line 101
    .local p1, "args":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 102
    .local v0, "cmd":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    const-string v3, "proot"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 104
    new-instance v1, Ljava/lang/ProcessBuilder;

    invoke-direct {v1, v0}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    .line 105
    .local v1, "pb":Ljava/lang/ProcessBuilder;
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v2

    .line 106
    .local v2, "e":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v3, "LD_PRELOAD"

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v3, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LD_LIBRARY_PATH"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    const-string v5, "loader"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PROOT_LOADER"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    iget-object v3, p0, Lid/desk/launcher/Term;->tmp:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "PROOT_TMP_DIR"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 111
    return-object v1
.end method

.method private say(Ljava/lang/String;)V
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.termStatus&&termStatus("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->js(Ljava/lang/String;)V

    return-void
.end method

.method private static slurp(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    .param p0, "f"    # Ljava/io/File;

    .line 507
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 508
    .local v0, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .local v1, "o":Ljava/io/ByteArrayOutputStream;
    invoke-static {v0, v1}, Lid/desk/launcher/Term;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 509
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 508
    return-object v2

    .line 509
    .end local v1    # "o":Ljava/io/ByteArrayOutputStream;
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .end local p0    # "f":Ljava/io/File;
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 510
    .end local v0    # "in":Ljava/io/InputStream;
    .restart local p0    # "f":Ljava/io/File;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method private toolStamp()Ljava/lang/String;
    .locals 3

    .line 57
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v0, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 58
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method private declared-synchronized tools()V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 68
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    iget-object v0, p0, Lid/desk/launcher/Term;->tmp:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 69
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    const-string v2, ".stamp"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 70
    .local v0, "stampFile":Ljava/io/File;
    invoke-direct {p0}, Lid/desk/launcher/Term;->toolStamp()Ljava/lang/String;

    move-result-object v1

    .line 71
    .local v1, "stamp":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    int-to-long v7, v2

    cmp-long v2, v5, v7

    if-nez v2, :cond_0

    move v2, v4

    goto :goto_0

    .end local p0    # "this":Lid/desk/launcher/Term;
    :cond_0
    move v2, v3

    .line 72
    .local v2, "ok":Z
    :goto_0
    if-eqz v2, :cond_1

    .line 74
    :try_start_1
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 75
    .local v5, "in":Ljava/io/InputStream;
    :try_start_2
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .local v6, "o":Ljava/io/ByteArrayOutputStream;
    invoke-static {v5, v6}, Lid/desk/launcher/Term;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    const-string v7, "UTF-8"

    invoke-virtual {v6, v7}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v2, v7

    .end local v6    # "o":Ljava/io/ByteArrayOutputStream;
    :try_start_3
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 76
    .end local v5    # "in":Ljava/io/InputStream;
    goto :goto_1

    .line 75
    .restart local v5    # "in":Ljava/io/InputStream;
    :catchall_0
    move-exception v6

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .end local v0    # "stampFile":Ljava/io/File;
    .end local v1    # "stamp":Ljava/lang/String;
    .end local v2    # "ok":Z
    throw v6
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 76
    .end local v5    # "in":Ljava/io/InputStream;
    .restart local v0    # "stampFile":Ljava/io/File;
    .restart local v1    # "stamp":Ljava/lang/String;
    .restart local v2    # "ok":Z
    :catch_0
    move-exception v5

    .local v5, "e":Ljava/io/IOException;
    const/4 v2, 0x0

    .line 78
    .end local v5    # "e":Ljava/io/IOException;
    :cond_1
    :goto_1
    if-eqz v2, :cond_4

    :try_start_4
    sget-object v5, Lid/desk/launcher/Term;->TOOL_FILES:[Ljava/lang/String;

    array-length v6, v5

    move v7, v3

    :goto_2
    if-ge v7, v6, :cond_4

    aget-object v8, v5, v7

    .local v8, "n":Ljava/lang/String;
    new-instance v9, Ljava/io/File;

    iget-object v10, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    invoke-direct {v9, v10, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v9, "f":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v9}, Ljava/io/File;->canExecute()Z

    move-result v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-nez v10, :cond_2

    goto :goto_3

    .end local v8    # "n":Ljava/lang/String;
    .end local v9    # "f":Ljava/io/File;
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .restart local v8    # "n":Ljava/lang/String;
    .restart local v9    # "f":Ljava/io/File;
    :cond_3
    :goto_3
    const/4 v2, 0x0

    .line 79
    .end local v8    # "n":Ljava/lang/String;
    .end local v9    # "f":Ljava/io/File;
    :cond_4
    if-eqz v2, :cond_5

    monitor-exit p0

    return-void

    .line 80
    :cond_5
    :try_start_5
    sget-object v5, Lid/desk/launcher/Term;->TOOL_FILES:[Ljava/lang/String;

    array-length v6, v5

    :goto_4
    if-ge v3, v6, :cond_8

    aget-object v7, v5, v3

    .line 81
    .local v7, "n":Ljava/lang/String;
    new-instance v8, Ljava/io/File;

    iget-object v9, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    invoke-direct {v8, v9, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v8, "f":Ljava/io/File;
    new-instance v9, Ljava/io/File;

    iget-object v10, p0, Lid/desk/launcher/Term;->tools:Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ".new"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    .local v9, "part":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 83
    iget-object v10, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "proot/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10

    .line 84
    .local v10, "in":Ljava/io/InputStream;
    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 85
    .local v11, "out":Ljava/io/OutputStream;
    :try_start_6
    invoke-static {v10, v11}, Lid/desk/launcher/Term;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    .line 86
    invoke-virtual {v9, v4, v4}, Ljava/io/File;->setExecutable(ZZ)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 87
    invoke-virtual {v9, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 80
    .end local v7    # "n":Ljava/lang/String;
    .end local v8    # "f":Ljava/io/File;
    .end local v9    # "part":Ljava/io/File;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v11    # "out":Ljava/io/OutputStream;
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 87
    .restart local v7    # "n":Ljava/lang/String;
    .restart local v8    # "f":Ljava/io/File;
    .restart local v9    # "part":Ljava/io/File;
    .restart local v10    # "in":Ljava/io/InputStream;
    .restart local v11    # "out":Ljava/io/OutputStream;
    :cond_6
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Tidak bisa memasang "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 86
    :cond_7
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Tidak bisa mengaktifkan "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 85
    :catchall_1
    move-exception v3

    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v10}, Ljava/io/InputStream;->close()V

    throw v3

    .line 89
    .end local v7    # "n":Ljava/lang/String;
    .end local v8    # "f":Ljava/io/File;
    .end local v9    # "part":Ljava/io/File;
    .end local v10    # "in":Ljava/io/InputStream;
    .end local v11    # "out":Ljava/io/OutputStream;
    :cond_8
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 90
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 91
    .local v3, "out":Ljava/io/OutputStream;
    :try_start_8
    const-string v4, "UTF-8"

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    goto :goto_5

    :catchall_2
    move-exception v4

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 93
    .end local v3    # "out":Ljava/io/OutputStream;
    :cond_9
    :goto_5
    monitor-exit p0

    return-void

    .line 67
    .end local v0    # "stampFile":Ljava/io/File;
    .end local v1    # "stamp":Ljava/lang/String;
    .end local v2    # "ok":Z
    :catchall_3
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw v0
.end method

.method private write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "rel"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 252
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 253
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 254
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 255
    .local v1, "o":Ljava/io/OutputStream;
    :try_start_0
    const-string v2, "UTF-8"

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 256
    return-void

    .line 255
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    throw v2
.end method


# virtual methods
.method aiUpload(Ljava/io/File;)Ljava/lang/String;
    .locals 8
    .param p1, "src"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 362
    iget-object v0, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 363
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 364
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x4000000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_5

    .line 365
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    const-string v2, "root/ai-upload"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 366
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Gagal menyiapkan folder lampiran"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 367
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[^A-Za-z0-9._-]"

    const-string v3, "_"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 368
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "berkas"

    .line 369
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 370
    .local v2, "dst":Ljava/io/File;
    const/4 v3, 0x2

    .local v3, "i":I
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 371
    .end local v3    # "i":I
    :cond_3
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 372
    .local v3, "in":Ljava/io/InputStream;
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 374
    .local v4, "out":Ljava/io/OutputStream;
    const/high16 v5, 0x10000

    :try_start_0
    new-array v5, v5, [B

    .line 375
    .local v5, "b":[B
    :goto_2
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "n":I
    if-lez v6, :cond_4

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v7}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 377
    .end local v5    # "b":[B
    .end local v7    # "n":I
    :cond_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 378
    nop

    .line 379
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "/root/ai-upload/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 377
    :catchall_0
    move-exception v5

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 378
    throw v5

    .line 364
    .end local v0    # "dir":Ljava/io/File;
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "dst":Ljava/io/File;
    .end local v3    # "in":Ljava/io/InputStream;
    .end local v4    # "out":Ljava/io/OutputStream;
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Berkas terlalu besar (maks 64 MB)"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 363
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Berkas tidak bisa dibaca"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 362
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Kali Linux belum terpasang"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method declared-synchronized close(I)V
    .locals 2
    .param p1, "id"    # I

    monitor-enter p0

    .line 331
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Process;

    .line 332
    .local v0, "p":Ljava/lang/Process;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 333
    .end local p0    # "this":Lid/desk/launcher/Term;
    :cond_0
    monitor-exit p0

    return-void

    .line 330
    .end local v0    # "p":Ljava/lang/Process;
    .end local p1    # "id":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method guiState()Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 344
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 345
    .local v0, "o":Lorg/json/JSONObject;
    invoke-virtual {p0}, Lid/desk/launcher/Term;->ocInstalled()Z

    move-result v1

    .line 346
    .local v1, "inst":Z
    iget-object v2, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v3, "ready"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 347
    const-string v2, "oc"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 350
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v4, p0, Lid/desk/launcher/Term;->ocServeProc:Ljava/lang/Process;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lid/desk/launcher/Term;->ocServeProc:Ljava/lang/Process;

    invoke-virtual {v4}, Ljava/lang/Process;->isAlive()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    const-string v5, "ocrun"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 351
    if-eqz v1, :cond_1

    invoke-direct {p0}, Lid/desk/launcher/Term;->ocListening()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    const-string v3, "ocalive"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 352
    return-object v0
.end method

.method declared-synchronized input(ILjava/lang/String;)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "s"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 317
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Process;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 318
    .local v0, "p":Ljava/lang/Process;
    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    .line 319
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 320
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 321
    monitor-exit p0

    return-void

    .line 316
    .end local v0    # "p":Ljava/lang/Process;
    .end local p0    # "this":Lid/desk/launcher/Term;
    .end local p1    # "id":I
    .end local p2    # "s":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method declared-synchronized install()V
    .locals 2

    monitor-enter p0

    .line 129
    :try_start_0
    iget-boolean v0, p0, Lid/desk/launcher/Term;->installing:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/Term;->installing:Z

    .line 131
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lid/desk/launcher/Term$2;

    invoke-direct {v1, p0}, Lid/desk/launcher/Term$2;-><init>(Lid/desk/launcher/Term;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 138
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    monitor-exit p0

    return-void

    .line 129
    .end local p0    # "this":Lid/desk/launcher/Term;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 128
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method ocCfg()Ljava/lang/String;
    .locals 3

    .line 440
    iget-object v0, p0, Lid/desk/launcher/Term;->ocCfgCache:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Term;->ocCfgCache:Ljava/lang/String;

    return-object v0

    .line 442
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    const-string v2, "root/.config/opencode/service.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 443
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Lid/desk/launcher/Term;->slurp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lid/desk/launcher/Term;->ocCfgCache:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .end local v0    # "f":Ljava/io/File;
    :cond_1
    goto :goto_0

    .line 444
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 445
    const-string v0, "{}"

    iput-object v0, p0, Lid/desk/launcher/Term;->ocCfgCache:Ljava/lang/String;

    return-object v0
.end method

.method ocCfgReload()V
    .locals 1

    .line 455
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/Term;->ocCfgCache:Ljava/lang/String;

    return-void
.end method

.method ocInstalled()Z
    .locals 3

    .line 357
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    const-string v2, "root/.opencode/bin/opencode"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    return v0
.end method

.method ocLog()Ljava/lang/String;
    .locals 3

    .line 473
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    const-string v2, "tmp/oc.log"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lid/desk/launcher/Term;->slurp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method ocPass()Ljava/lang/String;
    .locals 2

    .line 452
    const-string v0, "\"password\"\\s*:\\s*\"([^\"]*)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {p0}, Lid/desk/launcher/Term;->ocCfg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 453
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "rahasia123"

    :goto_0
    return-object v1
.end method

.method ocPort()Ljava/lang/String;
    .locals 2

    .line 448
    const-string v0, "\"port\"\\s*:\\s*(\\d{2,5})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {p0}, Lid/desk/launcher/Term;->ocCfg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 449
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "49374"

    :goto_0
    return-object v1
.end method

.method declared-synchronized ocServe(Ljava/lang/String;)V
    .locals 2
    .param p1, "port"    # Ljava/lang/String;

    monitor-enter p0

    .line 387
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lid/desk/launcher/Term;->ocInstalled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 388
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/Term;->ocServeProc:Ljava/lang/Process;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/Term;->ocServeProc:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    monitor-exit p0

    return-void

    .line 389
    .end local p0    # "this":Lid/desk/launcher/Term;
    :cond_1
    :try_start_1
    invoke-direct {p0}, Lid/desk/launcher/Term;->tools()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 390
    :goto_0
    :try_start_2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lid/desk/launcher/Term$5;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/Term$5;-><init>(Lid/desk/launcher/Term;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 401
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 402
    monitor-exit p0

    return-void

    .line 387
    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    .line 386
    .end local p1    # "port":Ljava/lang/String;
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method ocServePass()Ljava/lang/String;
    .locals 5

    .line 416
    const-string v0, ""

    :try_start_0
    const-string v1, "server password (\\S+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lid/desk/launcher/Term;->root:Ljava/io/File;

    const-string v4, "tmp/oc.log"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lid/desk/launcher/Term;->slurp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 417
    .local v1, "m":Ljava/util/regex/Matcher;
    move-object v2, v0

    .line 418
    .local v2, "last":Ljava/lang/String;
    :goto_0
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v2, v3

    goto :goto_0

    .line 419
    :cond_0
    return-object v2

    .line 420
    .end local v1    # "m":Ljava/util/regex/Matcher;
    .end local v2    # "last":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 421
    return-object v0
.end method

.method ocServePort()I
    .locals 1

    .line 404
    iget v0, p0, Lid/desk/launcher/Term;->ocServePort:I

    return v0
.end method

.method ocSetPort(Ljava/lang/String;)V
    .locals 2
    .param p1, "port"    # Ljava/lang/String;

    .line 459
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/Term;->ocCfgCache:Ljava/lang/String;

    .line 460
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lid/desk/launcher/Term$6;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/Term$6;-><init>(Lid/desk/launcher/Term;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 468
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 469
    return-void
.end method

.method declared-synchronized ocSetup()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 478
    :try_start_0
    iget-boolean v0, p0, Lid/desk/launcher/Term;->ocSetupRunning:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 479
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/Term;->ocSetupRunning:Z

    .line 480
    invoke-direct {p0}, Lid/desk/launcher/Term;->tools()V

    .line 481
    const-string v1, "usr/local/sbin/launcher-fix"

    const-string v2, "g(){ getent group \"$1\" >/dev/null || echo \"$1:x:$2:\" >> /etc/group; }\nu(){ g \"$1\" \"$2\"; getent passwd \"$1\" >/dev/null || { echo \"$1:x:$2:$2::/nonexistent:/usr/sbin/nologin\" >> /etc/passwd; echo \"$1:!:20000::::::\" >> /etc/shadow; }; }\ng _ssh 901; u messagebus 902; u systemd-timesync 903; u systemd-network 904; u systemd-resolve 905; u tss 906\nprintf \'#!/bin/sh\\nexit 101\\n\' > /usr/sbin/policy-rc.d; chmod 755 /usr/sbin/policy-rc.d\nfor f in /usr/bin/systemctl /usr/bin/systemd-machine-id-setup /usr/bin/journalctl /usr/bin/systemd-sysusers /usr/bin/systemd-tmpfiles /usr/bin/udevadm; do\n  [ \"$(readlink $f)\" = /bin/true ] && continue\n  dpkg-divert --local --rename --add $f && ln -sf /bin/true $f\ndone\ngrep -qsE \'^[0-9a-f]{32}$\' /etc/machine-id || { rm -f /etc/machine-id; tr -d - </proc/sys/kernel/random/uuid >/etc/machine-id; }\n"

    invoke-direct {p0, v1, v2}, Lid/desk/launcher/Term;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "/bin/sh"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "-c"

    aput-object v2, v1, v0

    const-string v0, "sh /usr/local/sbin/launcher-fix >/dev/null 2>&1; export DEBIAN_FRONTEND=noninteractive; (command -v curl >/dev/null 2>&1 && command -v unzip >/dev/null 2>&1) || (apt-get -o APT::Sandbox::User=root update && apt-get -o APT::Sandbox::User=root install -y --no-install-recommends curl ca-certificates unzip); curl -fsSL --http1.1 --retry 3 --retry-delay 2 -o /tmp/ocinstall.sh https://opencode.ai/install && bash /tmp/ocinstall.sh"

    const/4 v2, 0x2

    aput-object v0, v1, v2

    invoke-direct {p0, v1}, Lid/desk/launcher/Term;->guest([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->proot(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 487
    .local v0, "p":Ljava/lang/Process;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/desk/launcher/Term$7;

    invoke-direct {v2, p0, v0}, Lid/desk/launcher/Term$7;-><init>(Lid/desk/launcher/Term;Ljava/lang/Process;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 502
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 503
    monitor-exit p0

    return-void

    .line 478
    .end local v0    # "p":Ljava/lang/Process;
    .end local p0    # "this":Lid/desk/launcher/Term;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 477
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method declared-synchronized ocStop()V
    .locals 2

    monitor-enter p0

    .line 408
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->ocServeProc:Ljava/lang/Process;

    .line 409
    .local v0, "p":Ljava/lang/Process;
    const/4 v1, 0x0

    iput-object v1, p0, Lid/desk/launcher/Term;->ocServeProc:Ljava/lang/Process;

    const/4 v1, 0x0

    iput v1, p0, Lid/desk/launcher/Term;->ocServePort:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 410
    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .end local p0    # "this":Lid/desk/launcher/Term;
    :catch_0
    move-exception v1

    .line 411
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 407
    .end local v0    # "p":Ljava/lang/Process;
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method resize(III)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "cols"    # I
    .param p3, "rows"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 324
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 325
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "/bin/sh"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "-c"

    aput-object v2, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stty -F \"$(cat /root/.tty"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")\" cols "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rows "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->guest([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->proot(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 326
    .local v0, "p":Ljava/lang/Process;
    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 327
    .local v1, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-static {v1, v2}, Lid/desk/launcher/Term;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 328
    return-void

    .line 327
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v2

    .line 324
    .end local v0    # "p":Ljava/lang/Process;
    .end local v1    # "in":Ljava/io/InputStream;
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method declared-synchronized start(III)V
    .locals 3
    .param p1, "id"    # I
    .param p2, "cols"    # I
    .param p3, "rows"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 285
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 286
    :cond_0
    invoke-direct {p0}, Lid/desk/launcher/Term;->tools()V

    .line 287
    const-string v0, "usr/local/sbin/launcher-fix"

    const-string v1, "g(){ getent group \"$1\" >/dev/null || echo \"$1:x:$2:\" >> /etc/group; }\nu(){ g \"$1\" \"$2\"; getent passwd \"$1\" >/dev/null || { echo \"$1:x:$2:$2::/nonexistent:/usr/sbin/nologin\" >> /etc/passwd; echo \"$1:!:20000::::::\" >> /etc/shadow; }; }\ng _ssh 901; u messagebus 902; u systemd-timesync 903; u systemd-network 904; u systemd-resolve 905; u tss 906\nprintf \'#!/bin/sh\\nexit 101\\n\' > /usr/sbin/policy-rc.d; chmod 755 /usr/sbin/policy-rc.d\nfor f in /usr/bin/systemctl /usr/bin/systemd-machine-id-setup /usr/bin/journalctl /usr/bin/systemd-sysusers /usr/bin/systemd-tmpfiles /usr/bin/udevadm; do\n  [ \"$(readlink $f)\" = /bin/true ] && continue\n  dpkg-divert --local --rename --add $f && ln -sf /bin/true $f\ndone\ngrep -qsE \'^[0-9a-f]{32}$\' /etc/machine-id || { rm -f /etc/machine-id; tr -d - </proc/sys/kernel/random/uuid >/etc/machine-id; }\n"

    invoke-direct {p0, v0, v1}, Lid/desk/launcher/Term;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    iget-object v0, p0, Lid/desk/launcher/Term;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lid/desk/launcher/DeskCtl;->writeFiles(Landroid/content/Context;)V

    .line 289
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "/usr/bin/script"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "-qfc"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sh /usr/local/sbin/launcher-fix >/dev/null 2>&1; cd /root; stty cols "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rows "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; tty >/root/.tty"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; exec /bin/bash -l"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "/dev/null"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->guest([Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/Term;->proot(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    .line 290
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 291
    .local v0, "p":Ljava/lang/Process;
    iget-object v1, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/desk/launcher/Term$4;

    invoke-direct {v2, p0, v0, p1}, Lid/desk/launcher/Term$4;-><init>(Lid/desk/launcher/Term;Ljava/lang/Process;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 313
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 314
    monitor-exit p0

    return-void

    .line 285
    .end local v0    # "p":Ljava/lang/Process;
    .end local p0    # "this":Lid/desk/launcher/Term;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 284
    .end local p1    # "id":I
    .end local p2    # "cols":I
    .end local p3    # "rows":I
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method state()Ljava/lang/String;
    .locals 1

    .line 42
    iget-boolean v0, p0, Lid/desk/launcher/Term;->installing:Z

    if-eqz v0, :cond_0

    const-string v0, "install"

    return-object v0

    .line 43
    :cond_0
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "jalan"

    monitor-exit p0

    return-object v0

    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    iget-object v0, p0, Lid/desk/launcher/Term;->ready:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "siap"

    goto :goto_0

    :cond_2
    const-string v0, "kosong"

    :goto_0
    return-object v0

    .line 43
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    .line 336
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Process;

    .local v1, "p":Ljava/lang/Process;
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .end local v1    # "p":Ljava/lang/Process;
    goto :goto_0

    .line 337
    .end local p0    # "this":Lid/desk/launcher/Term;
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/Term;->shells:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 338
    monitor-exit p0

    return-void

    .line 335
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
