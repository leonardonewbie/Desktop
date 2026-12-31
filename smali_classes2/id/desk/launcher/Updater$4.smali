.class Lid/desk/launcher/Updater$4;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Updater;->download(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$apk:Ljava/lang/String;

.field final synthetic val$pd:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Landroid/app/ProgressDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lid/desk/launcher/Updater$4;->val$apk:Ljava/lang/String;

    iput-object p3, p0, Lid/desk/launcher/Updater$4;->val$pd:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    .line 128
    move-object/from16 v1, p0

    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "update"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 129
    new-instance v2, Ljava/io/File;

    const-string v3, "update.apk"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 130
    .local v2, "out":Ljava/io/File;
    new-instance v3, Ljava/net/URL;

    iget-object v4, v1, Lid/desk/launcher/Updater$4;->val$apk:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 131
    .local v3, "c":Ljava/net/HttpURLConnection;
    const/16 v4, 0x3a98

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x4e20

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 132
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v4

    .line 133
    .local v4, "len":I
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 134
    .local v5, "in":Ljava/io/InputStream;
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 135
    .local v6, "os":Ljava/io/OutputStream;
    const v7, 0x8000

    new-array v7, v7, [B

    .local v7, "buf":[B
    const-wide/16 v8, 0x0

    .local v8, "got":J
    const-wide/32 v10, 0xc800000

    .line 136
    .local v10, "max":J
    :goto_0
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v12

    move v13, v12

    .local v13, "n":I
    if-lez v12, :cond_2

    .line 137
    const/4 v12, 0x0

    invoke-virtual {v6, v7, v12, v13}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v14, v13

    add-long/2addr v8, v14

    .line 138
    cmp-long v12, v8, v10

    if-gtz v12, :cond_1

    .line 139
    if-lez v4, :cond_0

    const-wide/16 v14, 0x64

    mul-long/2addr v14, v8

    move-object v12, v7

    move-wide/from16 v16, v8

    .end local v7    # "buf":[B
    .end local v8    # "got":J
    .local v12, "buf":[B
    .local v16, "got":J
    int-to-long v7, v4

    div-long/2addr v14, v7

    long-to-int v7, v14

    .local v7, "p":I
    iget-object v8, v1, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    new-instance v9, Lid/desk/launcher/Updater$4$1;

    invoke-direct {v9, v1, v7}, Lid/desk/launcher/Updater$4$1;-><init>(Lid/desk/launcher/Updater$4;I)V

    invoke-virtual {v8, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .end local v7    # "p":I
    goto :goto_1

    .end local v12    # "buf":[B
    .end local v16    # "got":J
    .local v7, "buf":[B
    .restart local v8    # "got":J
    :cond_0
    move-object v12, v7

    move-wide/from16 v16, v8

    .line 136
    .end local v7    # "buf":[B
    .end local v8    # "got":J
    .end local v13    # "n":I
    .restart local v12    # "buf":[B
    .restart local v16    # "got":J
    :goto_1
    move-object v7, v12

    move-wide/from16 v8, v16

    goto :goto_0

    .line 138
    .end local v12    # "buf":[B
    .end local v16    # "got":J
    .restart local v7    # "buf":[B
    .restart local v8    # "got":J
    .restart local v13    # "n":I
    :cond_1
    move-object v12, v7

    move-wide/from16 v16, v8

    .end local v7    # "buf":[B
    .end local v8    # "got":J
    .restart local v12    # "buf":[B
    .restart local v16    # "got":J
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    new-instance v7, Ljava/lang/Exception;

    const-string v8, "file terlalu besar"

    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v7

    .line 141
    .end local v12    # "buf":[B
    .end local v16    # "got":J
    .restart local v7    # "buf":[B
    .restart local v8    # "got":J
    :cond_2
    move-object v12, v7

    .end local v7    # "buf":[B
    .restart local v12    # "buf":[B
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 142
    iget-object v7, v1, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-static {v7, v14}, Lid/desk/launcher/SignatureGuard;->matchesCurrent(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v7

    .line 143
    .local v7, "ok":Z
    iget-object v14, v1, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    new-instance v15, Lid/desk/launcher/Updater$4$2;

    invoke-direct {v15, v1, v7, v2}, Lid/desk/launcher/Updater$4$2;-><init>(Lid/desk/launcher/Updater$4;ZLjava/io/File;)V

    invoke-virtual {v14, v15}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 151
    .end local v0    # "dir":Ljava/io/File;
    .end local v2    # "out":Ljava/io/File;
    .end local v3    # "c":Ljava/net/HttpURLConnection;
    .end local v4    # "len":I
    .end local v5    # "in":Ljava/io/InputStream;
    .end local v6    # "os":Ljava/io/OutputStream;
    .end local v7    # "ok":Z
    .end local v8    # "got":J
    .end local v10    # "max":J
    .end local v12    # "buf":[B
    .end local v13    # "n":I
    goto :goto_2

    .line 149
    :catch_0
    move-exception v0

    .line 150
    .local v0, "e":Ljava/lang/Exception;
    iget-object v2, v1, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    new-instance v3, Lid/desk/launcher/Updater$4$3;

    invoke-direct {v3, v1, v0}, Lid/desk/launcher/Updater$4$3;-><init>(Lid/desk/launcher/Updater$4;Ljava/lang/Exception;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 152
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    return-void
.end method
