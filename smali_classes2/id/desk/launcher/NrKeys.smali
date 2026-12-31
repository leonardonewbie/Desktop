.class public Lid/desk/launcher/NrKeys;
.super Ljava/lang/Object;
.source "NrKeys.java"


# Baca API key 9Router langsung dari ~/.9router di rootfs Kali (tanpa terminal).
.method public static read(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONArray;
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    const-string v2, "keys"
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    # up = port 20128 menerima koneksi
    const/4 v2, 0x0
    new-instance v3, Ljava/net/Socket;
    invoke-direct {v3}, Ljava/net/Socket;-><init>()V
    :try_s
    new-instance v4, Ljava/net/InetSocketAddress;
    const-string v5, "127.0.0.1"
    const/16 v6, 0x4ea0
    invoke-direct {v4, v5, v6}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V
    const/16 v5, 0x320
    invoke-virtual {v3, v4, v5}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    const/4 v2, 0x1
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_e
    .catch Ljava/io/IOException; {:try_s .. :try_e} :down
    goto :port_done
    :down
    :port_done
    const-string v3, "up"
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v2
    new-instance v3, Ljava/io/File;
    const-string v4, "kali/root/root/.9router/db/data.sqlite"
    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z
    move-result v2
    const-string v4, "found"
    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    if-nez v2, :has_db
    return-object v0

    # salin db + wal ke cache, supaya berkas asli milik 9Router tidak disentuh
    :has_db
    new-instance v2, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v4
    const-string v5, "nrkeys.sqlite"
    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v3, v2}, Lid/desk/launcher/NrKeys;->copy(Ljava/io/File;Ljava/io/File;)V

    new-instance v4, Ljava/io/File;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, "-wal"
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, "-wal"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z
    move-result v6
    if-eqz v6, :open
    invoke-static {v4, v5}, Lid/desk/launcher/NrKeys;->copy(Ljava/io/File;Ljava/io/File;)V

    :open
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x0
    const/4 v6, 0x0
    invoke-static {v3, v4, v6}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v3

    const-string v6, "SELECT \"key\" FROM apiKeys WHERE isActive IS NULL OR isActive != 0 ORDER BY createdAt"
    invoke-virtual {v3, v6, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v4

    :next
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z
    move-result v6
    if-eqz v6, :done
    const/4 v6, 0x0
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    goto :next

    :done
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    return-object v0
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/FileInputStream;
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    new-instance v1, Ljava/io/FileOutputStream;
    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const v2, 0x10000
    new-array v2, v2, [B

    :loop
    invoke-virtual {v0, v2}, Ljava/io/FileInputStream;->read([B)I
    move-result v3
    if-lez v3, :end
    const/4 v4, 0x0
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    goto :loop

    :end
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    return-void
.end method
