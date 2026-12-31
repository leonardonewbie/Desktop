.class public Lid/desk/launcher/Updater;
.super Ljava/lang/Object;
.source "Updater.java"


# static fields
.field static final INTERVAL:J = 0x124f80L

.field static final REPO:Ljava/lang/String; = "leonardonewbie/Desktop"

.field private static busy:Z

.field static volatile foundApk:Ljava/lang/String;

.field static volatile foundNotes:Ljava/lang/String;

.field static volatile foundTag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-string v0, ""

    sput-object v0, Lid/desk/launcher/Updater;->foundTag:Ljava/lang/String;

    sput-object v0, Lid/desk/launcher/Updater;->foundNotes:Ljava/lang/String;

    sput-object v0, Lid/desk/launcher/Updater;->foundApk:Ljava/lang/String;

    .line 31
    const/4 v0, 0x0

    sput-boolean v0, Lid/desk/launcher/Updater;->busy:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    invoke-static {p0}, Lid/desk/launcher/Updater;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .line 26
    sput-boolean p0, Lid/desk/launcher/Updater;->busy:Z

    return p0
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Landroid/app/Activity;
    .param p1, "x1"    # Landroid/content/SharedPreferences;
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/lang/String;
    .param p4, "x4"    # Ljava/lang/String;

    .line 26
    invoke-static {p0, p1, p2, p3, p4}, Lid/desk/launcher/Updater;->dialog(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Landroid/app/Activity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 26
    invoke-static {p0, p1}, Lid/desk/launcher/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;Ljava/io/File;)V
    .locals 0
    .param p0, "x0"    # Landroid/app/Activity;
    .param p1, "x1"    # Ljava/io/File;

    .line 26
    invoke-static {p0, p1}, Lid/desk/launcher/Updater;->install(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method

.method static check(Landroid/app/Activity;Z)V
    .locals 6
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "auto"    # Z

    .line 35
    const-string v0, "upd"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 36
    .local v0, "sp":Landroid/content/SharedPreferences;
    sget-boolean v1, Lid/desk/launcher/Updater;->busy:Z

    if-eqz v1, :cond_0

    return-void

    .line 37
    :cond_0
    if-eqz p1, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "last"

    const-wide/16 v4, 0x0

    invoke-interface {v0, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x124f80

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    return-void

    .line 38
    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lid/desk/launcher/Updater;->busy:Z

    .line 39
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/desk/launcher/Updater$1;

    invoke-direct {v2, v0, p0, p1}, Lid/desk/launcher/Updater$1;-><init>(Landroid/content/SharedPreferences;Landroid/app/Activity;Z)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 89
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 90
    return-void
.end method

.method static cmp(Ljava/lang/String;Ljava/lang/String;)I
    .locals 6
    .param p0, "a"    # Ljava/lang/String;
    .param p1, "b"    # Ljava/lang/String;

    .line 203
    const-string v0, "[^0-9.]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\."

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .local v2, "x":[Ljava/lang/String;
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 204
    .local v0, "y":[Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v3, v2

    array-length v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v4, 0x0

    if-ge v1, v3, :cond_4

    .line 205
    array-length v3, v2

    if-ge v1, v3, :cond_0

    aget-object v3, v2, v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    aget-object v3, v2, v1

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_0
    move v3, v4

    .line 206
    .local v3, "p":I
    :goto_1
    array-length v5, v0

    if-ge v1, v5, :cond_1

    aget-object v5, v0, v1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1

    aget-object v4, v0, v1

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 207
    .local v4, "q":I
    :cond_1
    if-eq v3, v4, :cond_3

    if-le v3, v4, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v5, -0x1

    :goto_2
    return v5

    .line 204
    .end local v3    # "p":I
    .end local v4    # "q":I
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 209
    .end local v1    # "i":I
    :cond_4
    return v4
.end method

.method private static dialog(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "sp"    # Landroid/content/SharedPreferences;
    .param p2, "tag"    # Ljava/lang/String;
    .param p3, "notes"    # Ljava/lang/String;
    .param p4, "apk"    # Ljava/lang/String;

    .line 93
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 94
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update tersedia: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 95
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 96
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x258

    if-le v1, v2, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p3, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "Versi baru Desktop Launcher siap dipasang."

    goto :goto_0

    :cond_2
    move-object v1, p3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lid/desk/launcher/Updater$3;

    invoke-direct {v1, p0, p2, p4}, Lid/desk/launcher/Updater$3;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v2, "Perbarui"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lid/desk/launcher/Updater$2;

    invoke-direct {v1, p1, p2}, Lid/desk/launcher/Updater$2;-><init>(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 100
    const-string v2, "Lewati versi ini"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 103
    const-string v1, "Nanti"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 104
    .local v0, "b":Landroid/app/AlertDialog$Builder;
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 105
    return-void
.end method

.method static download(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "apk"    # Ljava/lang/String;

    .line 108
    sget-boolean v0, Lid/desk/launcher/Updater;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 110
    :cond_0
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 114
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v0

    if-nez v0, :cond_2

    .line 115
    const-string v0, "Izinkan \"Pasang aplikasi tidak dikenal\" untuk Desktop Launcher, lalu ketuk Perbarui lagi"

    invoke-static {p0, v0}, Lid/desk/launcher/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 116
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 117
    return-void

    .line 119
    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lid/desk/launcher/Updater;->busy:Z

    .line 120
    new-instance v1, Landroid/app/ProgressDialog;

    invoke-direct {v1, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 121
    .local v1, "pd":Landroid/app/ProgressDialog;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Mengunduh "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 122
    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    .line 123
    const/16 v0, 0x64

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setMax(I)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 124
    invoke-virtual {v1}, Landroid/app/ProgressDialog;->show()V

    .line 125
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lid/desk/launcher/Updater$4;

    invoke-direct {v2, p0, p2, v1}, Lid/desk/launcher/Updater$4;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/app/ProgressDialog;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 153
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 154
    return-void

    .line 111
    .end local v1    # "pd":Landroid/app/ProgressDialog;
    :cond_3
    :goto_0
    const-string v0, "URL pembaruan tidak valid"

    invoke-static {p0, v0}, Lid/desk/launcher/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method private static install(Landroid/app/Activity;Ljava/io/File;)V
    .locals 3
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "f"    # Ljava/io/File;

    .line 157
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 158
    .local v0, "i":Landroid/content/Intent;
    invoke-static {p1}, Lid/desk/launcher/FileShare;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    const v1, 0x10000001

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 160
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 161
    return-void
.end method

.method static listAll(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 19
    .param p0, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 166
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://api.github.com/repos/leonardonewbie/Desktop/releases?per_page=40"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 167
    .local v0, "c":Ljava/net/HttpURLConnection;
    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 168
    const-string v1, "Accept"

    const-string v2, "application/vnd.github+json"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    const-string v1, "User-Agent"

    const-string v2, "DesktopLauncher"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 171
    .local v1, "code":I
    const/16 v2, 0x194

    if-eq v1, v2, :cond_7

    .line 172
    const/16 v2, 0xc8

    if-ne v1, v2, :cond_6

    .line 173
    new-instance v2, Lorg/json/JSONArray;

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lid/desk/launcher/Updater;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 174
    .local v2, "rs":Lorg/json/JSONArray;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 175
    .local v3, "cur":Ljava/lang/String;
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 176
    .local v4, "out":Lorg/json/JSONArray;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_5

    .line 177
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 178
    .local v7, "r":Lorg/json/JSONObject;
    const-string v8, "draft"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    move-object/from16 v16, v0

    move-object/from16 v18, v2

    move v11, v5

    goto/16 :goto_4

    .line 179
    :cond_0
    const-string v8, ""

    .line 180
    .local v8, "apk":Ljava/lang/String;
    const-wide/16 v9, 0x0

    .line 181
    .local v9, "size":J
    const-string v11, "assets"

    invoke-virtual {v7, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 182
    .local v11, "as":Lorg/json/JSONArray;
    const/4 v12, 0x0

    .local v12, "k":I
    :goto_1
    const-string v13, "size"

    if-eqz v11, :cond_2

    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v12, v14, :cond_2

    .line 183
    invoke-virtual {v11, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 184
    .local v14, "o":Lorg/json/JSONObject;
    const-string v15, "name"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v15

    const-string v5, ".apk"

    invoke-virtual {v15, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "browser_download_url"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9

    goto :goto_2

    .line 182
    .end local v14    # "o":Lorg/json/JSONObject;
    :cond_1
    add-int/lit8 v12, v12, 0x1

    const/4 v5, 0x0

    goto :goto_1

    .line 186
    .end local v12    # "k":I
    :cond_2
    :goto_2
    const-string v5, "tag_name"

    const-string v12, ""

    invoke-virtual {v7, v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 187
    .local v5, "tag":Ljava/lang/String;
    const-string v14, "body"

    invoke-virtual {v7, v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 188
    .local v14, "notes":Ljava/lang/String;
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 189
    .local v15, "o":Lorg/json/JSONObject;
    move-object/from16 v16, v0

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .local v16, "c":Ljava/net/HttpURLConnection;
    const-string v0, "tag"

    invoke-virtual {v15, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 190
    const-string v0, "published_at"

    invoke-virtual {v7, v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v18, v2

    .end local v2    # "rs":Lorg/json/JSONArray;
    .local v18, "rs":Lorg/json/JSONArray;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v2

    move-object/from16 v17, v11

    .end local v11    # "as":Lorg/json/JSONArray;
    .local v17, "as":Lorg/json/JSONArray;
    const/16 v11, 0xa

    if-lt v2, v11, :cond_3

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    :cond_3
    const-string v0, "date"

    invoke-virtual {v15, v0, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 191
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x12c

    if-le v0, v2, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v11, 0x0

    invoke-virtual {v14, v11, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u2026"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    const/4 v11, 0x0

    move-object v0, v14

    :goto_3
    const-string v2, "notes"

    invoke-virtual {v15, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 192
    const-string v0, "prerelease"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "pre"

    invoke-virtual {v15, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 193
    const-string v0, "apk"

    invoke-virtual {v15, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 194
    invoke-virtual {v15, v13, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 195
    const-string v0, "rel"

    invoke-static {v5, v3}, Lid/desk/launcher/Updater;->cmp(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v15, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 196
    invoke-virtual {v4, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 176
    .end local v5    # "tag":Ljava/lang/String;
    .end local v7    # "r":Lorg/json/JSONObject;
    .end local v8    # "apk":Ljava/lang/String;
    .end local v9    # "size":J
    .end local v14    # "notes":Ljava/lang/String;
    .end local v15    # "o":Lorg/json/JSONObject;
    .end local v17    # "as":Lorg/json/JSONArray;
    :goto_4
    add-int/lit8 v6, v6, 0x1

    move v5, v11

    move-object/from16 v0, v16

    move-object/from16 v2, v18

    goto/16 :goto_0

    .end local v16    # "c":Ljava/net/HttpURLConnection;
    .end local v18    # "rs":Lorg/json/JSONArray;
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local v2    # "rs":Lorg/json/JSONArray;
    :cond_5
    move-object/from16 v16, v0

    move-object/from16 v18, v2

    .line 198
    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local v2    # "rs":Lorg/json/JSONArray;
    .end local v6    # "i":I
    .restart local v16    # "c":Ljava/net/HttpURLConnection;
    .restart local v18    # "rs":Lorg/json/JSONArray;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "cur"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "list"

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 172
    .end local v3    # "cur":Ljava/lang/String;
    .end local v4    # "out":Lorg/json/JSONArray;
    .end local v16    # "c":Ljava/net/HttpURLConnection;
    .end local v18    # "rs":Lorg/json/JSONArray;
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    :cond_6
    move-object/from16 v16, v0

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local v16    # "c":Ljava/net/HttpURLConnection;
    new-instance v0, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GitHub membalas HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    .end local v16    # "c":Ljava/net/HttpURLConnection;
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    :cond_7
    move-object/from16 v16, v0

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local v16    # "c":Ljava/net/HttpURLConnection;
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "Repo atau Release tidak ditemukan di GitHub (repo harus publik dan punya Release)"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static read(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .param p0, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 214
    .local v0, "o":Ljava/io/ByteArrayOutputStream;
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 215
    .local v1, "b":[B
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    move v3, v2

    .local v3, "n":I
    if-lez v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 216
    :cond_0
    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "s"    # Ljava/lang/String;

    .line 219
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
