.class final Lid/desk/launcher/SecurityScan;
.super Ljava/lang/Object;
.source "SecurityScan.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static protect(Landroid/content/Context;)Ljava/util/Set;
    .locals 8
    .param p0, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 27
    .local v0, "out":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 28
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled_accessibility_services"

    invoke-static {p0, v2}, Lid/desk/launcher/SecurityScan;->secure(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "default_input_method"

    invoke-static {p0, v3}, Lid/desk/launcher/SecurityScan;->secure(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "enabled_notification_listeners"

    invoke-static {p0, v3}, Lid/desk/launcher/SecurityScan;->secure(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 29
    .local v1, "all":Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .local v5, "x":Ljava/lang/String;
    invoke-static {v5}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v6

    .local v6, "n":Landroid/content/ComponentName;
    if-eqz v6, :cond_0

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .end local v5    # "x":Ljava/lang/String;
    .end local v6    # "n":Landroid/content/ComponentName;
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 30
    :cond_1
    const-string v2, "device_policy"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {v2}, Landroid/app/admin/DevicePolicyManager;->getActiveAdmins()Ljava/util/List;

    move-result-object v2

    .line 31
    .local v2, "admins":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    .local v4, "n":Landroid/content/ComponentName;
    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 32
    .end local v4    # "n":Landroid/content/ComponentName;
    :cond_2
    return-object v0
.end method

.method static scan(Landroid/content/Context;)Lorg/json/JSONObject;
    .locals 36
    .param p0, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 37
    .local v1, "pm":Landroid/content/pm/PackageManager;
    const-string v2, "appops"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AppOpsManager;

    .line 38
    .local v2, "ops":Landroid/app/AppOpsManager;
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "android:get_usage_stats"

    invoke-virtual {v2, v5, v3, v4}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 39
    .local v3, "usage":Z
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    .local v11, "now":J
    const-wide/32 v13, 0x5265c00

    .line 40
    .local v13, "day":J
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    move-object v15, v5

    .line 41
    .local v15, "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    if-eqz v3, :cond_3

    const-string v5, "usagestats"

    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/usage/UsageStatsManager;

    const-wide/16 v6, 0x2da

    mul-long/2addr v6, v13

    sub-long v7, v11, v6

    .line 42
    const/4 v6, 0x4

    move-wide v9, v11

    invoke-virtual/range {v5 .. v10}, Landroid/app/usage/UsageStatsManager;->queryUsageStats(IJJ)Ljava/util/List;

    move-result-object v5

    .line 41
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/usage/UsageStats;

    .line 43
    .local v6, "u":Landroid/app/usage/UsageStats;
    invoke-virtual {v6}, Landroid/app/usage/UsageStats;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v15, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    .line 44
    .local v7, "old":Ljava/lang/Long;
    if-eqz v7, :cond_1

    invoke-virtual {v6}, Landroid/app/usage/UsageStats;->getLastTimeUsed()J

    move-result-wide v8

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v8, v8, v16

    if-lez v8, :cond_2

    :cond_1
    invoke-virtual {v6}, Landroid/app/usage/UsageStats;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Landroid/app/usage/UsageStats;->getLastTimeUsed()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v15, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .end local v6    # "u":Landroid/app/usage/UsageStats;
    .end local v7    # "old":Ljava/lang/Long;
    :cond_2
    goto :goto_1

    .line 46
    :cond_3
    invoke-static/range {p0 .. p0}, Lid/desk/launcher/SecurityScan;->protect(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v5

    .line 47
    .local v5, "keep":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const-string v6, "enabled_accessibility_services"

    invoke-static {v0, v6}, Lid/desk/launcher/SecurityScan;->secure(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .local v6, "a11y":Ljava/lang/String;
    const-string v7, "enabled_notification_listeners"

    invoke-static {v0, v7}, Lid/desk/launcher/SecurityScan;->secure(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 48
    .local v7, "notif":Ljava/lang/String;
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .local v8, "risk":Lorg/json/JSONArray;
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    .line 49
    .local v9, "idle":Lorg/json/JSONArray;
    const/16 v10, 0x1000

    invoke-virtual {v1, v10}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_15

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v4, v16

    check-cast v4, Landroid/content/pm/PackageInfo;

    .line 50
    .local v4, "p":Landroid/content/pm/PackageInfo;
    iget-object v0, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 51
    .local v0, "a":Landroid/content/pm/ApplicationInfo;
    if-eqz v0, :cond_14

    move-object/from16 v16, v2

    .end local v2    # "ops":Landroid/app/AppOpsManager;
    .local v16, "ops":Landroid/app/AppOpsManager;
    iget v2, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/16 v17, 0x1

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_13

    iget-object v2, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    move-object/from16 v18, v10

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move-object/from16 v0, p0

    move-object/from16 v2, v16

    move-object/from16 v10, v18

    goto :goto_2

    .line 52
    :cond_4
    invoke-virtual {v0, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .local v2, "name":Ljava/lang/String;
    iget-object v10, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 53
    .local v10, "pkg":Ljava/lang/String;
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v20, v19

    .line 54
    .local v20, "why":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/16 v19, 0x0

    .line 55
    .local v19, "score":I
    invoke-virtual {v1, v10}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v21

    if-nez v21, :cond_5

    move-object/from16 v21, v0

    .end local v0    # "a":Landroid/content/pm/ApplicationInfo;
    .local v21, "a":Landroid/content/pm/ApplicationInfo;
    const-string v0, "tanpa ikon (tersembunyi)"

    move-object/from16 v22, v9

    move-object/from16 v9, v20

    .end local v20    # "why":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v9, "why":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v22, "idle":Lorg/json/JSONArray;
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v19, v19, 0x3

    goto :goto_3

    .end local v21    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v22    # "idle":Lorg/json/JSONArray;
    .restart local v0    # "a":Landroid/content/pm/ApplicationInfo;
    .local v9, "idle":Lorg/json/JSONArray;
    .restart local v20    # "why":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5
    move-object/from16 v21, v0

    move-object/from16 v22, v9

    move-object/from16 v9, v20

    .line 56
    .end local v0    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v20    # "why":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v9, "why":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v21    # "a":Landroid/content/pm/ApplicationInfo;
    .restart local v22    # "idle":Lorg/json/JSONArray;
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v20, v15

    .end local v15    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .local v20, "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    const-string v15, "/"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "akses Aksesibilitas aktif"

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v19, v19, 0x3

    .line 57
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "membaca notifikasi"

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v19, v19, 0x2

    .line 58
    :cond_7
    iget-object v0, v4, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez v0, :cond_8

    const-string v0, ""

    goto :goto_4

    :cond_8
    iget-object v0, v4, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 59
    .local v0, "perms":Ljava/lang/String;
    :goto_4
    const-string v15, "_SMS"

    invoke-virtual {v0, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_9

    const-string v15, "minta akses SMS"

    invoke-interface {v9, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v19, v19, 0x2

    .line 60
    :cond_9
    const-string v15, "SYSTEM_ALERT_WINDOW"

    invoke-virtual {v0, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_a

    const-string v15, "bisa tampil di atas apl lain"

    invoke-interface {v9, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v19, v19, 0x1

    .line 61
    :cond_a
    invoke-virtual {v1, v10}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 62
    .local v15, "from":Ljava/lang/String;
    move-object/from16 v23, v0

    .end local v0    # "perms":Ljava/lang/String;
    .local v23, "perms":Ljava/lang/String;
    const-string v0, "com.android.vending"

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "com.xiaomi.mipicks"

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "bukan dari toko resmi"

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v19, v19, 0x1

    move/from16 v0, v19

    goto :goto_5

    .line 63
    :cond_b
    move/from16 v0, v19

    .end local v19    # "score":I
    .local v0, "score":I
    :goto_5
    move-object/from16 v19, v6

    .end local v6    # "a11y":Ljava/lang/String;
    .local v19, "a11y":Ljava/lang/String;
    const-string v6, "name"

    move-object/from16 v24, v7

    .end local v7    # "notif":Ljava/lang/String;
    .local v24, "notif":Ljava/lang/String;
    const-string v7, "pkg"

    move-object/from16 v25, v15

    .end local v15    # "from":Ljava/lang/String;
    .local v25, "from":Ljava/lang/String;
    const/4 v15, 0x3

    if-lt v0, v15, :cond_c

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v15, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v15

    invoke-virtual {v15, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v15

    move-object/from16 v26, v2

    .end local v2    # "name":Ljava/lang/String;
    .local v26, "name":Ljava/lang/String;
    const-string v2, "score"

    invoke-virtual {v15, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v15, ", "

    invoke-static {v15, v9}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v15

    move/from16 v27, v0

    .end local v0    # "score":I
    .local v27, "score":I
    const-string v0, "why"

    invoke-virtual {v2, v0, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6

    .end local v26    # "name":Ljava/lang/String;
    .end local v27    # "score":I
    .restart local v0    # "score":I
    .restart local v2    # "name":Ljava/lang/String;
    :cond_c
    move/from16 v27, v0

    move-object/from16 v26, v2

    .line 64
    .end local v0    # "score":I
    .end local v2    # "name":Ljava/lang/String;
    .restart local v26    # "name":Ljava/lang/String;
    .restart local v27    # "score":I
    :goto_6
    if-eqz v3, :cond_12

    invoke-interface {v5, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {v1, v10}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_12

    move-object v2, v1

    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .local v2, "pm":Landroid/content/pm/PackageManager;
    iget-wide v0, v4, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    sub-long v0, v11, v0

    const-wide/16 v28, 0x1e

    mul-long v30, v13, v28

    cmp-long v0, v0, v30

    if-lez v0, :cond_11

    .line 65
    move-object/from16 v0, v20

    .end local v20    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .local v0, "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 66
    .local v1, "t":Ljava/lang/Long;
    const-wide/16 v30, 0x0

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v32

    cmp-long v15, v32, v30

    if-gtz v15, :cond_d

    goto :goto_7

    :cond_d
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v32

    sub-long v32, v11, v32

    div-long v32, v32, v13

    goto :goto_8

    :cond_e
    :goto_7
    const-wide/16 v32, -0x1

    :goto_8
    move-wide/from16 v34, v32

    .line 67
    .local v34, "days":J
    move-object/from16 v20, v0

    move-object v15, v1

    move-wide/from16 v0, v34

    .end local v1    # "t":Ljava/lang/Long;
    .end local v34    # "days":J
    .local v0, "days":J
    .local v15, "t":Ljava/lang/Long;
    .restart local v20    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    cmp-long v30, v0, v30

    if-ltz v30, :cond_10

    cmp-long v28, v0, v28

    if-ltz v28, :cond_f

    goto :goto_9

    :cond_f
    move-object/from16 v28, v2

    move-object/from16 v6, v22

    goto :goto_a

    :cond_10
    :goto_9
    move-object/from16 v28, v2

    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    .local v28, "pm":Landroid/content/pm/PackageManager;
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    move-object/from16 v7, v26

    .end local v26    # "name":Ljava/lang/String;
    .local v7, "name":Ljava/lang/String;
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v6, "days"

    invoke-virtual {v2, v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    move-object/from16 v6, v22

    .end local v22    # "idle":Lorg/json/JSONArray;
    .local v6, "idle":Lorg/json/JSONArray;
    invoke-virtual {v6, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_a

    .line 64
    .end local v0    # "days":J
    .end local v6    # "idle":Lorg/json/JSONArray;
    .end local v7    # "name":Ljava/lang/String;
    .end local v15    # "t":Ljava/lang/Long;
    .end local v28    # "pm":Landroid/content/pm/PackageManager;
    .restart local v2    # "pm":Landroid/content/pm/PackageManager;
    .restart local v22    # "idle":Lorg/json/JSONArray;
    .restart local v26    # "name":Ljava/lang/String;
    :cond_11
    move-object/from16 v28, v2

    move-object/from16 v6, v22

    move-object/from16 v7, v26

    .end local v2    # "pm":Landroid/content/pm/PackageManager;
    .end local v22    # "idle":Lorg/json/JSONArray;
    .end local v26    # "name":Ljava/lang/String;
    .restart local v6    # "idle":Lorg/json/JSONArray;
    .restart local v7    # "name":Ljava/lang/String;
    .restart local v28    # "pm":Landroid/content/pm/PackageManager;
    goto :goto_a

    .end local v6    # "idle":Lorg/json/JSONArray;
    .end local v7    # "name":Ljava/lang/String;
    .end local v28    # "pm":Landroid/content/pm/PackageManager;
    .local v1, "pm":Landroid/content/pm/PackageManager;
    .restart local v22    # "idle":Lorg/json/JSONArray;
    .restart local v26    # "name":Ljava/lang/String;
    :cond_12
    move-object/from16 v28, v1

    move-object/from16 v6, v22

    move-object/from16 v7, v26

    .line 69
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .end local v4    # "p":Landroid/content/pm/PackageInfo;
    .end local v9    # "why":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "pkg":Ljava/lang/String;
    .end local v21    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v22    # "idle":Lorg/json/JSONArray;
    .end local v23    # "perms":Ljava/lang/String;
    .end local v25    # "from":Ljava/lang/String;
    .end local v26    # "name":Ljava/lang/String;
    .end local v27    # "score":I
    .restart local v6    # "idle":Lorg/json/JSONArray;
    .restart local v28    # "pm":Landroid/content/pm/PackageManager;
    :goto_a
    move-object/from16 v0, p0

    move-object v9, v6

    move-object/from16 v2, v16

    move-object/from16 v10, v18

    move-object/from16 v6, v19

    move-object/from16 v15, v20

    move-object/from16 v7, v24

    move-object/from16 v1, v28

    goto/16 :goto_2

    .line 51
    .end local v19    # "a11y":Ljava/lang/String;
    .end local v20    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .end local v24    # "notif":Ljava/lang/String;
    .end local v28    # "pm":Landroid/content/pm/PackageManager;
    .local v0, "a":Landroid/content/pm/ApplicationInfo;
    .restart local v1    # "pm":Landroid/content/pm/PackageManager;
    .restart local v4    # "p":Landroid/content/pm/PackageInfo;
    .local v6, "a11y":Ljava/lang/String;
    .local v7, "notif":Ljava/lang/String;
    .local v9, "idle":Lorg/json/JSONArray;
    .local v15, "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    :cond_13
    move-object/from16 v21, v0

    move-object/from16 v28, v1

    move-object/from16 v19, v6

    move-object/from16 v24, v7

    move-object v6, v9

    move-object/from16 v18, v10

    move-object/from16 v20, v15

    .end local v0    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .end local v7    # "notif":Ljava/lang/String;
    .end local v9    # "idle":Lorg/json/JSONArray;
    .end local v15    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .local v6, "idle":Lorg/json/JSONArray;
    .restart local v19    # "a11y":Ljava/lang/String;
    .restart local v20    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .restart local v21    # "a":Landroid/content/pm/ApplicationInfo;
    .restart local v24    # "notif":Ljava/lang/String;
    .restart local v28    # "pm":Landroid/content/pm/PackageManager;
    move-object/from16 v0, p0

    move-object/from16 v2, v16

    goto :goto_b

    .end local v16    # "ops":Landroid/app/AppOpsManager;
    .end local v19    # "a11y":Ljava/lang/String;
    .end local v20    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .end local v21    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v24    # "notif":Ljava/lang/String;
    .end local v28    # "pm":Landroid/content/pm/PackageManager;
    .restart local v0    # "a":Landroid/content/pm/ApplicationInfo;
    .restart local v1    # "pm":Landroid/content/pm/PackageManager;
    .local v2, "ops":Landroid/app/AppOpsManager;
    .local v6, "a11y":Ljava/lang/String;
    .restart local v7    # "notif":Ljava/lang/String;
    .restart local v9    # "idle":Lorg/json/JSONArray;
    .restart local v15    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    :cond_14
    move-object/from16 v21, v0

    move-object/from16 v28, v1

    move-object/from16 v16, v2

    move-object/from16 v19, v6

    move-object/from16 v24, v7

    move-object v6, v9

    move-object/from16 v18, v10

    move-object/from16 v20, v15

    const/16 v17, 0x1

    .end local v0    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .end local v2    # "ops":Landroid/app/AppOpsManager;
    .end local v7    # "notif":Ljava/lang/String;
    .end local v9    # "idle":Lorg/json/JSONArray;
    .end local v15    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .local v6, "idle":Lorg/json/JSONArray;
    .restart local v16    # "ops":Landroid/app/AppOpsManager;
    .restart local v19    # "a11y":Ljava/lang/String;
    .restart local v20    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .restart local v21    # "a":Landroid/content/pm/ApplicationInfo;
    .restart local v24    # "notif":Ljava/lang/String;
    .restart local v28    # "pm":Landroid/content/pm/PackageManager;
    move-object/from16 v0, p0

    :goto_b
    move-object/from16 v6, v19

    goto/16 :goto_2

    .line 70
    .end local v4    # "p":Landroid/content/pm/PackageInfo;
    .end local v16    # "ops":Landroid/app/AppOpsManager;
    .end local v19    # "a11y":Ljava/lang/String;
    .end local v20    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .end local v21    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v24    # "notif":Ljava/lang/String;
    .end local v28    # "pm":Landroid/content/pm/PackageManager;
    .restart local v1    # "pm":Landroid/content/pm/PackageManager;
    .restart local v2    # "ops":Landroid/app/AppOpsManager;
    .local v6, "a11y":Ljava/lang/String;
    .restart local v7    # "notif":Ljava/lang/String;
    .restart local v9    # "idle":Lorg/json/JSONArray;
    .restart local v15    # "last":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    :cond_15
    move-object/from16 v28, v1

    move-object/from16 v19, v6

    move-object v6, v9

    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .end local v9    # "idle":Lorg/json/JSONArray;
    .local v6, "idle":Lorg/json/JSONArray;
    .restart local v19    # "a11y":Ljava/lang/String;
    .restart local v28    # "pm":Landroid/content/pm/PackageManager;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "usage"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "risk"

    invoke-virtual {v0, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "idle"

    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private static secure(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "key"    # Ljava/lang/String;

    .line 20
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 21
    .local v0, "v":Ljava/lang/String;
    if-nez v0, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    return-object v1
.end method
