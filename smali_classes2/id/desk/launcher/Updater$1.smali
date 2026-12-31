.class Lid/desk/launcher/Updater$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Updater;->check(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$auto:Z

.field final synthetic val$sp:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Landroid/app/Activity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lid/desk/launcher/Updater$1;->val$sp:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    iput-boolean p3, p0, Lid/desk/launcher/Updater$1;->val$auto:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 22

    .line 42
    move-object/from16 v8, p0

    const-string v0, ""

    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://api.github.com/repos/leonardonewbie/Desktop/releases?per_page=20"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    move-object v9, v1

    .line 43
    .local v9, "c":Ljava/net/HttpURLConnection;
    const/16 v1, 0x2710

    invoke-virtual {v9, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v9, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 44
    const-string v1, "Accept"

    const-string v2, "application/vnd.github+json"

    invoke-virtual {v9, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    const-string v1, "User-Agent"

    const-string v2, "DesktopLauncher"

    invoke-virtual {v9, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    move v10, v1

    .line 47
    .local v10, "code":I
    const/16 v1, 0x194

    if-eq v10, v1, :cond_b

    .line 48
    const/16 v1, 0xc8

    if-ne v10, v1, :cond_a

    .line 49
    new-instance v1, Lorg/json/JSONArray;

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lid/desk/launcher/Updater;->access$000(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move-object v11, v1

    .line 50
    .local v11, "rs":Lorg/json/JSONArray;
    iget-object v1, v8, Lid/desk/launcher/Updater$1;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 53
    move-object v1, v0

    .local v1, "bestTag":Ljava/lang/String;
    move-object v2, v0

    .local v2, "bestNotes":Ljava/lang/String;
    const/4 v3, 0x0

    .line 54
    .local v3, "bestApk":Ljava/lang/String;
    const/4 v4, 0x0

    move-object v12, v1

    move-object v13, v2

    move-object v14, v3

    .end local v1    # "bestTag":Ljava/lang/String;
    .end local v2    # "bestNotes":Ljava/lang/String;
    .end local v3    # "bestApk":Ljava/lang/String;
    .local v4, "j":I
    .local v12, "bestTag":Ljava/lang/String;
    .local v13, "bestNotes":Ljava/lang/String;
    .local v14, "bestApk":Ljava/lang/String;
    :goto_0
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v4, v1, :cond_6

    .line 55
    invoke-virtual {v11, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 56
    .local v1, "r":Lorg/json/JSONObject;
    const-string v2, "draft"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_3

    .line 57
    :cond_0
    const/4 v2, 0x0

    .line 58
    .local v2, "u":Ljava/lang/String;
    const-string v3, "assets"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 59
    .local v3, "as":Lorg/json/JSONArray;
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_2

    .line 60
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 61
    .local v6, "o":Lorg/json/JSONObject;
    const-string v7, "name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v15, ".apk"

    invoke-virtual {v7, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v7, "browser_download_url"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v2, v7

    goto :goto_2

    .line 59
    .end local v6    # "o":Lorg/json/JSONObject;
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 63
    .end local v5    # "i":I
    :cond_2
    :goto_2
    if-nez v2, :cond_3

    goto :goto_3

    .line 64
    :cond_3
    const-string v5, "tag_name"

    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 65
    .local v5, "tg":Ljava/lang/String;
    if-eqz v14, :cond_4

    invoke-static {v5, v12}, Lid/desk/launcher/Updater;->cmp(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_5

    :cond_4
    move-object v6, v5

    .end local v12    # "bestTag":Ljava/lang/String;
    .local v6, "bestTag":Ljava/lang/String;
    const-string v7, "body"

    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .end local v13    # "bestNotes":Ljava/lang/String;
    .local v7, "bestNotes":Ljava/lang/String;
    move-object v12, v2

    move-object v13, v7

    move-object v14, v12

    move-object v12, v6

    .line 54
    .end local v1    # "r":Lorg/json/JSONObject;
    .end local v2    # "u":Ljava/lang/String;
    .end local v3    # "as":Lorg/json/JSONArray;
    .end local v5    # "tg":Ljava/lang/String;
    .end local v6    # "bestTag":Ljava/lang/String;
    .end local v7    # "bestNotes":Ljava/lang/String;
    .restart local v12    # "bestTag":Ljava/lang/String;
    .restart local v13    # "bestNotes":Ljava/lang/String;
    :cond_5
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 67
    .end local v4    # "j":I
    :cond_6
    move-object v15, v12

    .local v15, "tag":Ljava/lang/String;
    move-object/from16 v16, v13

    .local v16, "notes":Ljava/lang/String;
    move-object/from16 v17, v14

    .line 68
    .local v17, "apk":Ljava/lang/String;
    iget-object v1, v8, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, v8, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    move-object v7, v1

    .line 69
    .local v7, "cur":Ljava/lang/String;
    const/4 v1, 0x1

    if-eqz v17, :cond_7

    invoke-static {v15, v7}, Lid/desk/launcher/Updater;->cmp(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_7

    move v2, v1

    goto :goto_4

    :cond_7
    move v2, v3

    :goto_4
    move/from16 v18, v2

    .line 70
    .local v18, "higher":Z
    if-eqz v18, :cond_8

    if-eqz v17, :cond_8

    move v3, v1

    :cond_8
    move/from16 v19, v3

    .line 71
    .local v19, "newer":Z
    if-eqz v19, :cond_9

    sput-object v15, Lid/desk/launcher/Updater;->foundTag:Ljava/lang/String;

    sput-object v16, Lid/desk/launcher/Updater;->foundNotes:Ljava/lang/String;

    sput-object v17, Lid/desk/launcher/Updater;->foundApk:Ljava/lang/String;

    goto :goto_5

    .line 72
    :cond_9
    sput-object v0, Lid/desk/launcher/Updater;->foundTag:Ljava/lang/String;

    sput-object v0, Lid/desk/launcher/Updater;->foundNotes:Ljava/lang/String;

    sput-object v0, Lid/desk/launcher/Updater;->foundApk:Ljava/lang/String;

    .line 73
    :goto_5
    iget-object v0, v8, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    new-instance v6, Lid/desk/launcher/Updater$1$1;

    move-object v1, v6

    move-object/from16 v2, p0

    move/from16 v3, v19

    move-object v4, v15

    move-object/from16 v5, v16

    move-object/from16 v20, v9

    move-object v9, v6

    .end local v9    # "c":Ljava/net/HttpURLConnection;
    .local v20, "c":Ljava/net/HttpURLConnection;
    move-object/from16 v6, v17

    move-object/from16 v21, v7

    .end local v7    # "cur":Ljava/lang/String;
    .local v21, "cur":Ljava/lang/String;
    move/from16 v7, v18

    invoke-direct/range {v1 .. v7}, Lid/desk/launcher/Updater$1$1;-><init>(Lid/desk/launcher/Updater$1;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v0, v9}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 87
    .end local v10    # "code":I
    .end local v11    # "rs":Lorg/json/JSONArray;
    .end local v12    # "bestTag":Ljava/lang/String;
    .end local v13    # "bestNotes":Ljava/lang/String;
    .end local v14    # "bestApk":Ljava/lang/String;
    .end local v15    # "tag":Ljava/lang/String;
    .end local v16    # "notes":Ljava/lang/String;
    .end local v17    # "apk":Ljava/lang/String;
    .end local v18    # "higher":Z
    .end local v19    # "newer":Z
    .end local v20    # "c":Ljava/net/HttpURLConnection;
    .end local v21    # "cur":Ljava/lang/String;
    goto :goto_6

    .line 48
    .restart local v9    # "c":Ljava/net/HttpURLConnection;
    .restart local v10    # "code":I
    :cond_a
    move-object/from16 v20, v9

    .end local v9    # "c":Ljava/net/HttpURLConnection;
    .restart local v20    # "c":Ljava/net/HttpURLConnection;
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 47
    .end local v20    # "c":Ljava/net/HttpURLConnection;
    .restart local v9    # "c":Ljava/net/HttpURLConnection;
    :cond_b
    move-object/from16 v20, v9

    .end local v9    # "c":Ljava/net/HttpURLConnection;
    .restart local v20    # "c":Ljava/net/HttpURLConnection;
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "belum ada Release di GitHub (buat Release + lampirkan file .apk)"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    .end local v10    # "code":I
    .end local v20    # "c":Ljava/net/HttpURLConnection;
    :catch_0
    move-exception v0

    .line 83
    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, v8, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    new-instance v2, Lid/desk/launcher/Updater$1$2;

    invoke-direct {v2, v8, v0}, Lid/desk/launcher/Updater$1$2;-><init>(Lid/desk/launcher/Updater$1;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 88
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_6
    return-void
.end method
