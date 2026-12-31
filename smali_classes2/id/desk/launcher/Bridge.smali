.class public Lid/desk/launcher/Bridge;
.super Ljava/lang/Object;
.source "Bridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/desk/launcher/Bridge$Part;
    }
.end annotation


# static fields
.field private static final ENCRYPTED_CORE:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final OC_PORTS:[Ljava/lang/String;

.field private static final OC_USER:Ljava/lang/String; = "opencode"


# instance fields
.field private final act:Lid/desk/launcher/MainActivity;

.field private ctlSrv:Lid/desk/launcher/DeskCtl;

.field private dimmed:Z

.field private keepAwake:Z

.field private lastCpu:[J

.field private ocPassGood:Ljava/lang/String;

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private prevBright:F

.field private torchId:Ljava/lang/String;

.field private volatile torchOn:Z

.field private torchReady:Z

.field private viz:Lid/desk/launcher/AudioViz;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 2078
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "4096"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "45123"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "45124"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const-string v5, "45125"

    aput-object v5, v0, v1

    sput-object v0, Lid/desk/launcher/Bridge;->OC_PORTS:[Ljava/lang/String;

    .line 2483
    new-instance v0, Ljava/util/HashSet;

    const/4 v4, 0x2

    new-array v1, v4, [Ljava/lang/String;

    const-string v4, "index.html"

    aput-object v4, v1, v2

    const-string v4, "app.js"

    aput-object v4, v1, v3

    .line 2484
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lid/desk/launcher/Bridge;->ENCRYPTED_CORE:Ljava/util/Set;

    .line 2483
    return-void
.end method

.method constructor <init>(Lid/desk/launcher/MainActivity;Landroid/webkit/WebView;)V
    .locals 3
    .param p1, "a"    # Lid/desk/launcher/MainActivity;
    .param p2, "w"    # Landroid/webkit/WebView;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lid/desk/launcher/Bridge;->pool:Ljava/util/concurrent/ExecutorService;

    .line 53
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/Bridge;->dimmed:Z

    iput-boolean v0, p0, Lid/desk/launcher/Bridge;->keepAwake:Z

    .line 54
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lid/desk/launcher/Bridge;->prevBright:F

    .line 2079
    const/4 v1, 0x0

    iput-object v1, p0, Lid/desk/launcher/Bridge;->ocPassGood:Ljava/lang/String;

    .line 59
    iput-object p1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/Bridge;->web:Landroid/webkit/WebView;

    .line 60
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "desk"

    invoke-virtual {v1, v2, v0}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ctl_on"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lid/desk/launcher/Bridge;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lid/desk/launcher/Bridge$1;

    invoke-direct {v1, p0}, Lid/desk/launcher/Bridge$1;-><init>(Lid/desk/launcher/Bridge;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 63
    :cond_0
    return-void
.end method

.method private L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "en"    # Ljava/lang/String;

    .line 1167
    const-string v0, "lang"

    invoke-virtual {p0, v0}, Lid/desk/launcher/Bridge;->getPref(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\"en\""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p2

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    return-object v0
.end method

.method private a11yMiss()Ljava/lang/String;
    .locals 1

    .line 1542
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->a11yOn()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "macet"

    goto :goto_0

    :cond_0
    const-string v0, "izin"

    :goto_0
    return-object v0
.end method

.method private a11yOn()Z
    .locals 3

    .line 1545
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_accessibility_services"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1546
    .local v0, "v":Ljava/lang/String;
    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v2}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-class v2, Lid/desk/launcher/NotifAccess;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method static synthetic access$000(Lid/desk/launcher/Bridge;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lid/desk/launcher/Bridge;)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;

    .line 49
    iget-object v0, p0, Lid/desk/launcher/Bridge;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;

    .line 49
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    return-object v0
.end method

.method static synthetic access$300(Lid/desk/launcher/Bridge;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;

    .line 49
    iget-boolean v0, p0, Lid/desk/launcher/Bridge;->keepAwake:Z

    return v0
.end method

.method static synthetic access$400(Lid/desk/launcher/Bridge;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;

    .line 49
    iget-boolean v0, p0, Lid/desk/launcher/Bridge;->dimmed:Z

    return v0
.end method

.method static synthetic access$402(Lid/desk/launcher/Bridge;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Bridge;
    .param p1, "x1"    # Z

    .line 49
    iput-boolean p1, p0, Lid/desk/launcher/Bridge;->dimmed:Z

    return p1
.end method

.method static synthetic access$500(Lid/desk/launcher/Bridge;)F
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;

    .line 49
    iget v0, p0, Lid/desk/launcher/Bridge;->prevBright:F

    return v0
.end method

.method static synthetic access$502(Lid/desk/launcher/Bridge;F)F
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Bridge;
    .param p1, "x1"    # F

    .line 49
    iput p1, p0, Lid/desk/launcher/Bridge;->prevBright:F

    return p1
.end method

.method static synthetic access$600(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Landroid/graphics/Bitmap;

    .line 49
    invoke-static {p0}, Lid/desk/launcher/Bridge;->mediaArtUri(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$700(Lid/desk/launcher/Bridge;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/Bridge;->ctl(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$800(Lid/desk/launcher/Bridge;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/Bridge;

    .line 49
    iget-object v0, p0, Lid/desk/launcher/Bridge;->torchId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$902(Lid/desk/launcher/Bridge;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/Bridge;
    .param p1, "x1"    # Z

    .line 49
    iput-boolean p1, p0, Lid/desk/launcher/Bridge;->torchOn:Z

    return p1
.end method

.method private addCloneApps(Lorg/json/JSONArray;)V
    .locals 19
    .param p1, "out"    # Lorg/json/JSONArray;

    .line 1444
    move-object/from16 v1, p0

    :try_start_0
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "launcherapps"

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherApps;

    move-object v2, v0

    .line 1445
    .local v2, "la":Landroid/content/pm/LauncherApps;
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v3, "user"

    invoke-virtual {v0, v3}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    move-object v3, v0

    .line 1446
    .local v3, "um":Landroid/os/UserManager;
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    move-object v4, v0

    .line 1447
    .local v4, "me":Landroid/os/UserHandle;
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v5, v0

    .line 1448
    .local v5, "seen":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v6, v0

    .line 1449
    .local v6, "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/UserHandle;>;"
    invoke-virtual {v3}, Landroid/os/UserManager;->getUserProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/UserHandle;

    .local v7, "u":Landroid/os/UserHandle;
    invoke-virtual {v7, v4}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    goto :goto_0

    .line 1452
    .end local v7    # "u":Landroid/os/UserHandle;
    :cond_1
    const-wide/16 v7, 0x1

    .local v7, "ser":J
    :goto_1
    const-wide/16 v9, 0x18

    cmp-long v0, v7, v9

    if-gtz v0, :cond_3

    .line 1454
    :try_start_1
    invoke-virtual {v3, v7, v8}, Landroid/os/UserManager;->getUserForSerialNumber(J)Landroid/os/UserHandle;

    move-result-object v0

    .line 1455
    .local v0, "u":Landroid/os/UserHandle;
    if-eqz v0, :cond_2

    invoke-virtual {v0, v4}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 1456
    .end local v0    # "u":Landroid/os/UserHandle;
    :catchall_0
    move-exception v0

    :cond_2
    :goto_2
    nop

    .line 1452
    const-wide/16 v9, 0x1

    add-long/2addr v7, v9

    goto :goto_1

    .line 1458
    .end local v7    # "ser":J
    :cond_3
    :try_start_2
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    move-object v8, v0

    .line 1459
    .local v8, "u":Landroid/os/UserHandle;
    invoke-virtual {v3, v8}, Landroid/os/UserManager;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 1461
    .local v9, "ser":J
    const/4 v0, 0x0

    :try_start_3
    invoke-virtual {v2, v0, v8}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1462
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    if-nez v0, :cond_4

    goto :goto_3

    .line 1463
    :cond_4
    :try_start_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/LauncherActivityInfo;

    .line 1464
    .local v12, "li":Landroid/content/pm/LauncherActivityInfo;
    invoke-virtual {v12}, Landroid/content/pm/LauncherActivityInfo;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v13

    iget-object v13, v13, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 1465
    .local v13, "p":Ljava/lang/String;
    iget-object v14, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v14}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    goto :goto_4

    .line 1466
    :cond_5
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "@"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 1467
    .local v14, "id":Ljava/lang/String;
    invoke-virtual {v5, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_6

    goto :goto_4

    .line 1468
    :cond_6
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 1469
    .local v15, "o":Lorg/json/JSONObject;
    move-object/from16 v16, v0

    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    .local v16, "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    const-string v0, "pkg"

    invoke-virtual {v15, v0, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1470
    const-string v0, "name"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v17

    move-object/from16 v18, v2

    .end local v2    # "la":Landroid/content/pm/LauncherApps;
    .local v18, "la":Landroid/content/pm/LauncherApps;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (Clone)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1471
    const-string v0, "clone"

    const/4 v1, 0x1

    invoke-virtual {v15, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1472
    move-object/from16 v1, p1

    :try_start_5
    invoke-virtual {v1, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1473
    move-object/from16 v1, p0

    move-object/from16 v0, v16

    move-object/from16 v2, v18

    .end local v12    # "li":Landroid/content/pm/LauncherActivityInfo;
    .end local v13    # "p":Ljava/lang/String;
    .end local v14    # "id":Ljava/lang/String;
    .end local v15    # "o":Lorg/json/JSONObject;
    goto :goto_4

    .line 1475
    .end local v3    # "um":Landroid/os/UserManager;
    .end local v4    # "me":Landroid/os/UserHandle;
    .end local v5    # "seen":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v6    # "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/UserHandle;>;"
    .end local v8    # "u":Landroid/os/UserHandle;
    .end local v9    # "ser":J
    .end local v16    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    .end local v18    # "la":Landroid/content/pm/LauncherApps;
    :catchall_1
    move-exception v0

    goto :goto_5

    .line 1463
    .restart local v0    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    .restart local v2    # "la":Landroid/content/pm/LauncherApps;
    .restart local v3    # "um":Landroid/os/UserManager;
    .restart local v4    # "me":Landroid/os/UserHandle;
    .restart local v5    # "seen":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .restart local v6    # "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/UserHandle;>;"
    .restart local v8    # "u":Landroid/os/UserHandle;
    .restart local v9    # "ser":J
    :cond_7
    move-object/from16 v1, p1

    move-object/from16 v16, v0

    move-object/from16 v18, v2

    .line 1474
    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    .end local v2    # "la":Landroid/content/pm/LauncherApps;
    .end local v8    # "u":Landroid/os/UserHandle;
    .end local v9    # "ser":J
    .restart local v18    # "la":Landroid/content/pm/LauncherApps;
    move-object/from16 v1, p0

    goto/16 :goto_3

    .line 1461
    .end local v18    # "la":Landroid/content/pm/LauncherApps;
    .restart local v2    # "la":Landroid/content/pm/LauncherApps;
    .restart local v8    # "u":Landroid/os/UserHandle;
    .restart local v9    # "ser":J
    :catchall_2
    move-exception v0

    move-object/from16 v1, p1

    move-object/from16 v18, v2

    move-object v2, v0

    .end local v2    # "la":Landroid/content/pm/LauncherApps;
    .restart local v18    # "la":Landroid/content/pm/LauncherApps;
    move-object v0, v2

    move-object/from16 v1, p0

    move-object/from16 v2, v18

    .local v0, "e":Ljava/lang/Throwable;
    goto/16 :goto_3

    .line 1458
    .end local v0    # "e":Ljava/lang/Throwable;
    .end local v8    # "u":Landroid/os/UserHandle;
    .end local v9    # "ser":J
    .end local v18    # "la":Landroid/content/pm/LauncherApps;
    .restart local v2    # "la":Landroid/content/pm/LauncherApps;
    :cond_8
    move-object/from16 v1, p1

    move-object/from16 v18, v2

    .end local v2    # "la":Landroid/content/pm/LauncherApps;
    .end local v3    # "um":Landroid/os/UserManager;
    .end local v4    # "me":Landroid/os/UserHandle;
    .end local v5    # "seen":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    .end local v6    # "users":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/os/UserHandle;>;"
    goto :goto_5

    .line 1475
    :catchall_3
    move-exception v0

    move-object/from16 v1, p1

    :goto_5
    nop

    .line 1476
    return-void
.end method

.method private apps()Lorg/json/JSONArray;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1393
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1394
    .local v0, "pm":Landroid/content/pm/PackageManager;
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 1395
    .local v1, "i":Landroid/content/Intent;
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 1396
    .local v2, "out":Lorg/json/JSONArray;
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 1397
    .local v5, "r":Landroid/content/pm/ResolveInfo;
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v7, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v7}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    .line 1398
    :cond_0
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1399
    .local v6, "o":Lorg/json/JSONObject;
    iget-object v7, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v8, "pkg"

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1400
    invoke-virtual {v5, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "name"

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1401
    iget-object v7, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 1402
    .local v7, "ai":Landroid/content/pm/ApplicationInfo;
    iget v8, v7, Landroid/content/pm/ApplicationInfo;->category:I

    if-eqz v8, :cond_1

    iget v8, v7, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v9, 0x2000000

    and-int/2addr v8, v9

    if-eqz v8, :cond_2

    :cond_1
    goto :goto_1

    :cond_2
    move v8, v3

    goto :goto_2

    :goto_1
    const/4 v8, 0x1

    :goto_2
    const-string v9, "game"

    invoke-virtual {v6, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1404
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1405
    .end local v5    # "r":Landroid/content/pm/ResolveInfo;
    .end local v6    # "o":Lorg/json/JSONObject;
    .end local v7    # "ai":Landroid/content/pm/ApplicationInfo;
    goto :goto_0

    .line 1406
    :cond_3
    invoke-direct {p0, v2}, Lid/desk/launcher/Bridge;->addCloneApps(Lorg/json/JSONArray;)V

    .line 1407
    return-object v2
.end method

.method private static arg([Ljava/lang/String;I)Ljava/lang/String;
    .locals 1
    .param p0, "a"    # [Ljava/lang/String;
    .param p1, "i"    # I

    .line 1168
    array-length v0, p0

    if-ge p1, v0, :cond_0

    aget-object v0, p0, p1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method private asset(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "mime"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2487
    sget-object v0, Lid/desk/launcher/Bridge;->ENCRYPTED_CORE:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "utf-8"

    if-eqz v0, :cond_1

    .line 2488
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".enc"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lid/desk/launcher/AssetCrypto;->decryptAsset(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    .line 2489
    .local v0, "dec":[B
    if-eqz v0, :cond_0

    new-instance v2, Landroid/webkit/WebResourceResponse;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, p2, v1, v3}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v2

    .line 2491
    :cond_0
    :try_start_0
    new-instance v2, Landroid/webkit/WebResourceResponse;

    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, p2, v1, v3}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 2492
    :catch_0
    move-exception v1

    .line 2493
    .local v1, "e":Ljava/io/IOException;
    const/16 v2, 0x194

    invoke-static {v2}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v2

    return-object v2

    .line 2496
    .end local v0    # "dec":[B
    .end local v1    # "e":Ljava/io/IOException;
    :cond_1
    new-instance v0, Landroid/webkit/WebResourceResponse;

    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v2}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v0, p2, v1, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v0
.end method

.method private static child(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 2
    .param p0, "parent"    # Ljava/lang/String;
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1726
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1728
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 1727
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Nama tidak valid"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "x"    # Ljava/lang/String;

    .line 1206
    if-nez p0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const/16 v0, 0x9

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xa

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private clearFont()V
    .locals 4

    .line 1994
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->fontDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1995
    .local v0, "fs":[Ljava/io/File;
    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .local v3, "f":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .end local v3    # "f":Ljava/io/File;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1996
    :cond_0
    return-void
.end method

.method private clearWall(Ljava/lang/String;Ljava/io/File;)V
    .locals 5
    .param p1, "folder"    # Ljava/lang/String;
    .param p2, "keep"    # Ljava/io/File;

    .line 1899
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1900
    .local v0, "old":[Ljava/io/File;
    if-eqz v0, :cond_2

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .local v3, "f":Ljava/io/File;
    if-eqz p2, :cond_0

    invoke-virtual {v3, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .end local v3    # "f":Ljava/io/File;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1901
    :cond_2
    return-void
.end method

.method private cloneInfo(Ljava/lang/String;)Landroid/content/pm/LauncherActivityInfo;
    .locals 5
    .param p1, "id"    # Ljava/lang/String;

    .line 1431
    invoke-direct {p0, p1}, Lid/desk/launcher/Bridge;->userOf(Ljava/lang/String;)Landroid/os/UserHandle;

    move-result-object v0

    .line 1432
    .local v0, "u":Landroid/os/UserHandle;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1434
    :cond_0
    :try_start_0
    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v3, "launcherapps"

    invoke-virtual {v2, v3}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/LauncherApps;

    .line 1435
    .local v2, "la":Landroid/content/pm/LauncherApps;
    invoke-static {p1}, Lid/desk/launcher/Bridge;->realPkg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v3

    .line 1436
    .local v3, "l":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/LauncherActivityInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v4

    :cond_2
    :goto_0
    return-object v1

    .line 1437
    .end local v2    # "la":Landroid/content/pm/LauncherApps;
    .end local v3    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/LauncherActivityInfo;>;"
    :catchall_0
    move-exception v2

    .line 1438
    .local v2, "e":Ljava/lang/Throwable;
    return-object v1
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 7
    .param p0, "from"    # Ljava/io/File;
    .param p1, "to"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1747
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1748
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 1749
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gagal membuat "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1750
    :cond_2
    :goto_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1751
    .local v0, "kids":[Ljava/io/File;
    if-eqz v0, :cond_5

    .line 1752
    array-length v2, v0

    :goto_1
    if-ge v1, v2, :cond_4

    aget-object v3, v0, v1

    .line 1753
    .local v3, "k":Ljava/io/File;
    invoke-static {v3}, Lid/desk/launcher/Bridge;->linkTarget(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 1754
    .local v4, "link":Ljava/lang/String;
    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1755
    :try_start_0
    new-instance v5, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/system/Os;->symlink(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1756
    goto :goto_2

    :catch_0
    move-exception v5

    .line 1757
    goto :goto_2

    .line 1759
    :cond_3
    new-instance v5, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v5}, Lid/desk/launcher/Bridge;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 1752
    .end local v3    # "k":Ljava/io/File;
    .end local v4    # "link":Ljava/lang/String;
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1761
    :cond_4
    return-void

    .line 1751
    :cond_5
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Tidak bisa membaca "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1763
    .end local v0    # "kids":[Ljava/io/File;
    :cond_6
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .local v0, "in":Ljava/io/InputStream;
    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1764
    .local v2, "out":Ljava/io/OutputStream;
    const/high16 v3, 0x10000

    :try_start_2
    new-array v3, v3, [B

    .line 1765
    .local v3, "buf":[B
    :goto_3
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    move v5, v4

    .local v5, "n":I
    if-lez v4, :cond_7

    invoke-virtual {v2, v3, v1, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    .line 1766
    .end local v3    # "buf":[B
    .end local v5    # "n":I
    :cond_7
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v2    # "out":Ljava/io/OutputStream;
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1767
    .end local v0    # "in":Ljava/io/InputStream;
    return-void

    .line 1763
    .restart local v0    # "in":Ljava/io/InputStream;
    .restart local v2    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v3

    :try_start_5
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "in":Ljava/io/InputStream;
    .end local p0    # "from":Ljava/io/File;
    .end local p1    # "to":Ljava/io/File;
    :goto_4
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .end local v2    # "out":Ljava/io/OutputStream;
    .restart local v0    # "in":Ljava/io/InputStream;
    .restart local p0    # "from":Ljava/io/File;
    .restart local p1    # "to":Ljava/io/File;
    :catchall_2
    move-exception v1

    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v1
.end method

.method private static cpuTicks()[J
    .locals 11

    .line 1614
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/stat"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1615
    .local v1, "r":Ljava/io/BufferedReader;
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 1616
    .local v2, "l":Ljava/lang/String;
    if-eqz v2, :cond_3

    const-string v3, "cpu "

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    .line 1617
    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\s+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1618
    .local v3, "p":[Ljava/lang/String;
    const/4 v4, 0x4

    aget-object v4, v3, v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    array-length v6, v3

    const/4 v7, 0x5

    if-le v6, v7, :cond_1

    aget-object v6, v3, v7

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_0

    :cond_1
    const-wide/16 v6, 0x0

    :goto_0
    add-long/2addr v4, v6

    .local v4, "idle":J
    const-wide/16 v6, 0x0

    .line 1619
    .local v6, "total":J
    const/4 v8, 0x1

    .local v8, "i":I
    :goto_1
    array-length v9, v3

    if-ge v8, v9, :cond_2

    const/16 v9, 0x9

    if-ge v8, v9, :cond_2

    aget-object v9, v3, v8

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    add-long/2addr v6, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1620
    .end local v8    # "i":I
    :cond_2
    const/4 v8, 0x2

    new-array v8, v8, [J

    const/4 v9, 0x0

    aput-wide v4, v8, v9

    const/4 v9, 0x1

    aput-wide v6, v8, v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1621
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 1620
    return-object v8

    .line 1621
    .end local v3    # "p":[Ljava/lang/String;
    .end local v4    # "idle":J
    .end local v6    # "total":J
    :cond_3
    :goto_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1616
    return-object v0

    .line 1614
    .end local v2    # "l":Ljava/lang/String;
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1621
    .end local v1    # "r":Ljava/io/BufferedReader;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method private ctl(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 19
    .param p1, "cmd"    # Ljava/lang/String;
    .param p2, "a"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1248
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "help"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ctlHelp()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1249
    :cond_0
    const-string v0, "status"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "data"

    const-string v5, "?"

    const-string v6, "wifi"

    const-string v7, "torch: "

    const-string v8, "bt"

    const-string v9, "bluetooth: "

    const-string v10, "brightness: "

    const-string v11, "volume: "

    const-string v12, "volume"

    const/4 v13, -0x1

    const-string v14, "%"

    if-eqz v0, :cond_4

    .line 1250
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->status()Lorg/json/JSONObject;

    move-result-object v0

    .line 1251
    .local v0, "st":Lorg/json/JSONObject;
    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v16

    .line 1252
    .local v17, "sb":Ljava/lang/StringBuilder;
    const-string v15, "bright"

    invoke-virtual {v0, v15, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 1253
    .local v13, "bright":I
    const-string v15, "battery: "

    move-object/from16 v18, v5

    move-object/from16 v5, v17

    .end local v17    # "sb":Ljava/lang/StringBuilder;
    .local v5, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v3, "battery"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v15, 0x25

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, "charging"

    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1

    const-string v15, " (mengisi)"

    const-string v2, " (charging)"

    invoke-direct {v1, v15, v2}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, ""

    :goto_0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1254
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1255
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-gez v13, :cond_2

    move-object/from16 v3, v18

    goto :goto_1

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1256
    const-string v2, "wifi: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    invoke-static {v6}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1257
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    invoke-static {v6}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1258
    const-string v2, "data: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1259
    const-string v2, "airplane: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "plane"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-static {v4}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1260
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->torchInit()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3

    const-string v3, "n/a"

    goto :goto_2

    :cond_3
    iget-boolean v3, v1, Lid/desk/launcher/Bridge;->torchOn:Z

    invoke-static {v3}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1261
    const-string v2, "storage: "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "free"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/32 v6, 0x40000000

    div-long/2addr v3, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " GB free / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "total"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    div-long/2addr v3, v6

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " GB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1262
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1264
    .end local v0    # "st":Lorg/json/JSONObject;
    .end local v5    # "sb":Ljava/lang/StringBuilder;
    .end local v13    # "bright":I
    :cond_4
    move-object/from16 v18, v5

    const-string v0, "torch"

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    .line 1265
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->torchInit()Ljava/lang/String;

    move-result-object v0

    .line 1266
    .local v0, "id":Ljava/lang/String;
    if-eqz v0, :cond_5

    .line 1267
    move-object/from16 v5, p2

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, v1, Lid/desk/launcher/Bridge;->torchOn:Z

    invoke-static {v3, v4}, Lid/desk/launcher/Bridge;->onOff(Ljava/lang/String;Z)Z

    move-result v3

    .line 1268
    .local v3, "want":Z
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "camera"

    invoke-virtual {v4, v6}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v4, v0, v3}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    .line 1269
    iput-boolean v3, v1, Lid/desk/launcher/Bridge;->torchOn:Z

    .line 1270
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 1266
    .end local v3    # "want":Z
    :cond_5
    move-object/from16 v5, p2

    new-instance v3, Ljava/io/IOException;

    const-string v4, "HP ini tidak punya senter"

    const-string v6, "this phone has no flashlight"

    invoke-direct {v1, v4, v6}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1272
    .end local v0    # "id":Ljava/lang/String;
    :cond_6
    move-object/from16 v5, p2

    const-string v0, "brightness"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v15, "izin"

    const/4 v3, 0x1

    if-eqz v7, :cond_c

    .line 1273
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v6, "screen_brightness"

    invoke-static {v4, v6, v13}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    .line 1274
    .local v4, "raw":I
    if-gez v4, :cond_7

    goto :goto_3

    :cond_7
    invoke-static {v4}, Lid/desk/launcher/Brightness;->toPercent(I)I

    move-result v13

    :goto_3
    move v6, v13

    .line 1275
    .local v6, "cur":I
    const/4 v7, 0x0

    invoke-static {v5, v7}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 1276
    .local v7, "s":Ljava/lang/String;
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v6, :cond_8

    move-object/from16 v3, v18

    goto :goto_4

    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1277
    :cond_9
    if-gez v6, :cond_a

    const/16 v8, 0x32

    goto :goto_5

    :cond_a
    move v8, v6

    :goto_5
    invoke-direct {v1, v7, v8}, Lid/desk/launcher/Bridge;->pct(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1278
    .local v3, "v":I
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "v"

    invoke-virtual {v8, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-direct {v1, v0, v8}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 1280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1279
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v8, "izin \"Ubah setelan sistem\" belum diberikan (buka Pengaturan di launcher)"

    const-string v9, "the \"Modify system settings\" permission is not granted yet"

    invoke-direct {v1, v8, v9}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1282
    .end local v3    # "v":I
    .end local v4    # "raw":I
    .end local v6    # "cur":I
    .end local v7    # "s":Ljava/lang/String;
    :cond_c
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1283
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->status()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    .line 1284
    .local v0, "cur":I
    const/4 v3, 0x0

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 1285
    .local v3, "s":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 1286
    :cond_d
    invoke-direct {v1, v3, v0}, Lid/desk/launcher/Bridge;->pct(Ljava/lang/String;I)I

    move-result v4

    .line 1287
    .local v4, "v":I
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "v"

    invoke-virtual {v6, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-direct {v1, v12, v6}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    .line 1288
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 1290
    .end local v0    # "cur":I
    .end local v3    # "s":Ljava/lang/String;
    .end local v4    # "v":I
    :cond_e
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "pesawat"

    const-string v7, ": "

    const-string v10, "airplane"

    const-string v11, "ok"

    if-nez v0, :cond_30

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto/16 :goto_11

    .line 1300
    :cond_f
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    const-string v0, "bluetooth"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_10

    .line 1308
    :cond_10
    const-string v0, "notif"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "pkg"

    if-eqz v0, :cond_14

    .line 1309
    const/16 v6, 0xf

    .line 1310
    .local v6, "n":I
    const/4 v8, 0x0

    :try_start_0
    invoke-static {v5, v8}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v6, v0

    goto :goto_6

    :catch_0
    move-exception v0

    .line 1311
    :goto_6
    const-wide/16 v8, 0x0

    invoke-static {v8, v9}, Lid/desk/launcher/NotifAccess;->logSince(J)Ljava/util/List;

    move-result-object v0

    .line 1312
    .local v0, "all":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1313
    .local v3, "sb":Ljava/lang/StringBuilder;
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->a11yOn()Z

    move-result v8

    if-nez v8, :cond_11

    const-string v8, "(izin Aksesibilitas Desktop Launcher belum aktif: notifikasi tidak tercatat)\n"

    const-string v9, "(Desktop Launcher Accessibility permission is off: notifications are not recorded)\n"

    invoke-direct {v1, v8, v9}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1314
    :cond_11
    new-instance v8, Ljava/text/SimpleDateFormat;

    const-string v9, "HH:mm:ss"

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v8, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1315
    .local v8, "f":Ljava/text/SimpleDateFormat;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v6

    const/4 v10, 0x0

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .local v9, "i":I
    :goto_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_12

    .line 1316
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    .line 1317
    .local v10, "o":Lorg/json/JSONObject;
    new-instance v11, Ljava/util/Date;

    const-string v12, "t"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-direct {v11, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v8, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "  "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "  "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 1318
    const-string v12, "title"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lid/desk/launcher/Bridge;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "text"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lid/desk/launcher/Bridge;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const/16 v12, 0xa

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1315
    .end local v10    # "o":Lorg/json/JSONObject;
    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    .line 1320
    .end local v9    # "i":I
    :cond_12
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->a11yOn()Z

    move-result v4

    if-eqz v4, :cond_13

    const-string v4, "(belum ada notifikasi)\n"

    const-string v7, "(no notifications yet)\n"

    invoke-direct {v1, v4, v7}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1321
    :cond_13
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 1323
    .end local v0    # "all":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    .end local v3    # "sb":Ljava/lang/StringBuilder;
    .end local v6    # "n":I
    .end local v8    # "f":Ljava/text/SimpleDateFormat;
    :cond_14
    const-string v0, "notif-clear"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {}, Lid/desk/launcher/NotifAccess;->logClear()V

    return-object v11

    .line 1324
    :cond_15
    const-string v0, "notif-last"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {}, Lid/desk/launcher/NotifAccess;->logLast()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1325
    :cond_16
    const-string v0, "notif-new"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v6, 0x9

    if-eqz v0, :cond_19

    .line 1326
    const-wide/16 v7, 0x0

    .line 1327
    .local v7, "since":J
    const/4 v3, 0x0

    :try_start_1
    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move-wide v7, v9

    goto :goto_8

    :catch_1
    move-exception v0

    .line 1328
    :goto_8
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm:ss"

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v3, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1329
    .local v0, "f":Ljava/text/SimpleDateFormat;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1330
    .restart local v3    # "sb":Ljava/lang/StringBuilder;
    invoke-static {v7, v8}, Lid/desk/launcher/NotifAccess;->logSince(J)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_9
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_18

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    .line 1331
    .restart local v10    # "o":Lorg/json/JSONObject;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    if-lez v11, :cond_17

    const/16 v11, 0xa

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1332
    :cond_17
    const-string v11, "id"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v11

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    new-instance v12, Ljava/util/Date;

    const-string v13, "t"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    invoke-direct {v12, v13, v14}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lid/desk/launcher/Bridge;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 1333
    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "title"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lid/desk/launcher/Bridge;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "text"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lid/desk/launcher/Bridge;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1334
    .end local v10    # "o":Lorg/json/JSONObject;
    goto :goto_9

    .line 1335
    :cond_18
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 1337
    .end local v0    # "f":Ljava/text/SimpleDateFormat;
    .end local v3    # "sb":Ljava/lang/StringBuilder;
    .end local v7    # "since":J
    :cond_19
    const-string v0, "notify"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1338
    const/4 v4, 0x0

    invoke-static {v5, v4}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_a

    :cond_1a
    new-instance v0, Ljava/io/IOException;

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ctlHelp()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1339
    :cond_1b
    :goto_a
    const/4 v4, 0x0

    invoke-static {v5, v4}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const-string v6, "kali"

    invoke-static {v6, v0, v3, v4}, Lid/desk/launcher/NotifAccess;->deliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 1340
    return-object v11

    .line 1342
    :cond_1c
    const-string v0, "toast"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1343
    sget-object v0, Lid/desk/launcher/NotifAccess;->sink:Lid/desk/launcher/NotifAccess$Sink;

    .line 1344
    .local v0, "sk":Lid/desk/launcher/NotifAccess$Sink;
    if-eqz v0, :cond_1d

    .line 1345
    const/4 v3, 0x0

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lid/desk/launcher/NotifAccess$Sink;->onMsg(Ljava/lang/String;)V

    .line 1346
    return-object v11

    .line 1344
    :cond_1d
    new-instance v3, Ljava/io/IOException;

    const-string v4, "launcher sedang tidak tampil"

    const-string v6, "the launcher is not on screen"

    invoke-direct {v1, v4, v6}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1348
    .end local v0    # "sk":Lid/desk/launcher/NotifAccess$Sink;
    :cond_1e
    const-string v0, "clip-get"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "clipGet"

    invoke-direct {v1, v3, v0}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1349
    :cond_1f
    const-string v0, "clip-set"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 1350
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1351
    .local v0, "sb":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_b
    array-length v4, v5

    if-ge v3, v4, :cond_21

    if-lez v3, :cond_20

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_20
    aget-object v4, v5, v3

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 1352
    .end local v3    # "i":I
    :cond_21
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "s"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "clipSet"

    invoke-direct {v1, v4, v3}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    .line 1353
    return-object v11

    .line 1355
    .end local v0    # "sb":Ljava/lang/StringBuilder;
    :cond_22
    const-string v0, "apps"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 1356
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->apps()Lorg/json/JSONArray;

    move-result-object v0

    .line 1357
    .local v0, "all":Lorg/json/JSONArray;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1358
    .local v3, "sb":Ljava/lang/StringBuilder;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_c
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_24

    .line 1359
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 1360
    .local v8, "o":Lorg/json/JSONObject;
    if-lez v7, :cond_23

    const/16 v9, 0xa

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_d

    :cond_23
    const/16 v9, 0xa

    .line 1361
    :goto_d
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "name"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lid/desk/launcher/Bridge;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1358
    .end local v8    # "o":Lorg/json/JSONObject;
    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    .line 1363
    .end local v7    # "i":I
    :cond_24
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 1365
    .end local v0    # "all":Lorg/json/JSONArray;
    .end local v3    # "sb":Ljava/lang/StringBuilder;
    :cond_25
    const-string v0, "launch"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1366
    const/4 v3, 0x0

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    .line 1367
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "launch"

    invoke-direct {v1, v3, v0}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    .line 1368
    return-object v11

    .line 1366
    :cond_26
    new-instance v0, Ljava/io/IOException;

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ctlHelp()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1370
    :cond_27
    const-string v0, "lock"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1371
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "lockScreen"

    invoke-direct {v1, v3, v0}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    .line 1372
    .local v0, "r":Ljava/lang/Object;
    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    return-object v11

    .line 1373
    :cond_28
    new-instance v3, Ljava/io/IOException;

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    const-string v4, "izin Aksesibilitas belum aktif"

    const-string v6, "Accessibility permission is off"

    goto :goto_e

    :cond_29
    const-string v4, "butuh Android 9+"

    const-string v6, "needs Android 9+"

    :goto_e
    invoke-direct {v1, v4, v6}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1375
    .end local v0    # "r":Ljava/lang/Object;
    :cond_2a
    const-string v0, "vibrate"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1376
    const-wide/16 v3, 0x12c

    .line 1377
    .local v3, "ms":J
    const/4 v6, 0x0

    :try_start_2
    invoke-static {v5, v6}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x1388

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    const-wide/16 v8, 0xa

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    move-wide v3, v6

    goto :goto_f

    :catch_2
    move-exception v0

    .line 1378
    :goto_f
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "vibrator"

    invoke-virtual {v0, v6}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 1379
    .local v0, "vb":Landroid/os/Vibrator;
    if-eqz v0, :cond_2b

    invoke-static {v3, v4, v13}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    .line 1380
    :cond_2b
    return-object v11

    .line 1382
    .end local v0    # "vb":Landroid/os/Vibrator;
    .end local v3    # "ms":J
    :cond_2c
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "perintah tidak dikenal: "

    const-string v6, "unknown command: "

    invoke-direct {v1, v4, v6}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1301
    :cond_2d
    :goto_10
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->status()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1302
    .local v0, "cur":Z
    const/4 v3, 0x0

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1303
    :cond_2e
    const/4 v3, 0x0

    invoke-static {v5, v3}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lid/desk/launcher/Bridge;->onOff(Ljava/lang/String;Z)Z

    move-result v3

    .line 1304
    .local v3, "want":Z
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "on"

    invoke-virtual {v4, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "bluetooth"

    invoke-direct {v1, v6, v4}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v4

    .line 1305
    .local v4, "r":Ljava/lang/Object;
    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2f

    const-string v6, "bluetooth: izin diminta di layar HP, ulangi setelah diizinkan."

    const-string v7, "bluetooth: permission requested on the phone screen, retry after allowing it."

    invoke-direct {v1, v6, v7}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 1306
    :cond_2f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v3}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 1291
    .end local v0    # "cur":Z
    .end local v3    # "want":Z
    .end local v4    # "r":Ljava/lang/Object;
    :cond_30
    :goto_11
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    move-object v0, v10

    goto :goto_12

    :cond_31
    move-object v0, v2

    .line 1292
    .local v0, "kind":Ljava/lang/String;
    :goto_12
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->status()Lorg/json/JSONObject;

    move-result-object v3

    .line 1293
    .local v3, "st":Lorg/json/JSONObject;
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    const-string v4, "plane"

    goto :goto_13

    :cond_32
    move-object v4, v0

    :goto_13
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 1294
    .local v4, "cur":Z
    const/4 v6, 0x0

    invoke-static {v5, v6}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_33

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v4}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 1295
    :cond_33
    const/4 v6, 0x0

    invoke-static {v5, v6}, Lid/desk/launcher/Bridge;->arg([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lid/desk/launcher/Bridge;->onOff(Ljava/lang/String;Z)Z

    move-result v6

    .line 1296
    .local v6, "want":Z
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "kind"

    invoke-virtual {v8, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "on"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "radio"

    invoke-direct {v1, v9, v8}, Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v8

    .line 1297
    .local v8, "r":Ljava/lang/Object;
    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_34

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v6}, Lid/desk/launcher/Bridge;->yn(Z)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 1298
    :cond_34
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ": butuh root. Pengaturan dibuka di HP (ubah manual)."

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ": needs root. Settings opened on the phone (change it manually)."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v7, v9}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    return-object v7
.end method

.method private ctlHelp()Ljava/lang/String;
    .locals 2

    .line 1209
    const-string v0, "descer - kendalikan HP asli dari Kali\n  descer status                  baterai, volume, kecerahan, radio, senter\n  descer torch [on|off]          senter (tanpa argumen = ganti)\n  descer brightness [0-100|+N|-N]  lihat/atur kecerahan\n  descer volume [0-100|+N|-N]    lihat/atur volume media\n  descer wifi|data|airplane [on|off]  (butuh root, tanpa root membuka pengaturan)\n  descer bt [on|off]             Bluetooth\n  descer notif [N]               N notifikasi terakhir (butuh izin Aksesibilitas)\n  descer notif --watch           pantau notifikasi baru terus-menerus\n  descer notif clear             hapus riwayat\n  descer notify \"judul\" \"isi\"    tampilkan notifikasi di desktop launcher\n  descer toast teks              pesan singkat di desktop launcher\n  descer clip [get]|set teks     baca/isi clipboard HP (get hanya saat launcher tampil)\n  descer apps                    daftar aplikasi (paket<TAB>nama)\n  descer launch paket            buka aplikasi\n  descer lock                    kunci layar HP\n  descer vibrate [ms]            getar\n\nBelajar pelan-pelan: ketik  descer panduan  (atau menu Bantuan > Panduan descer)."

    const-string v1, "descer - control the real phone from Kali\n  descer status                  battery, volume, brightness, radios, torch\n  descer torch [on|off]          flashlight (no argument = toggle)\n  descer brightness [0-100|+N|-N]  show/set brightness\n  descer volume [0-100|+N|-N]    show/set media volume\n  descer wifi|data|airplane [on|off]  (needs root, otherwise opens settings)\n  descer bt [on|off]             Bluetooth\n  descer notif [N]               last N notifications (needs Accessibility permission)\n  descer notif --watch           keep watching for new notifications\n  descer notif clear             clear the history\n  descer notify \"title\" \"text\"   show a notification on the launcher desktop\n  descer toast text              short message on the launcher desktop\n  descer clip [get]|set text     read/write the phone clipboard (get only while the launcher is shown)\n  descer apps                    list apps (package<TAB>name)\n  descer launch package          open an app\n  descer lock                    lock the phone screen\n  descer vibrate [ms]            vibrate\n\nLearn step by step: type  descer guide  (or menu Help > descer Guide)."

    invoke-direct {p0, v0, v1}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private defaults()Lorg/json/JSONArray;
    .locals 12

    .line 1510
    const/4 v0, 0x6

    new-array v0, v0, [Landroid/content/Intent;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.DIAL"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Landroid/content/Intent;

    .line 1512
    const-string v3, "smsto:"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "android.intent.action.SENDTO"

    invoke-direct {v1, v4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Landroid/content/Intent;

    .line 1513
    const-string v3, "https://example.com"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v1, v4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v3, 0x2

    aput-object v1, v0, v3

    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.media.action.STILL_IMAGE_CAMERA"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x3

    aput-object v1, v0, v3

    .line 1515
    const-string v1, "android.intent.action.MAIN"

    const-string v3, "android.intent.category.APP_GALLERY"

    invoke-static {v1, v3}, Landroid/content/Intent;->makeMainSelectorActivity(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v3, 0x4

    aput-object v1, v0, v3

    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.settings.SETTINGS"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x5

    aput-object v1, v0, v3

    .line 1518
    .local v0, "list":[Landroid/content/Intent;
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1519
    .local v1, "pm":Landroid/content/pm/PackageManager;
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 1520
    .local v3, "out":Lorg/json/JSONArray;
    array-length v4, v0

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_5

    aget-object v6, v0, v5

    .line 1521
    .local v6, "i":Landroid/content/Intent;
    const/high16 v7, 0x10000

    invoke-virtual {v1, v6, v7}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v7

    .line 1522
    .local v7, "r":Landroid/content/pm/ResolveInfo;
    const/4 v8, 0x0

    if-nez v7, :cond_0

    move-object v9, v8

    goto :goto_1

    :cond_0
    iget-object v9, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 1524
    .local v9, "pkg":Ljava/lang/String;
    :goto_1
    if-eqz v9, :cond_1

    const-string v10, "android"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 1525
    :cond_1
    invoke-virtual {v1, v6, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v10

    .line 1526
    .local v10, "all":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_2

    goto :goto_2

    :cond_2
    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/ResolveInfo;

    iget-object v8, v8, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    :goto_2
    move-object v9, v8

    .line 1528
    .end local v10    # "all":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_3
    if-eqz v9, :cond_4

    invoke-virtual {v1, v9}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1520
    .end local v6    # "i":Landroid/content/Intent;
    .end local v7    # "r":Landroid/content/pm/ResolveInfo;
    .end local v9    # "pkg":Ljava/lang/String;
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1530
    :cond_5
    return-object v3
.end method

.method private deviceInfo()Lorg/json/JSONArray;
    .locals 20

    .line 1842
    move-object/from16 v0, p0

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1843
    const-string v2, "Versi launcher"

    const-string v3, "1.51"

    invoke-static {v2, v3}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 1844
    const-string v3, "Merek"

    invoke-static {v3, v2}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1845
    const-string v3, "Model"

    invoke-static {v3, v2}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    .line 1846
    const-string v2, "ro.product.marketname"

    invoke-static {v2}, Lid/desk/launcher/Bridge;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Nama pasar"

    invoke-static {v3, v2}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 1847
    const-string v3, "Kode perangkat"

    invoke-static {v3, v2}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v1

    .line 1849
    .local v1, "dev":Lorg/json/JSONArray;
    const-string v2, "ro.mi.os.version.name"

    invoke-static {v2}, Lid/desk/launcher/Bridge;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .local v2, "hyper":Ljava/lang/String;
    const-string v3, "ro.miui.ui.version.name"

    invoke-static {v3}, Lid/desk/launcher/Bridge;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1850
    .local v3, "miui":Ljava/lang/String;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    div-long/2addr v4, v6

    .line 1851
    .local v4, "up":J
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " (API "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1852
    const-string v8, "Android"

    invoke-static {v8, v7}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    .line 1853
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "HyperOS "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    :goto_0
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MIUI "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    goto :goto_0

    :cond_1
    const-string v7, ""

    :goto_1
    const-string v8, "Antarmuka"

    invoke-static {v8, v7}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    sget-object v7, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    .line 1854
    const-string v8, "Patch keamanan"

    invoke-static {v8, v7}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    sget-object v7, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    .line 1855
    const-string v8, "Nomor build"

    invoke-static {v8, v7}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    .line 1856
    const-string v7, "os.version"

    invoke-static {v7}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "Kernel"

    invoke-static {v8, v7}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    sget-object v7, Landroid/os/Build;->BOOTLOADER:Ljava/lang/String;

    .line 1857
    const-string v8, "Bootloader"

    invoke-static {v8, v7}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v8, 0x5a0

    div-long v8, v4, v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " hari "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-wide/16 v8, 0x3c

    div-long v10, v4, v8

    const-wide/16 v12, 0x18

    rem-long/2addr v10, v12

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " jam "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    rem-long v8, v4, v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " mnt"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1858
    const-string v8, "Menyala selama"

    invoke-static {v8, v7}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    .line 1860
    .local v6, "sys":Lorg/json/JSONArray;
    new-instance v7, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v7}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1861
    .local v7, "mi":Landroid/app/ActivityManager$MemoryInfo;
    iget-object v8, v0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v9, "activity"

    invoke-virtual {v8, v9}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/ActivityManager;

    invoke-virtual {v8, v7}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1862
    new-instance v8, Landroid/util/DisplayMetrics;

    invoke-direct {v8}, Landroid/util/DisplayMetrics;-><init>()V

    .line 1863
    .local v8, "dm":Landroid/util/DisplayMetrics;
    iget-object v9, v0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v9}, Lid/desk/launcher/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v9

    invoke-interface {v9}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 1864
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1f

    if-lt v9, v10, :cond_2

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Landroid/os/Build;->SOC_MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Landroid/os/Build;->SOC_MODEL:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    sget-object v9, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    .line 1865
    .local v9, "soc":Ljava/lang/String;
    :goto_2
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 1866
    const-string v11, "Chipset"

    invoke-static {v11, v9}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v10

    .line 1867
    const-string v11, "ro.board.platform"

    invoke-static {v11}, Lid/desk/launcher/Bridge;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "Platform"

    invoke-static {v12, v11}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v10

    sget-object v11, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v12, 0x0

    aget-object v11, v11, v12

    .line 1868
    const-string v13, "Arsitektur"

    invoke-static {v13, v11}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v10

    .line 1869
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v11

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    const-string v13, "Inti CPU"

    invoke-static {v13, v11}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v13, v7, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    .line 1870
    invoke-static {v13, v14}, Lid/desk/launcher/Bridge;->gb(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " kosong / "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-wide v13, v7, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-static {v13, v14}, Lid/desk/launcher/Bridge;->gb(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v13, "RAM"

    invoke-static {v13, v11}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget v13, v8, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " x "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v13, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ", "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v13, v8, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " dpi"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1871
    const-string v13, "Layar"

    invoke-static {v13, v11}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    .line 1872
    invoke-virtual {v13}, Lid/desk/launcher/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v13

    invoke-interface {v13}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/Display;->getRefreshRate()F

    move-result v13

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " Hz"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v13, "Refresh rate"

    invoke-static {v13, v11}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v10

    .line 1874
    .local v10, "hw":Lorg/json/JSONArray;
    new-instance v11, Lorg/json/JSONArray;

    invoke-direct {v11}, Lorg/json/JSONArray;-><init>()V

    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 1875
    const-string v14, "Perangkat"

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v13, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v11

    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 1876
    const-string v14, "Sistem"

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v13, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v11

    new-instance v13, Lorg/json/JSONArray;

    invoke-direct {v13}, Lorg/json/JSONArray;-><init>()V

    .line 1877
    const-string v14, "Hardware"

    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v13, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v11

    .line 1879
    .local v11, "out":Lorg/json/JSONArray;
    iget-object v13, v0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v14, Landroid/content/IntentFilter;

    const-string v15, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v14, v15}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v15, 0x0

    invoke-virtual {v13, v15, v14}, Lid/desk/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v13

    .line 1880
    .local v13, "bt":Landroid/content/Intent;
    if-eqz v13, :cond_8

    .line 1881
    const-string v14, "health"

    const/4 v15, 0x1

    invoke-virtual {v13, v14, v15}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v14

    .line 1882
    .local v14, "h":I
    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15}, Lorg/json/JSONArray;-><init>()V

    const-string v12, "Detail baterai"

    invoke-virtual {v15, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v12

    new-instance v15, Lorg/json/JSONArray;

    invoke-direct {v15}, Lorg/json/JSONArray;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1883
    move-object/from16 v16, v1

    .end local v1    # "dev":Lorg/json/JSONArray;
    .local v16, "dev":Lorg/json/JSONArray;
    const-string v1, "temperature"

    move-object/from16 v17, v2

    const/4 v2, 0x0

    .end local v2    # "hyper":Ljava/lang/String;
    .local v17, "hyper":Ljava/lang/String;
    invoke-virtual {v13, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    int-to-double v1, v1

    const-wide/high16 v18, 0x4024000000000000L    # 10.0

    div-double v1, v1, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b0C"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Suhu"

    invoke-static {v1, v0}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v15, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1884
    const-string v2, "voltage"

    const/4 v15, 0x0

    invoke-virtual {v13, v2, v15}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mV"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Tegangan"

    invoke-static {v2, v1}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1885
    const/4 v1, 0x2

    if-ne v14, v1, :cond_3

    const-string v1, "Baik"

    goto :goto_3

    :cond_3
    const/4 v1, 0x3

    if-ne v14, v1, :cond_4

    const-string v1, "Terlalu panas"

    goto :goto_3

    :cond_4
    const/4 v1, 0x4

    if-ne v14, v1, :cond_5

    const-string v1, "Rusak"

    goto :goto_3

    :cond_5
    const/4 v1, 0x5

    if-ne v14, v1, :cond_6

    const-string v1, "Tegangan berlebih"

    goto :goto_3

    :cond_6
    const/4 v1, 0x7

    if-ne v14, v1, :cond_7

    const-string v1, "Dingin"

    goto :goto_3

    :cond_7
    const-string v1, "Tidak diketahui"

    :goto_3
    const-string v2, "Kondisi"

    invoke-static {v2, v1}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1886
    const-string v1, "technology"

    invoke-virtual {v13, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Teknologi"

    invoke-static {v2, v1}, Lid/desk/launcher/Bridge;->pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1882
    invoke-virtual {v12, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v11, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    .line 1880
    .end local v14    # "h":I
    .end local v16    # "dev":Lorg/json/JSONArray;
    .end local v17    # "hyper":Ljava/lang/String;
    .restart local v1    # "dev":Lorg/json/JSONArray;
    .restart local v2    # "hyper":Ljava/lang/String;
    :cond_8
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    .line 1888
    .end local v1    # "dev":Lorg/json/JSONArray;
    .end local v2    # "hyper":Ljava/lang/String;
    .restart local v16    # "dev":Lorg/json/JSONArray;
    .restart local v17    # "hyper":Ljava/lang/String;
    :goto_4
    return-object v11
.end method

.method private static empty(I)Landroid/webkit/WebResourceResponse;
    .locals 8
    .param p0, "code"    # I

    .line 2506
    new-instance v7, Landroid/webkit/WebResourceResponse;

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "utf-8"

    const-string v4, "Tidak tersedia"

    move-object v0, v7

    move v3, p0

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v7
.end method

.method private static entry(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 4
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1698
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1699
    .local v0, "o":Lorg/json/JSONObject;
    const-string v1, "name"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1700
    const-string v1, "path"

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1701
    const-string v1, "dir"

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1702
    const-string v1, "size"

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1703
    const-string v1, "time"

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1704
    return-object v0
.end method

.method private favicon(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 6
    .param p1, "host"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2046
    if-eqz p1, :cond_4

    const-string v0, "[A-Za-z0-9.-]{1,253}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2047
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "webicons"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2048
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 2049
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2050
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_3

    .line 2051
    :cond_1
    invoke-static {p1}, Lid/desk/launcher/Bridge;->fetchIcon(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2052
    .local v2, "b":Landroid/graphics/Bitmap;
    if-nez v2, :cond_2

    const/16 v3, 0x194

    invoke-static {v3}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v3

    return-object v3

    .line 2053
    :cond_2
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 2054
    .local v3, "fo":Ljava/io/FileOutputStream;
    :try_start_0
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {v2, v4, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 2056
    .end local v2    # "b":Landroid/graphics/Bitmap;
    .end local v3    # "fo":Ljava/io/FileOutputStream;
    :cond_3
    invoke-direct {p0, v1}, Lid/desk/launcher/Bridge;->stored(Ljava/io/File;)Landroid/webkit/WebResourceResponse;

    move-result-object v2

    return-object v2

    .line 2054
    .restart local v2    # "b":Landroid/graphics/Bitmap;
    .restart local v3    # "fo":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v4

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    throw v4

    .line 2046
    .end local v0    # "dir":Ljava/io/File;
    .end local v1    # "f":Ljava/io/File;
    .end local v2    # "b":Landroid/graphics/Bitmap;
    .end local v3    # "fo":Ljava/io/FileOutputStream;
    :cond_4
    :goto_0
    const/16 v0, 0x190

    invoke-static {v0}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method private static fetchIcon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 5
    .param p0, "host"    # Ljava/lang/String;

    .line 2060
    const/4 v0, 0x0

    .line 2062
    .local v0, "c":Ljava/net/HttpURLConnection;
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://www.google.com/s2/favicons?sz=128&domain="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    move-object v0, v2

    .line 2063
    const/16 v2, 0x1388

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 2064
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 2065
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_1

    .line 2071
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2065
    :cond_0
    return-object v1

    .line 2066
    :cond_1
    :try_start_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2067
    .local v2, "in":Ljava/io/InputStream;
    :try_start_2
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2071
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2067
    :cond_2
    return-object v3

    :catchall_0
    move-exception v3

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p0    # "host":Ljava/lang/String;
    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 2071
    .end local v2    # "in":Ljava/io/InputStream;
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local p0    # "host":Ljava/lang/String;
    :catchall_1
    move-exception v1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2072
    :cond_3
    throw v1

    .line 2068
    :catch_0
    move-exception v2

    .line 2069
    .local v2, "e":Ljava/lang/Exception;
    nop

    .line 2071
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2069
    :cond_4
    return-object v1
.end method

.method private fontDir()Ljava/io/File;
    .locals 3

    .line 1991
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "font"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .local v0, "d":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0
.end method

.method private static fontExt([B)Ljava/lang/String;
    .locals 8
    .param p0, "h"    # [B

    .line 1999
    const/4 v0, 0x0

    aget-byte v1, p0, v0

    const-string v2, "ttf"

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-nez v1, :cond_0

    aget-byte v1, p0, v5

    if-ne v1, v5, :cond_0

    aget-byte v1, p0, v4

    if-nez v1, :cond_0

    aget-byte v1, p0, v3

    if-nez v1, :cond_0

    return-object v2

    .line 2000
    :cond_0
    aget-byte v1, p0, v0

    const/16 v6, 0x74

    if-ne v1, v6, :cond_1

    aget-byte v1, p0, v5

    const/16 v6, 0x72

    if-ne v1, v6, :cond_1

    aget-byte v1, p0, v4

    const/16 v6, 0x75

    if-ne v1, v6, :cond_1

    aget-byte v1, p0, v3

    const/16 v6, 0x65

    if-ne v1, v6, :cond_1

    return-object v2

    .line 2001
    :cond_1
    aget-byte v1, p0, v0

    const/16 v2, 0x4f

    if-ne v1, v2, :cond_2

    aget-byte v1, p0, v5

    const/16 v6, 0x54

    if-ne v1, v6, :cond_2

    aget-byte v1, p0, v4

    if-ne v1, v6, :cond_2

    aget-byte v1, p0, v3

    if-ne v1, v2, :cond_2

    const-string v0, "otf"

    return-object v0

    .line 2002
    :cond_2
    aget-byte v1, p0, v0

    const/16 v6, 0x77

    const/16 v7, 0x46

    if-ne v1, v6, :cond_3

    aget-byte v1, p0, v5

    if-ne v1, v2, :cond_3

    aget-byte v1, p0, v4

    if-ne v1, v7, :cond_3

    aget-byte v1, p0, v3

    if-ne v1, v7, :cond_3

    const-string v0, "woff"

    return-object v0

    .line 2003
    :cond_3
    aget-byte v0, p0, v0

    if-ne v0, v6, :cond_4

    aget-byte v0, p0, v5

    if-ne v0, v2, :cond_4

    aget-byte v0, p0, v4

    if-ne v0, v7, :cond_4

    aget-byte v0, p0, v3

    const/16 v1, 0x32

    if-ne v0, v1, :cond_4

    const-string v0, "woff2"

    return-object v0

    .line 2004
    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 5
    .param p0, "b"    # J

    .line 1837
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double v1, p0

    const-wide/high16 v3, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f GB"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private global(Ljava/lang/String;)Z
    .locals 2
    .param p1, "key"    # Ljava/lang/String;

    .line 1609
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;
    .locals 29
    .param p1, "m"    # Ljava/lang/String;
    .param p2, "a"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p1

    const-string v0, "adbNotify"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :adb_a

    move-object/from16 v1, p0

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/AdbPair;->show(Landroid/content/Context;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :adb_a
    const-string v0, "adbCode"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :adb_b

    invoke-static {}, Lid/desk/launcher/AdbPair;->take()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :adb_b
    .line 124
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "sfx"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x1

    .line 126
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 124
    if-eqz v0, :cond_0

    .line 125
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v4, "n"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "v"

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v6, v6

    invoke-static {v0, v4, v6}, Lid/desk/launcher/Sfx;->play(Landroid/content/Context;Ljava/lang/String;F)V

    .line 126
    return-object v5

    .line 128
    :cond_0
    const-string v0, "gameOn"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "pkg"

    if-eqz v0, :cond_1

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "close"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    const-string v7, "cache"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "hp"

    invoke-virtual {v3, v8, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-static {v0, v5, v6, v7, v4}, Lid/desk/launcher/GameMode;->on(Landroid/content/Context;Ljava/lang/String;ZZZ)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 129
    :cond_1
    const-string v0, "hud"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, "izin"

    const-string v8, "ok"

    const-string v9, "on"

    const/4 v10, 0x0

    if-eqz v0, :cond_4

    .line 130
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 131
    .local v0, "on":Z
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v5, "gamemode"

    invoke-virtual {v4, v5, v10}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "hud"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 132
    if-eqz v0, :cond_2

    invoke-static {}, Lid/desk/launcher/GameHud;->show()V

    goto :goto_0

    :cond_2
    invoke-static {}, Lid/desk/launcher/GameHud;->hide()V

    .line 133
    :goto_0
    if-eqz v0, :cond_3

    sget-object v4, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    move-object v7, v8

    :goto_1
    return-object v7

    .line 135
    .end local v0    # "on":Z
    :cond_4
    const-string v0, "gameOff"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/GameMode;->off(Landroid/content/Context;)V

    return-object v5

    .line 136
    :cond_5
    const-string v0, "gameCaps"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 137
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 138
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v5, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v5}, Lid/desk/launcher/GameMode;->dndGranted(Landroid/content/Context;)Z

    move-result v5

    const-string v6, "dnd"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 139
    sget-object v5, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    if-eqz v5, :cond_6

    goto :goto_2

    :cond_6
    move v4, v10

    :goto_2
    const-string v5, "a11y"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 140
    return-object v0

    .line 142
    .end local v0    # "o":Lorg/json/JSONObject;
    :cond_7
    const-string v0, "rotation"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 143
    const-string v0, "portrait"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 144
    .local v0, "portrait":Z
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v6, Lid/desk/launcher/Bridge$3;

    invoke-direct {v6, v1, v0}, Lid/desk/launcher/Bridge$3;-><init>(Lid/desk/launcher/Bridge;Z)V

    invoke-virtual {v4, v6}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 150
    return-object v5

    .line 152
    .end local v0    # "portrait":Z
    :cond_8
    const-string v0, "notifMute"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v11, 0x5

    const-string v12, "audio"

    if-eqz v0, :cond_d

    .line 153
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    .line 154
    .local v4, "on":Z
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v5, "notifmute"

    invoke-virtual {v0, v5, v10}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 155
    .local v5, "sp":Landroid/content/SharedPreferences;
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0, v12}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/media/AudioManager;

    .line 156
    .local v6, "am":Landroid/media/AudioManager;
    const-string v0, "vol"

    if-eqz v4, :cond_b

    .line 157
    iget-object v9, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v9}, Lid/desk/launcher/GameMode;->dndGranted(Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_9

    return-object v7

    .line 158
    :cond_9
    invoke-interface {v5, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_a

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-virtual {v6, v11}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v12

    invoke-interface {v9, v0, v12}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 159
    :cond_a
    :try_start_0
    invoke-virtual {v6, v11, v10, v10}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 160
    return-object v8

    .line 159
    :catch_0
    move-exception v0

    move-object v8, v0

    move-object v0, v8

    .local v0, "e":Ljava/lang/SecurityException;
    return-object v7

    .line 162
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_b
    invoke-interface {v5, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 163
    invoke-interface {v5, v0, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 164
    .local v7, "v":I
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 165
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/GameMode;->dndGranted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    :try_start_1
    invoke-virtual {v6, v11, v7, v10}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    .line 167
    .end local v7    # "v":I
    :cond_c
    :goto_3
    return-object v8

    .line 169
    .end local v4    # "on":Z
    .end local v5    # "sp":Landroid/content/SharedPreferences;
    .end local v6    # "am":Landroid/media/AudioManager;
    :cond_d
    const-string v0, "openDndAccess"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 170
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.NOTIFICATION_POLICY_ACCESS_SETTINGS"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 171
    return-object v5

    .line 173
    :cond_e
    const-string v0, "batteryFree"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_batfree

    new-instance v0, Landroid/content/Intent;

    const-string v4, "package:id.desk.launcher"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v6, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-direct {v0, v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    return-object v5

    :cond_batfree
    const-string v0, "power"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_131

    const-string v0, "closeOthers"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    move-object v13, v1

    move-object v1, v2

    goto/16 :goto_43

    .line 179
    :cond_f
    const-string v0, "lockScreen"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 180
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->svc()Lid/desk/launcher/NotifAccess;

    move-result-object v0

    .line 181
    .local v0, "n":Lid/desk/launcher/NotifAccess;
    if-nez v0, :cond_10

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->a11yMiss()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 182
    :cond_10
    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess;->lock()Z

    move-result v4

    if-eqz v4, :cond_11

    goto :goto_4

    :cond_11
    const-string v8, "lama"

    :goto_4
    return-object v8

    .line 184
    .end local v0    # "n":Lid/desk/launcher/NotifAccess;
    :cond_12
    const-string v0, "getTimeout"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v13, -0x1

    if-eqz v0, :cond_13

    .line 185
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "screen_off_timeout"

    invoke-static {v0, v4, v13}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 187
    :cond_13
    const-string v0, "sysTimeout"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v14, "gagal"

    if-eqz v0, :cond_16

    .line 188
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_14

    return-object v7

    .line 189
    :cond_14
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "ms"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "screen_off_timeout"

    invoke-static {v0, v5, v4}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_5

    :cond_15
    move-object v8, v14

    :goto_5
    return-object v8

    .line 191
    :cond_16
    const-string v0, "openWriteSettings"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v15, "package:"

    if-eqz v0, :cond_17

    .line 192
    new-instance v0, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v6}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v6, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {v0, v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 193
    return-object v5

    .line 195
    :cond_17
    const-string v0, "cursor"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 196
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 197
    .local v0, "on":Z
    const-string v5, "size"

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v3, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 198
    .local v5, "sz":F
    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v7, "desk"

    invoke-virtual {v6, v7, v10}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 199
    const-string v7, "cursor_other"

    invoke-interface {v6, v7, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "cursor_scale"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 200
    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v7, "launcher"

    invoke-virtual {v3, v7, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    const-string v9, "pad"

    invoke-virtual {v3, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    invoke-virtual {v6, v7, v5, v9}, Lid/desk/launcher/MainActivity;->setNativeCursor(ZFZ)V

    .line 201
    if-eqz v0, :cond_18

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->svc()Lid/desk/launcher/NotifAccess;

    move-result-object v6

    goto :goto_6

    :cond_18
    sget-object v6, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    .line 202
    .local v6, "n":Lid/desk/launcher/NotifAccess;
    :goto_6
    if-eqz v0, :cond_19

    if-nez v6, :cond_19

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->a11yMiss()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 203
    :cond_19
    if-eqz v6, :cond_1a

    invoke-virtual {v6, v0, v5}, Lid/desk/launcher/NotifAccess;->setCursor(ZF)V

    .line 204
    :cond_1a
    if-eqz v0, :cond_1d

    if-eqz v6, :cond_1d

    .line 205
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_7
    const/16 v9, 0x28

    if-ge v7, v9, :cond_1b

    sget v9, Lid/desk/launcher/NotifAccess;->trackState:I

    if-nez v9, :cond_1b

    const-wide/16 v9, 0x64

    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    .line 206
    .end local v7    # "i":I
    :cond_1b
    sget v7, Lid/desk/launcher/NotifAccess;->trackState:I

    if-ne v7, v4, :cond_1c

    const-string v8, "root"

    :cond_1c
    return-object v8

    .line 208
    :cond_1d
    return-object v8

    .line 210
    .end local v0    # "on":Z
    .end local v5    # "sz":F
    .end local v6    # "n":Lid/desk/launcher/NotifAccess;
    :cond_1e
    const-string v0, "openA11y"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 211
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 212
    return-object v5

    .line 214
    :cond_1f
    const-string v0, "openMediaAccess"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 215
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 216
    return-object v5

    .line 218
    :cond_20
    const-string v0, "guardGet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 219
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 220
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v4}, Lid/desk/launcher/ChargeGuard;->enabled(Landroid/content/Context;)Z

    move-result v4

    invoke-virtual {v0, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 221
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v4}, Lid/desk/launcher/ChargeGuard;->limit(Landroid/content/Context;)I

    move-result v4

    const-string v5, "limit"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 222
    return-object v0

    .line 224
    .end local v0    # "o":Lorg/json/JSONObject;
    :cond_21
    const-string v0, "guardSet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v13, 0x64

    if-eqz v0, :cond_22

    .line 225
    const-string v0, "limit"

    const/16 v4, 0x55

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v13, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v4, 0x32

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 226
    .local v0, "lim":I
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "guard"

    invoke-virtual {v4, v6, v10}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 227
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    invoke-interface {v4, v9, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "limit"

    invoke-interface {v4, v6, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 228
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v4}, Lid/desk/launcher/ChargeGuard;->sync(Landroid/content/Context;)V

    .line 229
    return-object v5

    .line 231
    .end local v0    # "lim":I
    :cond_22
    const-string v0, "apps"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->apps()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    .line 232
    :cond_23
    const-string v0, "cacheStart"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    .local v0, "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v4, "pkgs"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 235
    .local v4, "j":Lorg/json/JSONArray;
    if-eqz v4, :cond_24

    const/4 v6, 0x0

    .local v6, "i":I
    :goto_8
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_24

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 236
    .end local v6    # "i":I
    :cond_24
    const-string v6, "mode"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "system"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "delay"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v6, v0, v7, v8}, Lid/desk/launcher/CacheCleaner;->start(Ljava/lang/String;Ljava/util/List;ZI)V

    return-object v5

    .line 237
    .end local v0    # "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "j":Lorg/json/JSONArray;
    :cond_25
    const-string v0, "secScan"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/SecurityScan;->scan(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 238
    :cond_26
    const-string v0, "secUsage"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    return-object v5

    .line 239
    :cond_27
    const-string v0, "secInfo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    new-instance v0, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v6, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    return-object v5

    .line 240
    :cond_28
    const-string v0, "cacheStop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-static {}, Lid/desk/launcher/CacheCleaner;->stop()V

    return-object v5

    .line 241
    :cond_29
    const-string v0, "cacheState"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-static {}, Lid/desk/launcher/CacheCleaner;->state()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 242
    :cond_2a
    const-string v0, "defaults"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->defaults()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    .line 243
    :cond_2b
    const-string v0, "floatStatus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 244
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 245
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v4}, Lid/desk/launcher/FloatWin;->freeformReady(Landroid/content/Context;)Z

    move-result v4

    const-string v5, "freeform"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 246
    return-object v0

    .line 248
    .end local v0    # "o":Lorg/json/JSONObject;
    :cond_2c
    const-string v0, "bluetooth"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v11, 0x2

    if-eqz v0, :cond_31

    .line 249
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1f

    if-lt v0, v5, :cond_2d

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v5, "android.permission.BLUETOOTH_CONNECT"

    invoke-virtual {v0, v5}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2d

    .line 251
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "android.permission.BLUETOOTH_CONNECT"

    aput-object v5, v4, v10

    invoke-virtual {v0, v4, v11}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 252
    return-object v7

    .line 254
    :cond_2d
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 255
    .local v0, "bt":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v0, :cond_2f

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result v4

    if-eqz v4, :cond_2f

    goto :goto_9

    :cond_2e
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    move-result v4

    if-nez v4, :cond_30

    .line 256
    :cond_2f
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v4}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 258
    :cond_30
    :goto_9
    return-object v8

    .line 260
    .end local v0    # "bt":Landroid/bluetooth/BluetoothAdapter;
    :cond_31
    const-string v0, "radio"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 262
    const-string v0, "kind"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .local v4, "kind":Ljava/lang/String;
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "enable"

    goto :goto_a

    :cond_32
    const-string v0, "disable"

    :goto_a
    move-object v5, v0

    .line 263
    .local v5, "v":Ljava/lang/String;
    const-string v0, "wifi"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "svc wifi "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 264
    :cond_33
    const-string v0, "data"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "svc data "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 265
    :cond_34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cmd connectivity airplane-mode "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_b
    move-object v6, v0

    .line 266
    .local v6, "cmd":Ljava/lang/String;
    invoke-direct {v1, v6}, Lid/desk/launcher/Bridge;->root(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    return-object v8

    .line 267
    :cond_35
    const-string v0, "data"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    sget-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    if-eqz v0, :cond_38

    .line 269
    const/4 v7, 0x0

    .line 270
    .local v7, "panel":Z
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1d

    if-lt v0, v8, :cond_36

    .line 272
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v8, "android.settings.panel.action.INTERNET_CONNECTIVITY"

    invoke-direct {v0, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 273
    const/4 v7, 0x1

    .line 274
    :goto_c
    goto :goto_d

    :catch_2
    move-exception v0

    goto :goto_c

    .line 276
    :cond_36
    :goto_d
    if-nez v7, :cond_37

    new-instance v0, Landroid/content/Intent;

    const-string v8, "android.settings.DATA_ROAMING_SETTINGS"

    invoke-direct {v0, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 277
    :cond_37
    sget-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    invoke-virtual {v0, v8}, Lid/desk/launcher/NotifAccess;->dataToggle(Z)V

    .line 278
    const-string v0, "auto"

    return-object v0

    .line 280
    .end local v7    # "panel":Z
    :cond_38
    new-instance v0, Landroid/content/Intent;

    const-string v7, "wifi"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_39

    const-string v7, "android.settings.WIFI_SETTINGS"

    goto :goto_e

    .line 281
    :cond_39
    const-string v7, "data"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3a

    const-string v7, "android.settings.WIRELESS_SETTINGS"

    goto :goto_e

    .line 282
    :cond_3a
    const-string v7, "android.settings.AIRPLANE_MODE_SETTINGS"

    :goto_e
    invoke-direct {v0, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 280
    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 283
    const-string v0, "manual"

    return-object v0

    .line 285
    .end local v4    # "kind":Ljava/lang/String;
    .end local v5    # "v":Ljava/lang/String;
    .end local v6    # "cmd":Ljava/lang/String;
    :cond_3b
    const-string v0, "torch"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 286
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->torchInit()Ljava/lang/String;

    move-result-object v0

    .line 287
    .local v0, "id":Ljava/lang/String;
    if-eqz v0, :cond_3e

    .line 288
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    goto :goto_f

    :cond_3c
    iget-boolean v5, v1, Lid/desk/launcher/Bridge;->torchOn:Z

    if-nez v5, :cond_3d

    goto :goto_f

    :cond_3d
    move v4, v10

    .line 289
    .local v4, "want":Z
    :goto_f
    iget-object v5, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "camera"

    invoke-virtual {v5, v6}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v5, v0, v4}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V

    .line 290
    iput-boolean v4, v1, Lid/desk/launcher/Bridge;->torchOn:Z

    .line 291
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    return-object v5

    .line 287
    .end local v4    # "want":Z
    :cond_3e
    new-instance v4, Ljava/io/IOException;

    const-string v5, "HP ini tidak punya senter"

    const-string v6, "this phone has no flashlight"

    invoke-direct {v1, v5, v6}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 293
    .end local v0    # "id":Ljava/lang/String;
    :cond_3f
    const-string v0, "devSettings"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 294
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 295
    return-object v5

    .line 297
    :cond_40
    const-string v0, "openWeb"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v13, "url"

    const-string v11, "name"

    if-eqz v0, :cond_41

    .line 298
    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "host"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v0, v4, v6}, Lid/desk/launcher/Bridge;->openWeb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    return-object v5

    .line 301
    :cond_41
    const-string v0, "webWinOpen"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "id"

    if-eqz v0, :cond_42

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-string v4, "desktop"

    invoke-virtual {v3, v4, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v24

    const-string v4, "images"

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v25

    const-string v4, "js"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v26

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v26}, Lid/desk/launcher/MainActivity;->webWinOpen(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    return-object v5

    .line 302
    :cond_42
    const-string v0, "webWinClose"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->webWinClose(Ljava/lang/String;)V

    return-object v5

    .line 303
    :cond_43
    const-string v0, "webWinBack"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->webWinBack(Ljava/lang/String;)V

    return-object v5

    .line 304
    :cond_44
    const-string v0, "webWinNav"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "what"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/MainActivity;->webWinNav(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5

    .line 305
    :cond_45
    const-string v0, "webWinLoad"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/MainActivity;->webWinLoad(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5

    .line 306
    :cond_46
    const-string v0, "webWinEval"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "code"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/MainActivity;->webWinEval(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5

    .line 307
    :cond_47
    const-string v0, "webWinConf"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "desktop"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    const-string v7, "images"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "js"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    invoke-virtual {v0, v4, v6, v7, v8}, Lid/desk/launcher/MainActivity;->webWinConf(Ljava/lang/String;ZZZ)V

    return-object v5

    .line 308
    :cond_48
    const-string v0, "webWinClear"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->webWinClear()V

    return-object v5

    .line 309
    :cond_49
    const-string v0, "webWinSource"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->webWinSource(Ljava/lang/String;)V

    return-object v5

    .line 310
    :cond_4a
    const-string v0, "webWinStorage"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->webWinStorage(Ljava/lang/String;)V

    return-object v5

    .line 311
    :cond_4b
    const-string v0, "webWinNetHeaders"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/MainActivity;->webWinNetHeaders(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5

    .line 312
    :cond_4c
    const-string v0, "webWinPerf"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->webWinPerf(Ljava/lang/String;)V

    return-object v5

    .line 313
    :cond_4d
    const-string v0, "webWinDom"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->webWinDom(Ljava/lang/String;)V

    return-object v5

    .line 314
    :cond_4e
    const-string v0, "webWinSel"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v10, "path"

    if-eqz v0, :cond_4f

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/MainActivity;->webWinSel(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5

    .line 315
    :cond_4f
    const-string v0, "camOpen"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->camOpen(Ljava/lang/String;)V

    return-object v5

    .line 316
    :cond_50
    const-string v0, "camClose"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->camClose(Ljava/lang/String;)V

    return-object v5

    .line 317
    :cond_51
    const-string v0, "camFlip"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->camFlip(Ljava/lang/String;)V

    return-object v5

    .line 318
    :cond_52
    const-string v0, "camShot"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->camShot(Ljava/lang/String;)V

    return-object v5

    .line 319
    :cond_53
    const-string v0, "speak"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "text"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "lang"

    invoke-virtual {v3, v7, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v6, v4}, Lid/desk/launcher/MainActivity;->speak(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5

    .line 320
    :cond_54
    const-string v0, "askCam"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v4, Lid/desk/launcher/Bridge$4;

    invoke-direct {v4, v1}, Lid/desk/launcher/Bridge$4;-><init>(Lid/desk/launcher/Bridge;)V

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object v5

    .line 321
    :cond_55
    const-string v0, "speakStop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->speakStop()V

    return-object v5

    .line 322
    :cond_56
    const-string v0, "saveWall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "wall"

    const/4 v5, 0x0

    invoke-direct {v1, v0, v4, v5}, Lid/desk/launcher/Bridge;->saveWall(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 323
    :cond_57
    const-string v0, "fixWall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "folder"

    const-string v5, "wall"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "lockwall"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_58

    const-string v4, "lockwall"

    goto :goto_10

    :cond_58
    const-string v4, "wall"

    :goto_10
    const-string v5, "force"

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-direct {v1, v0, v4, v5}, Lid/desk/launcher/Bridge;->saveWall(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 324
    :cond_59
    const-string v0, "videoInfo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lid/desk/launcher/WallPrep;->info(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 325
    :cond_5a
    const-string v0, "saveFont"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->saveFont(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 326
    :cond_5b
    const-string v0, "delFont"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->clearFont()V

    return-object v5

    .line 327
    :cond_5c
    const-string v0, "deviceInfo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 329
    :try_start_3
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->deviceInfo()Lorg/json/JSONArray;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-object v0

    .line 330
    :catchall_0
    move-exception v0

    move-object v4, v0

    move-object v0, v4

    .line 331
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v4, Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v4

    .line 334
    .end local v0    # "e":Ljava/lang/Throwable;
    :cond_5d
    const-string v0, "saveLockWall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "lockwall"

    const/4 v5, 0x0

    invoke-direct {v1, v0, v4, v5}, Lid/desk/launcher/Bridge;->saveWall(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 335
    :cond_5e
    const-string v0, "delLockWall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    move-object/from16 v22, v7

    const/4 v7, 0x0

    if-eqz v0, :cond_5f

    .line 336
    const-string v0, "lockwall"

    invoke-direct {v1, v0, v7}, Lid/desk/launcher/Bridge;->clearWall(Ljava/lang/String;Ljava/io/File;)V

    .line 337
    return-object v5

    .line 339
    :cond_5f
    const-string v0, "lockPass"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 340
    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 341
    .local v0, "salt":[B
    new-instance v4, Ljava/security/SecureRandom;

    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v4, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 342
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "lock"

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 343
    const/4 v6, 0x2

    invoke-static {v0, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    const-string v7, "salt"

    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    .line 344
    const-string v6, "p"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lid/desk/launcher/Bridge;->hashPass(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v6

    const-string v7, "hash"

    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 345
    return-object v5

    .line 347
    .end local v0    # "salt":[B
    :cond_60
    const-string v0, "lockVerify"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v7, ""

    if-eqz v0, :cond_62

    .line 348
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v4, "lock"

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 349
    .local v0, "lp":Landroid/content/SharedPreferences;
    const-string v4, "salt"

    const/4 v6, 0x0

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 350
    .local v4, "salt":Ljava/lang/String;
    if-nez v4, :cond_61

    return-object v5

    .line 351
    :cond_61
    const-string v5, "p"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v4, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    invoke-static {v5, v6}, Lid/desk/launcher/Bridge;->hashPass(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v5

    .line 352
    const-string v6, "hash"

    invoke-interface {v0, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 351
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    return-object v5

    .line 354
    .end local v0    # "lp":Landroid/content/SharedPreferences;
    .end local v4    # "salt":Ljava/lang/String;
    :cond_62
    const-string v0, "delWall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    .line 355
    const-string v0, "wall"

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4}, Lid/desk/launcher/Bridge;->clearWall(Ljava/lang/String;Ljava/io/File;)V

    .line 356
    return-object v5

    .line 358
    :cond_63
    const-string v0, "avatar"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->saveAvatar(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 359
    :cond_64
    const-string v0, "ctlGet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 360
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 361
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v5, "desk"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "ctl_on"

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v0, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 362
    const-string v4, "port"

    invoke-static {}, Lid/desk/launcher/DeskCtl;->port()I

    move-result v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 363
    return-object v0

    .line 365
    .end local v0    # "o":Lorg/json/JSONObject;
    :cond_65
    const-string v0, "ctlSet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 366
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 367
    .local v0, "on":Z
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "desk"

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "ctl_on"

    invoke-interface {v4, v6, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 368
    if-eqz v0, :cond_66

    invoke-virtual/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ctlStart()V

    goto :goto_11

    :cond_66
    invoke-virtual/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ctlStop()V

    .line 369
    :goto_11
    return-object v5

    .line 371
    .end local v0    # "on":Z
    :cond_67
    const-string v0, "termBg"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->saveTermBg(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 372
    :cond_68
    const-string v0, "delTermBg"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 373
    new-instance v0, Ljava/io/File;

    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v6, "termbg.jpg"

    invoke-direct {v0, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 374
    return-object v5

    .line 376
    :cond_69
    const-string v0, "delAvatar"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 377
    new-instance v0, Ljava/io/File;

    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v6, "avatar.png"

    invoke-direct {v0, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 378
    return-object v5

    .line 380
    :cond_6a
    const-string v0, "launch"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    .line 381
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x40

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_6d

    .line 382
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->cloneInfo(Ljava/lang/String;)Landroid/content/pm/LauncherActivityInfo;

    move-result-object v0

    .line 383
    .local v0, "li":Landroid/content/pm/LauncherActivityInfo;
    if-eqz v0, :cond_6c

    .line 384
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v7, "launcherapps"

    invoke-virtual {v4, v7}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/LauncherApps;

    .line 385
    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v8}, Lid/desk/launcher/Bridge;->userOf(Ljava/lang/String;)Landroid/os/UserHandle;

    move-result-object v8

    .line 386
    iget-object v9, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v9}, Lid/desk/launcher/FloatWin;->freeformReady(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_6b

    iget-object v9, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "auto"

    invoke-static {v9, v6, v10}, Lid/desk/launcher/FloatWin;->options(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    goto :goto_12

    :cond_6b
    const/4 v6, 0x0

    .line 385
    :goto_12
    const/4 v9, 0x0

    invoke-virtual {v4, v7, v8, v9, v6}, Landroid/content/pm/LauncherApps;->startMainActivity(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    .line 387
    return-object v5

    .line 383
    :cond_6c
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Aplikasi tidak bisa dibuka"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 389
    .end local v0    # "li":Landroid/content/pm/LauncherActivityInfo;
    :cond_6d
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/FloatWin;->freeformReady(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6e

    .line 390
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "auto"

    invoke-static {v0, v4, v6}, Lid/desk/launcher/FloatWin;->open(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    return-object v5

    .line 393
    :cond_6e
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v4, Lid/desk/launcher/Bridge$5;

    invoke-direct {v4, v1}, Lid/desk/launcher/Bridge$5;-><init>(Lid/desk/launcher/Bridge;)V

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 399
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 400
    .local v0, "i":Landroid/content/Intent;
    if-eqz v0, :cond_6f

    .line 401
    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 402
    return-object v5

    .line 400
    :cond_6f
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Aplikasi tidak bisa dibuka"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 404
    .end local v0    # "i":Landroid/content/Intent;
    :cond_70
    const-string v0, "forceStop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_73

    .line 405
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->svc()Lid/desk/launcher/NotifAccess;

    move-result-object v0

    .line 406
    .local v0, "n":Lid/desk/launcher/NotifAccess;
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 407
    .local v4, "pkg":Ljava/lang/String;
    if-nez v0, :cond_71

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->a11yMiss()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 408
    :cond_71
    iget-object v5, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v5}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_72

    const-string v5, "diri"

    return-object v5

    .line 409
    :cond_72
    new-instance v5, Landroid/content/Intent;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const-string v7, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v5, v7, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {v1, v5}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 410
    invoke-virtual {v3, v11, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lid/desk/launcher/NotifAccess;->forceStop(Ljava/lang/String;)V

    .line 411
    return-object v8

    .line 413
    .end local v0    # "n":Lid/desk/launcher/NotifAccess;
    .end local v4    # "pkg":Ljava/lang/String;
    :cond_73
    const-string v0, "appInfo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 414
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x40

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_75

    .line 415
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->cloneInfo(Ljava/lang/String;)Landroid/content/pm/LauncherActivityInfo;

    move-result-object v0

    .line 416
    .local v0, "li":Landroid/content/pm/LauncherActivityInfo;
    if-eqz v0, :cond_74

    .line 417
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v7, "launcherapps"

    invoke-virtual {v4, v7}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/LauncherApps;

    .line 418
    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Lid/desk/launcher/Bridge;->userOf(Ljava/lang/String;)Landroid/os/UserHandle;

    move-result-object v6

    const/4 v8, 0x0

    invoke-virtual {v4, v7, v6, v8, v8}, Landroid/content/pm/LauncherApps;->startAppDetailsActivity(Landroid/content/ComponentName;Landroid/os/UserHandle;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    .line 419
    return-object v5

    .line 416
    :cond_74
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Aplikasi tidak bisa dibuka"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 421
    .end local v0    # "li":Landroid/content/pm/LauncherActivityInfo;
    :cond_75
    new-instance v0, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 422
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v6, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 421
    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 423
    return-object v5

    .line 425
    :cond_76
    const-string v0, "httpJson"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 426
    new-instance v0, Ljava/net/URL;

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 427
    .local v4, "u":Ljava/net/URL;
    invoke-virtual {v4}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v5

    .line 428
    .local v5, "h":Ljava/lang/String;
    const-string v0, "https"

    invoke-virtual {v4}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    const-string v0, "api.open-meteo.com"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77

    const-string v0, "geocoding-api.open-meteo.com"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 430
    :cond_77
    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/net/HttpURLConnection;

    .line 431
    .local v6, "c":Ljava/net/HttpURLConnection;
    const/16 v0, 0x1f40

    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 432
    invoke-virtual {v6, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 434
    :try_start_4
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v7, 0xc8

    if-ne v0, v7, :cond_79

    .line 435
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    move-object v7, v0

    .line 436
    .local v7, "in":Ljava/io/InputStream;
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v8, v0

    .line 437
    .local v8, "bo":Ljava/io/ByteArrayOutputStream;
    const/16 v0, 0x1000

    new-array v0, v0, [B
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object v9, v0

    .line 439
    .local v9, "buf":[B
    :goto_13
    :try_start_5
    invoke-virtual {v7, v9}, Ljava/io/InputStream;->read([B)I

    move-result v0

    move v10, v0

    .local v10, "n":I
    if-lez v0, :cond_78

    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    const v11, 0x493e0

    if-ge v0, v11, :cond_78

    const/4 v11, 0x0

    invoke-virtual {v8, v9, v11, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_13

    :cond_78
    :try_start_6
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 440
    const-string v0, "UTF-8"

    invoke-virtual {v8, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 441
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 440
    return-object v0

    .line 439
    .end local v10    # "n":I
    :catchall_1
    move-exception v0

    :try_start_7
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .end local v4    # "u":Ljava/net/URL;
    .end local v5    # "h":Ljava/lang/String;
    .end local v6    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "m":Ljava/lang/String;
    .end local p2    # "a":Lorg/json/JSONObject;
    throw v0

    .line 434
    .end local v7    # "in":Ljava/io/InputStream;
    .end local v8    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "buf":[B
    .restart local v4    # "u":Ljava/net/URL;
    .restart local v5    # "h":Ljava/lang/String;
    .restart local v6    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "m":Ljava/lang/String;
    .restart local p2    # "a":Lorg/json/JSONObject;
    :cond_79
    new-instance v0, Ljava/lang/Exception;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "HTTP "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .end local v4    # "u":Ljava/net/URL;
    .end local v5    # "h":Ljava/lang/String;
    .end local v6    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "m":Ljava/lang/String;
    .end local p2    # "a":Lorg/json/JSONObject;
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 441
    .restart local v4    # "u":Ljava/net/URL;
    .restart local v5    # "h":Ljava/lang/String;
    .restart local v6    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "m":Ljava/lang/String;
    .restart local p2    # "a":Lorg/json/JSONObject;
    :catchall_2
    move-exception v0

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0

    .line 429
    .end local v6    # "c":Ljava/net/HttpURLConnection;
    :cond_7a
    new-instance v0, Ljava/lang/Exception;

    const-string v6, "alamat tidak diizinkan"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 443
    .end local v4    # "u":Ljava/net/URL;
    .end local v5    # "h":Ljava/lang/String;
    :cond_7b
    const-string v0, "ocChat"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    const-string v0, "sid"

    invoke-virtual {v3, v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "text"

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v0, v4}, Lid/desk/launcher/Bridge;->ocChat(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 444
    :cond_7c
    const-string v0, "usageOk"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 445
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v4, "appops"

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 446
    .local v0, "ao":Landroid/app/AppOpsManager;
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v4

    iget-object v5, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v5}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "android:get_usage_stats"

    invoke-virtual {v0, v6, v4, v5}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v4

    if-nez v4, :cond_7d

    const/4 v4, 0x1

    goto :goto_14

    :cond_7d
    const/4 v4, 0x0

    :goto_14
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    return-object v4

    .line 449
    .end local v0    # "ao":Landroid/app/AppOpsManager;
    :cond_7e
    const-string v0, "openUsage"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    .line 450
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 451
    return-object v5

    .line 453
    :cond_7f
    const-string v0, "recent"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_80

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->recent()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    .line 454
    :cond_80
    const-string v0, "checkUpdate"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->checkUpdate()V

    return-object v5

    .line 455
    :cond_81
    const-string v0, "updList"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/Updater;->listAll(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 456
    :cond_82
    const-string v0, "updInfo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    .line 457
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 458
    .local v0, "o":Lorg/json/JSONObject;
    const-string v4, "tag"

    sget-object v5, Lid/desk/launcher/Updater;->foundTag:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "notes"

    sget-object v5, Lid/desk/launcher/Updater;->foundNotes:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "apk"

    sget-object v5, Lid/desk/launcher/Updater;->foundApk:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 459
    return-object v0

    .line 461
    .end local v0    # "o":Lorg/json/JSONObject;
    :cond_83
    const-string v0, "updInstall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 462
    const-string v0, "tag"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "tg":Ljava/lang/String;
    const-string v4, "apk"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 463
    .local v4, "ap":Ljava/lang/String;
    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v7, Lid/desk/launcher/Bridge$6;

    invoke-direct {v7, v1, v0, v4}, Lid/desk/launcher/Bridge$6;-><init>(Lid/desk/launcher/Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 464
    return-object v5

    .line 466
    .end local v0    # "tg":Ljava/lang/String;
    .end local v4    # "ap":Ljava/lang/String;
    :cond_84
    const-string v0, "uninstall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_85

    .line 467
    new-instance v0, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v6, "android.intent.action.DELETE"

    invoke-direct {v0, v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 468
    return-object v5

    .line 470
    :cond_85
    const-string v0, "wifiPanel"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_87

    .line 471
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v0, v4, :cond_86

    .line 473
    :try_start_8
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.panel.action.INTERNET_CONNECTIVITY"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 474
    .local v0, "i":Landroid/content/Intent;
    const/high16 v4, 0x10000000

    invoke-virtual {v0, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 475
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4, v0}, Lid/desk/launcher/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3

    .line 476
    return-object v8

    .line 477
    .end local v0    # "i":Landroid/content/Intent;
    :catch_3
    move-exception v0

    .line 479
    :cond_86
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.WIFI_SETTINGS"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 480
    return-object v8

    .line 482
    :cond_87
    const-string v0, "settings"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_95

    .line 483
    const-string v0, "page"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 484
    .local v0, "p":Ljava/lang/String;
    const-string v4, "wifi"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_88

    const-string v4, "android.settings.WIFI_SETTINGS"

    goto/16 :goto_15

    .line 485
    :cond_88
    const-string v4, "bluetooth"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_89

    const-string v4, "android.settings.BLUETOOTH_SETTINGS"

    goto/16 :goto_15

    .line 486
    :cond_89
    const-string v4, "display"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8a

    const-string v4, "android.settings.DISPLAY_SETTINGS"

    goto/16 :goto_15

    .line 487
    :cond_8a
    const-string v4, "sound"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8b

    const-string v4, "android.settings.SOUND_SETTINGS"

    goto/16 :goto_15

    .line 488
    :cond_8b
    const-string v4, "airplane"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8c

    const-string v4, "android.settings.AIRPLANE_MODE_SETTINGS"

    goto :goto_15

    .line 489
    :cond_8c
    const-string v4, "home"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8d

    const-string v4, "android.settings.HOME_SETTINGS"

    goto :goto_15

    .line 490
    :cond_8d
    const-string v4, "internet"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8e

    const-string v4, "android.settings.WIRELESS_SETTINGS"

    goto :goto_15

    .line 491
    :cond_8e
    const-string v4, "access"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8f

    const-string v4, "android.settings.ACCESSIBILITY_SETTINGS"

    goto :goto_15

    .line 492
    :cond_8f
    const-string v4, "apps"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_90

    const-string v4, "android.settings.APPLICATION_SETTINGS"

    goto :goto_15

    .line 493
    :cond_90
    const-string v4, "account"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_91

    const-string v4, "android.settings.SYNC_SETTINGS"

    goto :goto_15

    .line 494
    :cond_91
    const-string v4, "date"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_92

    const-string v4, "android.settings.DATE_SETTINGS"

    goto :goto_15

    .line 495
    :cond_92
    const-string v4, "privacy"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_93

    const-string v4, "android.settings.PRIVACY_SETTINGS"

    goto :goto_15

    .line 496
    :cond_93
    const-string v4, "about"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_94

    const-string v4, "android.settings.DEVICE_INFO_SETTINGS"

    goto :goto_15

    .line 497
    :cond_94
    const-string v4, "android.settings.SETTINGS"

    :goto_15
    nop

    .line 498
    .local v4, "action":Ljava/lang/String;
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v6}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 499
    return-object v5

    .line 501
    .end local v0    # "p":Ljava/lang/String;
    .end local v4    # "action":Ljava/lang/String;
    :cond_95
    const-string v0, "micState"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_96

    .line 502
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 503
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->micGranted()Z

    move-result v4

    const-string v5, "granted"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 504
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->micAvailable()Z

    move-result v4

    const-string v5, "available"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 505
    return-object v0

    .line 507
    .end local v0    # "o":Lorg/json/JSONObject;
    :cond_96
    const-string v0, "micAsk"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_97

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->micAsk()V

    return-object v5

    .line 508
    :cond_97
    const-string v0, "micListen"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_98

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v4, "lang"

    const-string v6, "id-ID"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "offline"

    const/4 v7, 0x1

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/MainActivity;->micListen(Ljava/lang/String;Z)V

    return-object v5

    .line 509
    :cond_98
    const-string v0, "micStop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_99

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->micStop()V

    return-object v5

    .line 510
    :cond_99
    const-string v0, "status"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9a

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->status()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 511
    :cond_9a
    const-string v0, "volume"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 512
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0, v12}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 513
    .local v0, "am":Landroid/media/AudioManager;
    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    .line 514
    .local v4, "max":I
    const-string v6, "v"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    mul-int/2addr v6, v4

    int-to-float v6, v6

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-virtual {v0, v7, v6, v8}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 515
    return-object v5

    .line 517
    .end local v0    # "am":Landroid/media/AudioManager;
    .end local v4    # "max":I
    :cond_9b
    const-string v0, "keepOn"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 519
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v1, Lid/desk/launcher/Bridge;->keepAwake:Z

    .line 520
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v4, Lid/desk/launcher/Bridge$7;

    invoke-direct {v4, v1}, Lid/desk/launcher/Bridge$7;-><init>(Lid/desk/launcher/Bridge;)V

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 526
    return-object v5

    .line 528
    :cond_9c
    const-string v0, "dim"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    .line 530
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 531
    .local v0, "on":Z
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v6, Lid/desk/launcher/Bridge$8;

    invoke-direct {v6, v1, v0}, Lid/desk/launcher/Bridge$8;-><init>(Lid/desk/launcher/Bridge;Z)V

    invoke-virtual {v4, v6}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 546
    return-object v5

    .line 548
    .end local v0    # "on":Z
    :cond_9d
    const-string v0, "termFocus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9e

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->termKeyboard(Z)V

    return-object v5

    .line 549
    :cond_9e
    const-string v0, "termIme"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9f

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/MainActivity;->termIme(Z)V

    return-object v5

    .line 550
    :cond_9f
    const-string v0, "clipSet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12b

    const-string v0, "clipGet"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a0

    move-object v13, v1

    move-object v1, v2

    const/4 v14, 0x0

    goto/16 :goto_40

    .line 565
    :cond_a0
    const-string v0, "kaliState"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a1

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->guiState()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 566
    :cond_a1
    const-string v0, "ocSetup"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->ocSetup()V

    return-object v5

    .line 567
    :cond_a2
    const-string v0, "ocUpload"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a6

    .line 568
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 569
    .local v4, "src":Ljava/io/File;
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0, v4}, Lid/desk/launcher/Term;->aiUpload(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    .line 570
    .local v5, "kp":Ljava/lang/String;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v6, v0

    .line 571
    .local v6, "o":Lorg/json/JSONObject;
    invoke-virtual {v6, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 572
    const-string v0, "size"

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v6, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 574
    const-string v7, ""

    .line 575
    .local v7, "text":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/32 v10, 0x40000

    cmp-long v0, v8, v10

    if-gtz v0, :cond_a5

    .line 577
    :try_start_9
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v8

    long-to-int v0, v8

    new-array v0, v0, [B

    .line 578
    .local v0, "bb":[B
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 579
    .local v8, "fi":Ljava/io/FileInputStream;
    const/4 v9, 0x0

    .line 580
    .local v9, "off":I
    :goto_16
    array-length v10, v0

    if-ge v9, v10, :cond_a3

    array-length v10, v0

    sub-int/2addr v10, v9

    invoke-virtual {v8, v0, v9, v10}, Ljava/io/FileInputStream;->read([BII)I

    move-result v10

    move v11, v10

    .local v11, "n":I
    if-lez v10, :cond_a3

    add-int/2addr v9, v11

    goto :goto_16

    .line 581
    .end local v11    # "n":I
    :cond_a3
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V

    .line 582
    new-instance v10, Ljava/lang/String;

    const-string v11, "UTF-8"

    const/4 v12, 0x0

    invoke-direct {v10, v0, v12, v9, v11}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 583
    .local v10, "s":Ljava/lang/String;
    invoke-virtual {v10, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    if-gez v11, :cond_a4

    const v11, 0xfffd

    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    if-gez v11, :cond_a4

    move-object v7, v10

    .line 584
    .end local v0    # "bb":[B
    .end local v8    # "fi":Ljava/io/FileInputStream;
    .end local v9    # "off":I
    .end local v10    # "s":Ljava/lang/String;
    :cond_a4
    :goto_17
    goto :goto_18

    :catch_4
    move-exception v0

    goto :goto_17

    .line 586
    :cond_a5
    :goto_18
    const-string v0, "text"

    invoke-virtual {v6, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 587
    return-object v6

    .line 589
    .end local v4    # "src":Ljava/io/File;
    .end local v5    # "kp":Ljava/lang/String;
    .end local v6    # "o":Lorg/json/JSONObject;
    .end local v7    # "text":Ljava/lang/String;
    :cond_a6
    const-string v0, "ocServe"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 590
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ocCandidatePorts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .local v4, "p":Ljava/lang/String;
    invoke-direct {v1, v4}, Lid/desk/launcher/Bridge;->ocProbe(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_a7

    return-object v4

    .end local v4    # "p":Ljava/lang/String;
    :cond_a7
    goto :goto_19

    .line 591
    :cond_a8
    const/4 v0, 0x0

    .line 592
    .local v0, "port":Ljava/lang/String;
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ocCandidatePorts()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_aa

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .local v5, "p":Ljava/lang/String;
    invoke-direct {v1, v5}, Lid/desk/launcher/Bridge;->ocProbe(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_a9

    move-object v0, v5

    goto :goto_1b

    .end local v5    # "p":Ljava/lang/String;
    :cond_a9
    goto :goto_1a

    .line 593
    :cond_aa
    :goto_1b
    if-eqz v0, :cond_ab

    .line 594
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v4, v4, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v4, v0}, Lid/desk/launcher/Term;->ocServe(Ljava/lang/String;)V

    .line 595
    return-object v0

    .line 593
    :cond_ab
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Tidak ada port kosong untuk server AI"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 597
    .end local v0    # "port":Ljava/lang/String;
    :cond_ac
    const-string v0, "ocStop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ad

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->ocStop()V

    return-object v5

    .line 598
    :cond_ad
    const-string v0, "ocModels"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ae

    .line 599
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ocEnsure()Ljava/lang/String;

    move-result-object v0

    const-string v4, "GET"

    const-string v5, "/api/model?location%5Bdirectory%5D=%2Froot"

    const/4 v6, 0x0

    invoke-direct {v1, v0, v4, v5, v6}, Lid/desk/launcher/Bridge;->ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 601
    :cond_ae
    const-string v0, "termState"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_af

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->state()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 602
    :cond_af
    const-string v0, "termInstall"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b0

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->install()V

    return-object v5

    .line 603
    :cond_b0
    const-string v0, "termStart"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b1

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v6, "cols"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "rows"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v0, v4, v6, v7}, Lid/desk/launcher/Term;->start(III)V

    return-object v5

    .line 604
    :cond_b1
    const-string v0, "termIn"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b2

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v6, "s"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lid/desk/launcher/Term;->input(ILjava/lang/String;)V

    return-object v5

    .line 605
    :cond_b2
    const-string v0, "termClose"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    const/4 v13, 0x1

    invoke-virtual {v3, v4, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v0, v4}, Lid/desk/launcher/Term;->close(I)V

    return-object v5

    .line 606
    :cond_b3
    const/4 v13, 0x1

    const-string v0, "termSize"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b4

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v3, v4, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v6, "cols"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "rows"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v0, v4, v6, v7}, Lid/desk/launcher/Term;->resize(III)V

    return-object v5

    .line 607
    :cond_b4
    const-string v0, "wallVideo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    .line 608
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 609
    .local v0, "p":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b5

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v4

    if-nez v4, :cond_b5

    return-object v14

    .line 610
    :cond_b5
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v5, "seq"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v0, v5}, Lid/desk/launcher/MainActivity;->setWall(Ljava/lang/String;I)V

    .line 611
    return-object v8

    .line 613
    .end local v0    # "p":Ljava/lang/String;
    :cond_b6
    const-string v0, "vizStart"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    .line 614
    iget-object v0, v1, Lid/desk/launcher/Bridge;->viz:Lid/desk/launcher/AudioViz;

    if-nez v0, :cond_b7

    new-instance v0, Lid/desk/launcher/AudioViz;

    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v5, v1, Lid/desk/launcher/Bridge;->web:Landroid/webkit/WebView;

    invoke-direct {v0, v4, v5}, Lid/desk/launcher/AudioViz;-><init>(Landroid/content/Context;Landroid/webkit/WebView;)V

    iput-object v0, v1, Lid/desk/launcher/Bridge;->viz:Lid/desk/launcher/AudioViz;

    .line 615
    :cond_b7
    iget-object v0, v1, Lid/desk/launcher/Bridge;->viz:Lid/desk/launcher/AudioViz;

    invoke-virtual {v0}, Lid/desk/launcher/AudioViz;->start()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 617
    :cond_b8
    const-string v0, "musicActive"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bb

    .line 620
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->mediaAccess()Z

    move-result v0

    if-eqz v0, :cond_b9

    sget-object v0, Lid/desk/launcher/MediaListener;->inst:Lid/desk/launcher/MediaListener;

    if-eqz v0, :cond_b9

    sget-boolean v0, Lid/desk/launcher/MediaListener;->playing:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 621
    :cond_b9
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0, v12}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 622
    .local v0, "am":Landroid/media/AudioManager;
    if-eqz v0, :cond_ba

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v4

    if-eqz v4, :cond_ba

    const/4 v4, 0x1

    goto :goto_1c

    :cond_ba
    const/4 v4, 0x0

    :goto_1c
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    return-object v4

    .line 624
    .end local v0    # "am":Landroid/media/AudioManager;
    :cond_bb
    const-string v0, "notifOpen"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_bd

    .line 625
    const-wide/16 v5, -0x1

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lid/desk/launcher/NotifAccess;->openNotif(J)Z

    move-result v0

    if-eqz v0, :cond_bc

    goto :goto_1d

    :cond_bc
    move-object v8, v14

    :goto_1d
    return-object v8

    .line 627
    :cond_bd
    const-string v0, "mediaInfo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c5

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MediaListener;->ensure(Landroid/content/Context;)V

    .line 628
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v4, v0

    .line 629
    .local v4, "o":Lorg/json/JSONObject;
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v5, 0x1

    invoke-direct {v0, v5}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object v5, v0

    .line 630
    .local v5, "done":Ljava/util/concurrent/CountDownLatch;
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v7, Lid/desk/launcher/Bridge$9;

    invoke-direct {v7, v1, v4, v5}, Lid/desk/launcher/Bridge$9;-><init>(Lid/desk/launcher/Bridge;Lorg/json/JSONObject;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v7}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 674
    :try_start_a
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0x4b0

    invoke-virtual {v5, v7, v8, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_5

    .line 675
    goto :goto_1e

    :catch_5
    move-exception v0

    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->interrupt()V

    .line 676
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_1e
    sget-object v0, Lid/desk/launcher/NotifAccess;->MEDIA:Lid/desk/launcher/NotifAccess$MediaSnap;

    .line 677
    .local v0, "snap":Lid/desk/launcher/NotifAccess$MediaSnap;
    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess$MediaSnap;->fresh()Z

    move-result v7

    if-eqz v7, :cond_c2

    .line 678
    const-string v7, "title"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_be

    iget-object v7, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->title:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_be

    const-string v7, "title"

    iget-object v8, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->title:Ljava/lang/String;

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 679
    :cond_be
    const-string v7, "artist"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_bf

    iget-object v7, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->artist:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_bf

    const-string v7, "artist"

    iget-object v8, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->artist:Ljava/lang/String;

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 680
    :cond_bf
    const-string v7, "album"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c0

    iget-object v7, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->album:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_c0

    const-string v7, "album"

    iget-object v8, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->album:Ljava/lang/String;

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 681
    :cond_c0
    const-string v7, "art"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c1

    iget-object v7, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->art:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_c1

    const-string v7, "art"

    iget-object v8, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->art:Ljava/lang/String;

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 682
    :cond_c1
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c2

    iget-object v7, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->pkg:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_c2

    iget-object v7, v0, Lid/desk/launcher/NotifAccess$MediaSnap;->pkg:Ljava/lang/String;

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 684
    :cond_c2
    const-string v6, "playing"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c4

    .line 685
    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v6, v12}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/media/AudioManager;

    .line 686
    .local v6, "am":Landroid/media/AudioManager;
    if-eqz v6, :cond_c3

    invoke-virtual {v6}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v7

    if-eqz v7, :cond_c3

    const/4 v7, 0x1

    goto :goto_1f

    :cond_c3
    const/4 v7, 0x0

    :goto_1f
    const-string v8, "playing"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 688
    .end local v6    # "am":Landroid/media/AudioManager;
    :cond_c4
    return-object v4

    .line 690
    .end local v0    # "snap":Lid/desk/launcher/NotifAccess$MediaSnap;
    .end local v4    # "o":Lorg/json/JSONObject;
    .end local v5    # "done":Ljava/util/concurrent/CountDownLatch;
    :cond_c5
    const-string v0, "mediaKey"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cc

    .line 691
    const-string v0, "key"

    invoke-virtual {v3, v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 692
    .local v0, "k":Ljava/lang/String;
    sget-object v4, Lid/desk/launcher/NotifAccess;->mediaToken:Landroid/media/session/MediaSession$Token;

    .line 693
    .local v4, "tok":Landroid/media/session/MediaSession$Token;
    if-eqz v4, :cond_c6

    .line 694
    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v7, Lid/desk/launcher/Bridge$10;

    invoke-direct {v7, v1, v4, v0}, Lid/desk/launcher/Bridge$10;-><init>(Lid/desk/launcher/Bridge;Landroid/media/session/MediaSession$Token;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 715
    return-object v5

    .line 717
    :cond_c6
    const/16 v6, 0x55

    .line 718
    .local v6, "code":I
    const-string v7, "next"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c7

    const/16 v6, 0x57

    goto :goto_20

    .line 719
    :cond_c7
    const-string v7, "prev"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c8

    const/16 v6, 0x58

    goto :goto_20

    .line 720
    :cond_c8
    const-string v7, "play"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c9

    const/16 v6, 0x7e

    goto :goto_20

    .line 721
    :cond_c9
    const-string v7, "pause"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ca

    const/16 v6, 0x7f

    goto :goto_20

    .line 722
    :cond_ca
    const-string v7, "stop"

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_cb

    const/16 v6, 0x56

    .line 723
    :cond_cb
    :goto_20
    iget-object v7, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v7, v12}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/AudioManager;

    .line 724
    .local v7, "am":Landroid/media/AudioManager;
    move/from16 v19, v6

    .line 725
    .local v19, "kc":I
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v21

    .line 726
    .local v21, "t":J
    new-instance v8, Landroid/view/KeyEvent;

    const/16 v18, 0x0

    const/16 v20, 0x0

    move-object v13, v8

    move-wide/from16 v14, v21

    move-wide/from16 v16, v21

    invoke-direct/range {v13 .. v20}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {v7, v8}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 727
    new-instance v15, Landroid/view/KeyEvent;

    const/4 v13, 0x1

    const/16 v16, 0x0

    move-object v8, v15

    move-wide/from16 v9, v21

    move-wide/from16 v11, v21

    move/from16 v14, v19

    move-object/from16 v17, v0

    move-object v0, v15

    .end local v0    # "k":Ljava/lang/String;
    .local v17, "k":Ljava/lang/String;
    move/from16 v15, v16

    invoke-direct/range {v8 .. v15}, Landroid/view/KeyEvent;-><init>(JJIII)V

    invoke-virtual {v7, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 728
    return-object v5

    .line 730
    .end local v4    # "tok":Landroid/media/session/MediaSession$Token;
    .end local v6    # "code":I
    .end local v7    # "am":Landroid/media/AudioManager;
    .end local v17    # "k":Ljava/lang/String;
    .end local v19    # "kc":I
    .end local v21    # "t":J
    :cond_cc
    const-string v0, "vizStop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ce

    iget-object v0, v1, Lid/desk/launcher/Bridge;->viz:Lid/desk/launcher/AudioViz;

    if-eqz v0, :cond_cd

    iget-object v0, v1, Lid/desk/launcher/Bridge;->viz:Lid/desk/launcher/AudioViz;

    invoke-virtual {v0}, Lid/desk/launcher/AudioViz;->stop()V

    :cond_cd
    return-object v5

    .line 731
    :cond_ce
    const-string v0, "mediaOn"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cf

    .line 732
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    const/4 v6, 0x1

    xor-int/2addr v4, v6

    iput-boolean v4, v0, Lid/desk/launcher/MainActivity;->letSleep:Z

    .line 733
    return-object v5

    .line 735
    :cond_cf
    const-string v0, "brightness"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 736
    const-string v0, "v"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v4, 0x64

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v4, 0x1

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 737
    .local v0, "pct":I
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v4}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v4

    .line 738
    .local v4, "sys":Z
    if-eqz v4, :cond_d0

    .line 740
    iget-object v5, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v5}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "screen_brightness_mode"

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 742
    iget-object v5, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v5}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "screen_brightness"

    invoke-static {v0}, Lid/desk/launcher/Brightness;->toRaw(I)I

    move-result v7

    invoke-static {v5, v6, v7}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 745
    :cond_d0
    if-eqz v4, :cond_d1

    const/high16 v5, -0x40800000    # -1.0f

    goto :goto_21

    :cond_d1
    const/4 v5, 0x5

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    .line 746
    .local v5, "v":F
    :goto_21
    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v7, Lid/desk/launcher/Bridge$11;

    invoke-direct {v7, v1, v5}, Lid/desk/launcher/Bridge$11;-><init>(Lid/desk/launcher/Bridge;F)V

    invoke-virtual {v6, v7}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 753
    if-eqz v4, :cond_d2

    move-object v7, v8

    goto :goto_22

    :cond_d2
    move-object/from16 v7, v22

    :goto_22
    return-object v7

    .line 755
    .end local v0    # "pct":I
    .end local v4    # "sys":Z
    .end local v5    # "v":F
    :cond_d3
    const-string v0, "askStorage"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 756
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v0, v4, :cond_d4

    .line 758
    :try_start_b
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    .line 759
    invoke-virtual {v7}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-direct {v0, v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 758
    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V
    :try_end_b
    .catch Landroid/content/ActivityNotFoundException; {:try_start_b .. :try_end_b} :catch_6

    goto :goto_23

    .line 760
    :catch_6
    move-exception v0

    .line 761
    .local v0, "e":Landroid/content/ActivityNotFoundException;
    new-instance v4, Landroid/content/Intent;

    const-string v6, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v4}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 762
    .end local v0    # "e":Landroid/content/ActivityNotFoundException;
    :goto_23
    goto :goto_24

    .line 764
    :cond_d4
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const/4 v4, 0x1

    new-array v6, v4, [Ljava/lang/String;

    const-string v7, "android.permission.WRITE_EXTERNAL_STORAGE"

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v0, v6, v4}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 766
    :goto_24
    return-object v5

    .line 768
    :cond_d5
    const-string v0, "roots"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d6

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->roots()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 769
    :cond_d6
    const-string v0, "list"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d7

    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lid/desk/launcher/Bridge;->list(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    .line 770
    :cond_d7
    const-string v0, "mkdir"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d9

    .line 771
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lid/desk/launcher/Bridge;->child(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 772
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_d8

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v4

    if-eqz v4, :cond_d8

    .line 773
    return-object v5

    .line 772
    :cond_d8
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Folder tidak bisa dibuat"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 775
    .end local v0    # "f":Ljava/io/File;
    :cond_d9
    const-string v0, "rename"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_db

    .line 776
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 777
    .restart local v0    # "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lid/desk/launcher/Bridge;->child(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 778
    .local v4, "to":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_da

    invoke-virtual {v0, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_da

    .line 779
    return-object v5

    .line 778
    :cond_da
    new-instance v5, Ljava/io/IOException;

    const-string v6, "Gagal mengganti nama"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 781
    .end local v0    # "f":Ljava/io/File;
    .end local v4    # "to":Ljava/io/File;
    :cond_db
    const-string v0, "paste"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_df

    .line 782
    const-string v0, "items"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 783
    .local v0, "src":Lorg/json/JSONArray;
    new-instance v4, Ljava/io/File;

    const-string v6, "dest"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 784
    .local v4, "dir":Ljava/io/File;
    const-string v6, "move"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    .line 785
    .local v6, "move":Z
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_25
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_de

    .line 786
    new-instance v8, Ljava/io/File;

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 787
    .local v8, "f":Ljava/io/File;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_dd

    .line 789
    if-eqz v6, :cond_dc

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_dc

    goto :goto_26

    .line 790
    :cond_dc
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Lid/desk/launcher/Bridge;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    invoke-static {v8, v9, v6}, Lid/desk/launcher/Bridge;->move(Ljava/io/File;Ljava/io/File;Z)V

    .line 785
    .end local v8    # "f":Ljava/io/File;
    :goto_26
    add-int/lit8 v7, v7, 0x1

    goto :goto_25

    .line 788
    .restart local v8    # "f":Ljava/io/File;
    :cond_dd
    new-instance v5, Ljava/io/IOException;

    const-string v9, "Folder tidak bisa ditempel ke dalam dirinya sendiri"

    invoke-direct {v5, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 792
    .end local v7    # "i":I
    .end local v8    # "f":Ljava/io/File;
    :cond_de
    return-object v5

    .line 794
    .end local v0    # "src":Lorg/json/JSONArray;
    .end local v4    # "dir":Ljava/io/File;
    .end local v6    # "move":Z
    :cond_df
    const-string v0, "trash"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e2

    .line 795
    const-string v0, "items"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 796
    .restart local v0    # "src":Lorg/json/JSONArray;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_27
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_e1

    .line 797
    new-instance v6, Ljava/io/File;

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 798
    .local v6, "f":Ljava/io/File;
    new-instance v7, Ljava/io/File;

    invoke-static {}, Lid/desk/launcher/Bridge;->trashDir()Ljava/io/File;

    move-result-object v8

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 799
    .local v7, "box":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-eqz v8, :cond_e0

    .line 801
    new-instance v8, Ljava/io/File;

    const-string v9, ".asal"

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lid/desk/launcher/Bridge;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 802
    new-instance v8, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v7, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v9, 0x1

    invoke-static {v6, v8, v9}, Lid/desk/launcher/Bridge;->move(Ljava/io/File;Ljava/io/File;Z)V

    .line 796
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "box":Ljava/io/File;
    add-int/lit8 v4, v4, 0x1

    goto :goto_27

    .line 799
    .restart local v6    # "f":Ljava/io/File;
    .restart local v7    # "box":Ljava/io/File;
    :cond_e0
    new-instance v5, Ljava/io/IOException;

    const-string v8, "Tempat Sampah tidak bisa dibuat"

    invoke-direct {v5, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 804
    .end local v4    # "i":I
    .end local v6    # "f":Ljava/io/File;
    .end local v7    # "box":Ljava/io/File;
    :cond_e1
    return-object v5

    .line 806
    .end local v0    # "src":Lorg/json/JSONArray;
    :cond_e2
    const-string v0, "kaliDelete"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e5

    .line 807
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/io/File;

    iget-object v6, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v6}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "kali"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 808
    .local v0, "base":Ljava/lang/String;
    const-string v4, "items"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 809
    .local v4, "src":Lorg/json/JSONArray;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_28
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_e4

    .line 810
    new-instance v7, Ljava/io/File;

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 811
    .local v7, "f":Ljava/io/File;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_e3

    .line 813
    invoke-static {v7}, Lid/desk/launcher/Bridge;->remove(Ljava/io/File;)V

    .line 809
    .end local v7    # "f":Ljava/io/File;
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 812
    .restart local v7    # "f":Ljava/io/File;
    :cond_e3
    new-instance v5, Ljava/io/IOException;

    const-string v8, "Bukan file Kali"

    invoke-direct {v5, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 815
    .end local v6    # "i":I
    .end local v7    # "f":Ljava/io/File;
    :cond_e4
    return-object v5

    .line 817
    .end local v0    # "base":Ljava/lang/String;
    .end local v4    # "src":Lorg/json/JSONArray;
    :cond_e5
    const-string v0, "trashList"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e9

    .line 818
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 819
    .local v0, "out":Lorg/json/JSONArray;
    invoke-static {}, Lid/desk/launcher/Bridge;->trashDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 820
    .local v4, "boxes":[Ljava/io/File;
    if-eqz v4, :cond_e8

    array-length v5, v4

    const/4 v6, 0x0

    :goto_29
    if-ge v6, v5, :cond_e8

    aget-object v7, v4, v6

    .line 821
    .local v7, "box":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    .line 822
    .local v8, "in":[Ljava/io/File;
    if-eqz v8, :cond_e7

    array-length v9, v8

    const/4 v10, 0x0

    :goto_2a
    if-ge v10, v9, :cond_e7

    aget-object v11, v8, v10

    .local v11, "f":Ljava/io/File;
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, ".asal"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_e6

    invoke-static {v11}, Lid/desk/launcher/Bridge;->entry(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v12

    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .end local v11    # "f":Ljava/io/File;
    :cond_e6
    add-int/lit8 v10, v10, 0x1

    goto :goto_2a

    .line 820
    .end local v7    # "box":Ljava/io/File;
    .end local v8    # "in":[Ljava/io/File;
    :cond_e7
    add-int/lit8 v6, v6, 0x1

    goto :goto_29

    .line 824
    :cond_e8
    return-object v0

    .line 826
    .end local v0    # "out":Lorg/json/JSONArray;
    .end local v4    # "boxes":[Ljava/io/File;
    :cond_e9
    const-string v0, "restore"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ec

    .line 827
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 828
    .local v0, "f":Ljava/io/File;
    invoke-static {v0}, Lid/desk/launcher/Bridge;->inTrash(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    .line 829
    .local v4, "box":Ljava/io/File;
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/io/File;

    const-string v8, ".asal"

    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lid/desk/launcher/Bridge;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 830
    .local v6, "old":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    .line 831
    .local v7, "parent":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_eb

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v8

    if-eqz v8, :cond_ea

    goto :goto_2b

    :cond_ea
    new-instance v5, Ljava/io/IOException;

    const-string v8, "Folder asal tidak bisa dibuat"

    invoke-direct {v5, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 832
    :cond_eb
    :goto_2b
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lid/desk/launcher/Bridge;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    const/4 v9, 0x1

    invoke-static {v0, v8, v9}, Lid/desk/launcher/Bridge;->move(Ljava/io/File;Ljava/io/File;Z)V

    .line 833
    invoke-static {v4}, Lid/desk/launcher/Bridge;->remove(Ljava/io/File;)V

    .line 834
    return-object v5

    .line 836
    .end local v0    # "f":Ljava/io/File;
    .end local v4    # "box":Ljava/io/File;
    .end local v6    # "old":Ljava/io/File;
    .end local v7    # "parent":Ljava/io/File;
    :cond_ec
    const-string v0, "purge"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ed

    .line 837
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lid/desk/launcher/Bridge;->inTrash(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/Bridge;->remove(Ljava/io/File;)V

    .line 838
    return-object v5

    .line 840
    :cond_ed
    const-string v0, "nrKeys"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_nrkeys

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/NrKeys;->read(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v4

    return-object v4

    :cond_nrkeys
    const-string v0, "readText"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ef

    .line 841
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 842
    .restart local v0    # "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0x100000

    cmp-long v4, v4, v6

    if-gtz v4, :cond_ee

    .line 843
    invoke-static {v0}, Lid/desk/launcher/Bridge;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 842
    :cond_ee
    new-instance v4, Ljava/io/IOException;

    const-string v5, "File lebih dari 1 MB"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 845
    .end local v0    # "f":Ljava/io/File;
    :cond_ef
    const-string v0, "writeText"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f0

    .line 846
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v4, "text"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lid/desk/launcher/Bridge;->write(Ljava/io/File;Ljava/lang/String;)V

    .line 847
    return-object v5

    .line 849
    :cond_f0
    const-string v0, "open"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f1

    .line 850
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 851
    .restart local v0    # "f":Ljava/io/File;
    new-instance v4, Landroid/content/Intent;

    const-string v6, "android.intent.action.VIEW"

    invoke-direct {v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 852
    .local v4, "i":Landroid/content/Intent;
    invoke-static {v0}, Lid/desk/launcher/FileShare;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 853
    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 854
    invoke-direct {v1, v4}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 855
    return-object v5

    .line 858
    .end local v0    # "f":Ljava/io/File;
    .end local v4    # "i":Landroid/content/Intent;
    const-string v0, "openWithPkg"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f1

    const-string v0, "pkg"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v7, "paths"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-string v6, "*/*"

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v13

    const/4 v12, 0x0

    :goto_owp
    if-ge v12, v13, :cond_owpdone

    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-nez v12, :cond_owpmime

    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_owpmime
    invoke-static {v15}, Lid/desk/launcher/FileShare;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v15

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_owp

    :cond_owpdone
    new-instance v15, Landroid/content/Intent;

    const/4 v14, 0x1

    if-ne v13, v14, :cond_owpmulti

    const-string v14, "android.intent.action.SEND"

    invoke-direct {v15, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v14, 0x0

    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/net/Uri;

    const-string v12, "android.intent.extra.STREAM"

    invoke-virtual {v15, v12, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :cond_owpsend

    :cond_owpmulti
    const-string v14, "android.intent.action.SEND_MULTIPLE"

    invoke-direct {v15, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v14, "android.intent.extra.STREAM"

    invoke-virtual {v15, v14, v4}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    :cond_owpsend
    invoke-virtual {v15, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v15, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v14, 0x1

    invoke-virtual {v15, v14}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_owp
    invoke-direct {v1, v15}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V
    :try_end_owp
    .catch Landroid/content/ActivityNotFoundException; {:try_start_owp .. :try_end_owp} :catch_owp

    return-object v5

    :catch_owp
    move-exception v14

    new-instance v12, Ljava/io/IOException;

    const-string v13, "Aplikasi ini tidak bisa membuka berkas ini"

    invoke-direct {v12, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v12

    :cond_f1
    const-string v0, "backupCreate"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f2

    .line 859
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v4, "title"

    const-string v5, "Tampilanku"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "profile"

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    const-string v6, "Cadangan_"

    invoke-static {v0, v4, v5, v6}, Lid/desk/launcher/Backup;->create(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 860
    .restart local v0    # "f":Ljava/io/File;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 861
    .local v4, "o":Lorg/json/JSONObject;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v11, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "size"

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 862
    return-object v4

    .line 864
    .end local v0    # "f":Ljava/io/File;
    .end local v4    # "o":Lorg/json/JSONObject;
    :cond_f2
    const-string v0, "backupList"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f3

    invoke-static {}, Lid/desk/launcher/Backup;->list()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    .line 865
    :cond_f3
    const-string v0, "backupInfo"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f4

    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lid/desk/launcher/Backup;->info(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 866
    :cond_f4
    const-string v0, "backupRestore"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f5

    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v4, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v4}, Lid/desk/launcher/Backup;->restore(Landroid/content/Context;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0

    .line 867
    :cond_f5
    const-string v0, "backupDelete"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f6

    .line 868
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lid/desk/launcher/Backup;->delete(Ljava/io/File;)V

    .line 869
    return-object v5

    .line 871
    :cond_f6
    const-string v0, "backupShare"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f8

    .line 872
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 873
    .restart local v0    # "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_f7

    invoke-static {v0}, Lid/desk/launcher/Backup;->manifestOf(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_f7

    .line 874
    new-instance v4, Landroid/content/Intent;

    const-string v6, "android.intent.action.SEND"

    invoke-direct {v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 875
    .local v4, "i":Landroid/content/Intent;
    const-string v6, "application/zip"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 876
    const-string v6, "android.intent.extra.STREAM"

    invoke-static {v0}, Lid/desk/launcher/FileShare;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 877
    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 878
    const-string v6, "Bagikan cadangan"

    invoke-static {v4, v6}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v6

    invoke-direct {v1, v6}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 879
    return-object v5

    .line 873
    .end local v4    # "i":Landroid/content/Intent;
    :cond_f7
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Berkas ini bukan cadangan Desktop Launcher"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 882
    .end local v0    # "f":Ljava/io/File;
    :cond_f8
    const-string v0, "bootReplay"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f9

    .line 883
    iget-object v0, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->replayBoot()V

    .line 884
    return-object v5

    .line 887
    :cond_f9
    const-string v0, "usageApps"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/high16 v24, 0x4024000000000000L    # 10.0

    move-object v15, v14

    if-eqz v0, :cond_102

    .line 888
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 889
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v4, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v7, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v5, v7}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x0

    invoke-virtual {v4, v7, v5}, Lid/desk/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v4

    .line 890
    .local v4, "bi":Landroid/content/Intent;
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 891
    .local v5, "bat":Lorg/json/JSONObject;
    if-eqz v4, :cond_fa

    .line 892
    const-string v7, "level"

    const/4 v8, -0x1

    invoke-virtual {v4, v7, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    .local v7, "level":I
    const-string v8, "scale"

    const/16 v9, 0x64

    invoke-virtual {v4, v8, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 893
    .local v8, "sc":I
    mul-int/lit8 v9, v7, 0x64

    div-int/2addr v9, v8

    const-string v10, "level"

    invoke-virtual {v5, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 894
    const-string v9, "temperature"

    const/4 v10, 0x0

    invoke-virtual {v4, v9, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v9

    int-to-double v13, v9

    div-double v13, v13, v24

    mul-double v13, v13, v24

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    long-to-double v12, v12

    div-double v12, v12, v24

    const-string v9, "temp"

    invoke-virtual {v5, v9, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 895
    const-string v9, "voltage"

    invoke-virtual {v4, v9, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v9

    const-string v12, "volt"

    invoke-virtual {v5, v12, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 896
    const-string v9, "health"

    invoke-virtual {v4, v9, v10}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v9

    const-string v10, "health"

    invoke-virtual {v5, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 898
    .end local v7    # "level":I
    .end local v8    # "sc":I
    :cond_fa
    const-string v7, "battery"

    invoke-virtual {v0, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 900
    iget-object v7, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v8, "usagestats"

    invoke-virtual {v7, v8}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/usage/UsageStatsManager;

    .line 901
    .local v7, "usm":Landroid/app/usage/UsageStatsManager;
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    .line 902
    .local v8, "cal":Ljava/util/Calendar;
    const/16 v9, 0xb

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Ljava/util/Calendar;->set(II)V

    const/16 v9, 0xc

    invoke-virtual {v8, v9, v10}, Ljava/util/Calendar;->set(II)V

    .line 903
    const/16 v9, 0xd

    invoke-virtual {v8, v9, v10}, Ljava/util/Calendar;->set(II)V

    const/16 v9, 0xe

    invoke-virtual {v8, v9, v10}, Ljava/util/Calendar;->set(II)V

    .line 904
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 905
    .local v9, "fg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    if-eqz v7, :cond_fc

    .line 906
    invoke-virtual {v8}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    const/4 v13, 0x0

    move-object v12, v7

    invoke-virtual/range {v12 .. v17}, Landroid/app/usage/UsageStatsManager;->queryUsageStats(IJJ)Ljava/util/List;

    move-result-object v10

    .line 907
    .local v10, "ul":Ljava/util/List;, "Ljava/util/List<Landroid/app/usage/UsageStats;>;"
    if-eqz v10, :cond_fc

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2c
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_fc

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/app/usage/UsageStats;

    .line 908
    .local v13, "u":Landroid/app/usage/UsageStats;
    invoke-virtual {v13}, Landroid/app/usage/UsageStats;->getPackageName()Ljava/lang/String;

    move-result-object v14

    .line 909
    .local v14, "p":Ljava/lang/String;
    invoke-interface {v9, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_fb

    invoke-interface {v9, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    goto :goto_2d

    :cond_fb
    const-wide/16 v15, 0x0

    :goto_2d
    invoke-virtual {v13}, Landroid/app/usage/UsageStats;->getTotalTimeInForeground()J

    move-result-wide v17

    add-long v15, v15, v17

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v9, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 910
    .end local v13    # "u":Landroid/app/usage/UsageStats;
    .end local v14    # "p":Ljava/lang/String;
    goto :goto_2c

    .line 912
    .end local v10    # "ul":Ljava/util/List;, "Ljava/util/List<Landroid/app/usage/UsageStats;>;"
    :cond_fc
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 913
    .local v10, "arr":Lorg/json/JSONArray;
    iget-object v12, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v12}, Lid/desk/launcher/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v12

    .line 914
    .local v12, "pm":Landroid/content/pm/PackageManager;
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2e
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_101

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/pm/ApplicationInfo;

    .line 915
    .local v14, "ai":Landroid/content/pm/ApplicationInfo;
    iget-object v15, v14, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v9, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_fd

    iget-object v15, v14, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v9, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    goto :goto_2f

    :cond_fd
    const-wide/16 v15, 0x0

    :goto_2f
    move-wide/from16 v17, v15

    .line 916
    .local v17, "ms":J
    iget v15, v14, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v15}, Landroid/net/TrafficStats;->getUidRxBytes(I)J

    move-result-wide v15

    move-object/from16 v19, v4

    .end local v4    # "bi":Landroid/content/Intent;
    .local v15, "rx":J
    .local v19, "bi":Landroid/content/Intent;
    iget v4, v14, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v4}, Landroid/net/TrafficStats;->getUidTxBytes(I)J

    move-result-wide v20

    .line 917
    .local v20, "tx":J
    const-wide/16 v22, 0x0

    cmp-long v4, v15, v22

    if-gez v4, :cond_fe

    const-wide/16 v15, 0x0

    :cond_fe
    move-object/from16 v27, v5

    move-wide v4, v15

    .end local v5    # "bat":Lorg/json/JSONObject;
    .end local v15    # "rx":J
    .local v4, "rx":J
    .local v27, "bat":Lorg/json/JSONObject;
    cmp-long v15, v20, v22

    if-gez v15, :cond_ff

    const-wide/16 v20, 0x0

    :cond_ff
    move-object v15, v7

    move-object/from16 v16, v8

    move-wide/from16 v7, v20

    .line 918
    .end local v8    # "cal":Ljava/util/Calendar;
    .end local v20    # "tx":J
    .local v7, "tx":J
    .local v15, "usm":Landroid/app/usage/UsageStatsManager;
    .local v16, "cal":Ljava/util/Calendar;
    move-wide/from16 v1, v17

    .end local v17    # "ms":J
    .local v1, "ms":J
    cmp-long v17, v1, v22

    if-gtz v17, :cond_100

    cmp-long v17, v4, v22

    if-gtz v17, :cond_100

    cmp-long v17, v7, v22

    if-gtz v17, :cond_100

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v7, v15

    move-object/from16 v8, v16

    move-object/from16 v4, v19

    move-object/from16 v5, v27

    goto :goto_2e

    .line 919
    :cond_100
    new-instance v17, Lorg/json/JSONObject;

    invoke-direct/range {v17 .. v17}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v18, v17

    .line 920
    .local v18, "x":Lorg/json/JSONObject;
    move-object/from16 v17, v9

    .end local v9    # "fg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .local v17, "fg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    iget-object v9, v14, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    move-object/from16 v20, v13

    move-object/from16 v13, v18

    .end local v18    # "x":Lorg/json/JSONObject;
    .local v13, "x":Lorg/json/JSONObject;
    invoke-virtual {v13, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v12, v14}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v11, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 921
    const-string v9, "ms"

    invoke-virtual {v13, v9, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v9, "rx"

    invoke-virtual {v13, v9, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v9, "tx"

    invoke-virtual {v13, v9, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 922
    invoke-virtual {v10, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 923
    .end local v1    # "ms":J
    .end local v4    # "rx":J
    .end local v7    # "tx":J
    .end local v13    # "x":Lorg/json/JSONObject;
    .end local v14    # "ai":Landroid/content/pm/ApplicationInfo;
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v7, v15

    move-object/from16 v8, v16

    move-object/from16 v9, v17

    move-object/from16 v4, v19

    move-object/from16 v13, v20

    move-object/from16 v5, v27

    goto/16 :goto_2e

    .line 924
    .end local v15    # "usm":Landroid/app/usage/UsageStatsManager;
    .end local v16    # "cal":Ljava/util/Calendar;
    .end local v17    # "fg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .end local v19    # "bi":Landroid/content/Intent;
    .end local v27    # "bat":Lorg/json/JSONObject;
    .local v4, "bi":Landroid/content/Intent;
    .restart local v5    # "bat":Lorg/json/JSONObject;
    .local v7, "usm":Landroid/app/usage/UsageStatsManager;
    .restart local v8    # "cal":Ljava/util/Calendar;
    .restart local v9    # "fg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    :cond_101
    const-string v1, "apps"

    invoke-virtual {v0, v1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 925
    return-object v0

    .line 927
    .end local v0    # "o":Lorg/json/JSONObject;
    .end local v4    # "bi":Landroid/content/Intent;
    .end local v5    # "bat":Lorg/json/JSONObject;
    .end local v7    # "usm":Landroid/app/usage/UsageStatsManager;
    .end local v8    # "cal":Ljava/util/Calendar;
    .end local v9    # "fg":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Long;>;"
    .end local v10    # "arr":Lorg/json/JSONArray;
    .end local v12    # "pm":Landroid/content/pm/PackageManager;
    :cond_102
    const-string v0, "screenshot"

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    .line 928
    sget-object v2, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    .line 929
    .local v2, "na":Lid/desk/launcher/NotifAccess;
    if-nez v2, :cond_103

    return-object v22

    .line 930
    :cond_103
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-ge v0, v4, :cond_104

    const-string v0, "lama"

    return-object v0

    .line 931
    :cond_104
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v4, 0x1

    invoke-direct {v0, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    move-object v5, v0

    .line 932
    .local v5, "done":Ljava/util/concurrent/CountDownLatch;
    new-array v0, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v7, v0, v4

    move-object v6, v0

    .line 933
    .local v6, "out":[Ljava/lang/String;
    invoke-virtual {v2}, Lid/desk/launcher/NotifAccess;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v7, Lid/desk/launcher/Bridge$12;

    move-object/from16 v13, p0

    invoke-direct {v7, v13, v6, v5}, Lid/desk/launcher/Bridge$12;-><init>(Lid/desk/launcher/Bridge;[Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v2, v4, v0, v7}, Lid/desk/launcher/NotifAccess;->takeScreenshot(ILjava/util/concurrent/Executor;Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;)V

    .line 957
    :try_start_c
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v7, 0x8

    invoke-virtual {v5, v7, v8, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_c} :catch_7

    goto :goto_30

    :catch_7
    move-exception v0

    .line 958
    :goto_30
    const/4 v4, 0x0

    aget-object v0, v6, v4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_105

    move-object v14, v15

    goto :goto_31

    :cond_105
    aget-object v14, v6, v4

    :goto_31
    return-object v14

    .line 960
    .end local v2    # "na":Lid/desk/launcher/NotifAccess;
    .end local v5    # "done":Ljava/util/concurrent/CountDownLatch;
    .end local v6    # "out":[Ljava/lang/String;
    :cond_106
    move-object/from16 v13, p0

    const-string v0, "record"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_109

    .line 961
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_108

    .line 962
    sget-boolean v0, Lid/desk/launcher/ScreenRec;->running:Z

    if-eqz v0, :cond_107

    const-string v0, "jalan"

    return-object v0

    .line 963
    :cond_107
    iget-object v4, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v0, "orient"

    const-string v2, "auto"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v0, "stop"

    const-string v2, "button"

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v0, "shake"

    const/4 v2, 0x5

    invoke-virtual {v3, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    const-string v0, "none"

    invoke-virtual {v3, v12, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual/range {v4 .. v9}, Lid/desk/launcher/MainActivity;->askRecord(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 964
    const-string v0, "minta"

    return-object v0

    .line 966
    :cond_108
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/ScreenRec;->stop(Landroid/content/Context;)V

    .line 967
    const-string v0, "stop"

    return-object v0

    .line 969
    :cond_109
    const-string v0, "phoneAsk"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10a

    .line 970
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "android.permission.READ_PHONE_STATE"

    const/4 v6, 0x0

    aput-object v4, v2, v6

    const-string v4, "android.permission.READ_CALL_LOG"

    const/4 v6, 0x1

    aput-object v4, v2, v6

    const-string v4, "android.permission.ANSWER_PHONE_CALLS"

    const/4 v9, 0x2

    aput-object v4, v2, v9

    const/16 v4, 0xb

    invoke-virtual {v0, v2, v4}, Lid/desk/launcher/MainActivity;->askPerms([Ljava/lang/String;I)V

    .line 971
    return-object v5

    .line 973
    :cond_10a
    const/4 v9, 0x2

    const-string v0, "smsAsk"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10b

    .line 974
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-array v2, v9, [Ljava/lang/String;

    const-string v4, "android.permission.READ_SMS"

    const/4 v6, 0x0

    aput-object v4, v2, v6

    const-string v4, "android.permission.SEND_SMS"

    const/4 v6, 0x1

    aput-object v4, v2, v6

    const/16 v4, 0xc

    invoke-virtual {v0, v2, v4}, Lid/desk/launcher/MainActivity;->askPerms([Ljava/lang/String;I)V

    .line 975
    return-object v5

    .line 977
    :cond_10b
    const-string v0, "callAnswer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_128

    const-string v0, "callEnd"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10c

    goto/16 :goto_3e

    .line 985
    :cond_10c
    const-string v0, "openDialer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10d

    .line 986
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.DIAL"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    .line 987
    .local v2, "di":Landroid/content/Intent;
    const/high16 v0, 0x10000000

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 988
    :try_start_d
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8

    return-object v5

    :catch_8
    move-exception v0

    const/4 v4, 0x0

    .local v0, "e":Ljava/lang/Exception;
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    return-object v4

    .line 990
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "di":Landroid/content/Intent;
    :cond_10d
    const-string v0, "smsList"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10f

    .line 991
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "android.permission.READ_SMS"

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_10e

    .line 992
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->smsThreads()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    .line 991
    :cond_10e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "izin SMS"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 994
    :cond_10f
    const-string v0, "smsThread"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_111

    .line 995
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "android.permission.READ_SMS"

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_110

    .line 996
    const-string v0, "address"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v13, v0}, Lid/desk/launcher/Bridge;->smsThread(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0

    .line 995
    :cond_110
    new-instance v0, Ljava/io/IOException;

    const-string v2, "izin SMS"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 998
    :cond_111
    const-string v0, "smsSend"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_115

    .line 999
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "android.permission.SEND_SMS"

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_114

    .line 1000
    const-string v0, "to"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "to":Ljava/lang/String;
    const-string v2, "s"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1001
    .local v2, "s":Ljava/lang/String;
    if-eqz v0, :cond_113

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_113

    .line 1002
    if-eqz v2, :cond_112

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_112

    .line 1003
    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    move-result-object v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object v7, v0

    move-object v9, v2

    invoke-virtual/range {v6 .. v11}, Landroid/telephony/SmsManager;->sendTextMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    .line 1004
    return-object v5

    .line 1002
    :cond_112
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Pesan kosong"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 1001
    :cond_113
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Nomor tujuan kosong"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 999
    .end local v0    # "to":Ljava/lang/String;
    .end local v2    # "s":Ljava/lang/String;
    :cond_114
    new-instance v0, Ljava/io/IOException;

    const-string v2, "izinkan SMS dulu"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1006
    :cond_115
    const-string v0, "smsDelete"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_118

    .line 1007
    const-string v0, "addresses"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 1008
    .local v2, "arr":Lorg/json/JSONArray;
    if-eqz v2, :cond_117

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-eqz v0, :cond_117

    .line 1009
    const/4 v0, 0x0

    .line 1011
    .local v0, "total":I
    const/4 v4, 0x0

    move/from16 v28, v4

    move v4, v0

    move/from16 v0, v28

    .local v0, "i":I
    .local v4, "total":I
    :goto_32
    :try_start_e
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v0, v5, :cond_116

    .line 1012
    iget-object v5, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v5}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v6, "content://sms"

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const-string v7, "address=?"

    const/4 v8, 0x1

    new-array v9, v8, [Ljava/lang/String;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v10, 0x0

    aput-object v8, v9, v10

    invoke-virtual {v5, v6, v7, v9}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5
    :try_end_e
    .catch Ljava/lang/SecurityException; {:try_start_e .. :try_end_e} :catch_9

    add-int/2addr v4, v5

    .line 1011
    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    .line 1016
    .end local v0    # "i":I
    :cond_116
    nop

    .line 1017
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 1014
    :catch_9
    move-exception v0

    .line 1015
    .local v0, "e":Ljava/lang/SecurityException;
    new-instance v5, Ljava/io/IOException;

    const-string v6, "Android hanya mengizinkan aplikasi Pesan bawaan menghapus SMS"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 1008
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v4    # "total":I
    :cond_117
    new-instance v0, Ljava/io/IOException;

    const-string v4, "Tidak ada yang dipilih"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1019
    .end local v2    # "arr":Lorg/json/JSONArray;
    :cond_118
    const-string v0, "perf"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11f

    .line 1020
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v2, v0

    .line 1021
    .local v2, "o":Lorg/json/JSONObject;
    invoke-static {}, Lid/desk/launcher/Bridge;->cpuTicks()[J

    move-result-object v4

    .line 1022
    .local v4, "cur":[J
    if-eqz v4, :cond_11b

    .line 1023
    iget-object v0, v13, Lid/desk/launcher/Bridge;->lastCpu:[J

    if-eqz v0, :cond_11a

    .line 1024
    const/4 v5, 0x0

    aget-wide v6, v4, v5

    iget-object v0, v13, Lid/desk/launcher/Bridge;->lastCpu:[J

    aget-wide v8, v0, v5

    sub-long/2addr v6, v8

    const/4 v5, 0x1

    .local v6, "idle":J
    aget-wide v8, v4, v5

    iget-object v0, v13, Lid/desk/launcher/Bridge;->lastCpu:[J

    aget-wide v10, v0, v5

    sub-long/2addr v8, v10

    .line 1025
    .local v8, "total":J
    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_119

    long-to-double v10, v6

    long-to-double v14, v8

    div-double/2addr v10, v14

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v14, v10

    const-wide/high16 v10, 0x4059000000000000L    # 100.0

    mul-double/2addr v14, v10

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v10

    const-wide/16 v14, 0x64

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    const-wide/16 v14, 0x0

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    goto :goto_33

    :cond_119
    const-wide/16 v10, 0x0

    :goto_33
    const-string v0, "cpu"

    invoke-virtual {v2, v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1026
    .end local v6    # "idle":J
    .end local v8    # "total":J
    const/4 v5, -0x1

    goto :goto_34

    :cond_11a
    const-string v0, "cpu"

    const/4 v5, -0x1

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1027
    :goto_34
    iput-object v4, v13, Lid/desk/launcher/Bridge;->lastCpu:[J

    goto :goto_35

    .line 1028
    :cond_11b
    const/4 v5, -0x1

    const-string v0, "cpu"

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1030
    :goto_35
    :try_start_f
    new-instance v0, Ljava/lang/String;

    const-string v5, "/proc/loadavg"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/String;

    invoke-static {v5, v7}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1031
    .local v0, "la":Ljava/lang/String;
    const-string v5, "load"

    const-string v6, "\\s+"

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    aget-object v6, v6, v7

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_a

    .line 1032
    nop

    .end local v0    # "la":Ljava/lang/String;
    goto :goto_36

    :catch_a
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v5, "load"

    const/4 v6, -0x1

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1033
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_36
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v5, "activity"

    invoke-virtual {v0, v5}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/app/ActivityManager;

    .line 1034
    .local v5, "am":Landroid/app/ActivityManager;
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    move-object v6, v0

    .line 1035
    .local v6, "mi":Landroid/app/ActivityManager$MemoryInfo;
    invoke-virtual {v5, v6}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1036
    iget-wide v7, v6, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    iget-wide v9, v6, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    sub-long/2addr v7, v9

    const-string v0, "ramUsed"

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "ramTotal"

    iget-wide v7, v6, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "ramLow"

    iget-boolean v7, v6, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1037
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const-string v7, "cores"

    invoke-virtual {v2, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1038
    const-string v0, "up"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1040
    :try_start_10
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1041
    .local v0, "sf":Landroid/os/StatFs;
    const-string v7, "diskTotal"

    invoke-virtual {v0}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v8

    invoke-virtual {v2, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "diskFree"

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v8

    invoke-virtual {v2, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1042
    new-instance v7, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1043
    .local v7, "se":Landroid/os/StatFs;
    const-string v8, "sdTotal"

    invoke-virtual {v7}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v9

    invoke-virtual {v2, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v8, "sdFree"

    invoke-virtual {v7}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v9

    invoke-virtual {v2, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_b

    .line 1044
    nop

    .end local v0    # "sf":Landroid/os/StatFs;
    .end local v7    # "se":Landroid/os/StatFs;
    goto :goto_37

    :catch_b
    move-exception v0

    .line 1045
    :goto_37
    invoke-static {}, Landroid/net/TrafficStats;->getTotalRxBytes()J

    move-result-wide v7

    .local v7, "rx":J
    invoke-static {}, Landroid/net/TrafficStats;->getTotalTxBytes()J

    move-result-wide v9

    .line 1046
    .local v9, "tx":J
    const-wide/16 v11, 0x0

    cmp-long v0, v7, v11

    if-gez v0, :cond_11c

    move-wide v14, v11

    goto :goto_38

    :cond_11c
    move-wide v14, v7

    :goto_38
    const-string v0, "netRx"

    invoke-virtual {v2, v0, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    cmp-long v0, v9, v11

    if-gez v0, :cond_11d

    goto :goto_39

    :cond_11d
    move-wide v11, v9

    :goto_39
    const-string v0, "netTx"

    invoke-virtual {v2, v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1047
    new-instance v0, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v0}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 1048
    .local v0, "dmi":Landroid/os/Debug$MemoryInfo;
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V

    .line 1049
    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v11

    int-to-long v11, v11

    const-wide/16 v14, 0x400

    mul-long/2addr v11, v14

    const-string v14, "pss"

    invoke-virtual {v2, v14, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1050
    iget-object v11, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v12, Landroid/content/IntentFilter;

    const-string v14, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v12, v14}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v14, 0x0

    invoke-virtual {v11, v14, v12}, Lid/desk/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v11

    .line 1051
    .local v11, "bi":Landroid/content/Intent;
    if-eqz v11, :cond_11e

    .line 1052
    const-string v12, "level"

    const/4 v14, -0x1

    invoke-virtual {v11, v12, v14}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v12

    const/16 v14, 0x64

    mul-int/2addr v12, v14

    const-string v15, "scale"

    invoke-virtual {v11, v15, v14}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v14

    const/4 v15, 0x1

    invoke-static {v15, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    div-int/2addr v12, v14

    const-string v14, "batLevel"

    invoke-virtual {v2, v14, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1053
    const-string v12, "temperature"

    const/4 v14, 0x0

    invoke-virtual {v11, v12, v14}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v12

    int-to-double v14, v12

    div-double v14, v14, v24

    mul-double v14, v14, v24

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v14

    long-to-double v14, v14

    div-double v14, v14, v24

    const-string v12, "batTemp"

    invoke-virtual {v2, v12, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1054
    const-string v12, "voltage"

    const/4 v14, 0x0

    invoke-virtual {v11, v12, v14}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v12

    const-string v14, "batVolt"

    invoke-virtual {v2, v14, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1056
    :cond_11e
    return-object v2

    .line 1058
    .end local v0    # "dmi":Landroid/os/Debug$MemoryInfo;
    .end local v2    # "o":Lorg/json/JSONObject;
    .end local v4    # "cur":[J
    .end local v5    # "am":Landroid/app/ActivityManager;
    .end local v6    # "mi":Landroid/app/ActivityManager$MemoryInfo;
    .end local v7    # "rx":J
    .end local v9    # "tx":J
    .end local v11    # "bi":Landroid/content/Intent;
    :cond_11f
    const-string v0, "appAbout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_123

    .line 1059
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v2, v0

    .line 1060
    .restart local v2    # "o":Lorg/json/JSONObject;
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v4, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 1061
    .local v4, "pi":Landroid/content/pm/PackageInfo;
    const-string v0, "Desktop Launcher"

    invoke-virtual {v2, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1062
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1063
    iget-object v0, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_120

    move-object v0, v7

    goto :goto_3a

    :cond_120
    iget-object v0, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    :goto_3a
    const-string v5, "ver"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1064
    const-string v0, "code"

    iget v5, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1065
    const-string v0, "sdk"

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1066
    const-string v0, "android"

    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1067
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "model"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1068
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_121

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v7, v0, v5

    :cond_121
    const-string v0, "abi"

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1069
    const-string v5, ""

    .line 1071
    .local v5, "wv":Ljava/lang/String;
    :try_start_11
    invoke-static {}, Landroid/webkit/WebView;->getCurrentWebViewPackage()Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 1072
    .local v0, "wi":Landroid/content/pm/PackageInfo;
    if-eqz v0, :cond_122

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_c

    move-object v5, v6

    goto :goto_3b

    .line 1073
    .end local v0    # "wi":Landroid/content/pm/PackageInfo;
    :catch_c
    move-exception v0

    :cond_122
    :goto_3b
    nop

    .line 1074
    const-string v0, "webview"

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1075
    return-object v2

    .line 1077
    .end local v2    # "o":Lorg/json/JSONObject;
    .end local v4    # "pi":Landroid/content/pm/PackageInfo;
    .end local v5    # "wv":Ljava/lang/String;
    :cond_123
    const-string v0, "fileInfo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_125

    .line 1078
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    .line 1079
    .local v2, "f":Ljava/io/File;
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v4, v0

    .line 1080
    .local v4, "o":Lorg/json/JSONObject;
    const-string v0, "size"

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v4, v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1081
    const-string v0, "time"

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-virtual {v4, v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1082
    const-string v0, "dir"

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1083
    const-string v0, "canRead"

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v5

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1084
    const-string v0, "canWrite"

    invoke-virtual {v2}, Ljava/io/File;->canWrite()Z

    move-result v5

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1085
    const-string v0, "canExec"

    invoke-virtual {v2}, Ljava/io/File;->canExecute()Z

    move-result v5

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1087
    :try_start_12
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v0

    .line 1088
    .local v0, "st":Landroid/system/StructStat;
    const-string v5, "mode"

    iget v6, v0, Landroid/system/StructStat;->st_mode:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1089
    const-string v5, "uid"

    iget v6, v0, Landroid/system/StructStat;->st_uid:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1090
    const-string v5, "gid"

    iget v6, v0, Landroid/system/StructStat;->st_gid:I

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_d

    .line 1095
    nop

    .end local v0    # "st":Landroid/system/StructStat;
    goto :goto_3d

    .line 1091
    :catch_d
    move-exception v0

    .line 1092
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_124

    const/16 v5, 0x41ed

    goto :goto_3c

    :cond_124
    const v5, 0x81a4

    :goto_3c
    const-string v6, "mode"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1093
    const-string v5, "uid"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1094
    const-string v5, "gid"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1096
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_3d
    return-object v4

    .line 1098
    .end local v2    # "f":Ljava/io/File;
    .end local v4    # "o":Lorg/json/JSONObject;
    :cond_125
    const-string v0, "chmod"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_126

    .line 1099
    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "mode"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0, v2}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    .line 1100
    return-object v5

    .line 1102
    :cond_126
    const-string v0, "webWinDrop"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_127

    .line 1103
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "paths"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const-string v6, "x"

    const-wide/16 v7, 0x0

    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    double-to-float v6, v6

    const-string v7, "y"

    const-wide/16 v8, 0x0

    invoke-virtual {v3, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v7, v7

    invoke-virtual {v0, v2, v4, v6, v7}, Lid/desk/launcher/MainActivity;->webWinFileDrop(Ljava/lang/String;Lorg/json/JSONArray;FF)V

    .line 1104
    return-object v5

    .line 1106
    :cond_127
    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Perintah tidak dikenal: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 978
    :cond_128
    :goto_3e
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "android.permission.ANSWER_PHONE_CALLS"

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_129

    return-object v22

    .line 979
    :cond_129
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "telecom"

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/telecom/TelecomManager;

    .line 981
    .local v2, "tm":Landroid/telecom/TelecomManager;
    :try_start_13
    const-string v0, "callAnswer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12a

    invoke-virtual {v2}, Landroid/telecom/TelecomManager;->acceptRingingCall()V

    goto :goto_3f

    :cond_12a
    invoke-virtual {v2}, Landroid/telecom/TelecomManager;->endCall()Z
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_13} :catch_f
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_e

    .line 982
    :goto_3f
    return-object v8

    .line 983
    :catch_e
    move-exception v0

    .restart local v0    # "e":Ljava/lang/Exception;
    return-object v15

    .end local v0    # "e":Ljava/lang/Exception;
    :catch_f
    move-exception v0

    .local v0, "e":Ljava/lang/SecurityException;
    return-object v22

    .line 550
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v2    # "tm":Landroid/telecom/TelecomManager;
    :cond_12b
    move-object v13, v1

    move-object v1, v2

    const/4 v14, 0x0

    .line 551
    :goto_40
    iget-object v0, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "clipboard"

    invoke-virtual {v0, v2}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/ClipboardManager;

    .line 552
    .local v2, "cm":Landroid/content/ClipboardManager;
    const-string v0, "clipSet"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12c

    .line 553
    const-string v0, "s"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "terminal"

    invoke-static {v4, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 554
    return-object v5

    .line 556
    :cond_12c
    invoke-virtual {v2}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v4

    .line 559
    .local v4, "c":Landroid/content/ClipData;
    if-eqz v4, :cond_12d

    :try_start_14
    invoke-virtual {v4}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    if-eqz v0, :cond_12d

    invoke-virtual {v4}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v0

    if-eqz v0, :cond_12d

    .line 560
    invoke-virtual {v4}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object v0

    const-string v5, "android.content.extra.IS_SENSITIVE"

    invoke-virtual {v0, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_10

    if-eqz v0, :cond_12d

    return-object v7

    .line 561
    :catch_10
    move-exception v0

    :cond_12d
    nop

    .line 562
    if-eqz v4, :cond_12f

    invoke-virtual {v4}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    if-nez v0, :cond_12e

    goto :goto_41

    :cond_12e
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    iget-object v5, v13, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0, v5}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    move-object v14, v0

    :cond_12f
    :goto_41
    move-object v0, v14

    .line 563
    .local v0, "s":Ljava/lang/CharSequence;
    if-nez v0, :cond_130

    goto :goto_42

    :cond_130
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_42
    return-object v7

    .line 173
    .end local v0    # "s":Ljava/lang/CharSequence;
    .end local v2    # "cm":Landroid/content/ClipboardManager;
    .end local v4    # "c":Landroid/content/ClipData;
    :cond_131
    move-object v13, v1

    move-object v1, v2

    .line 174
    :goto_43
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->svc()Lid/desk/launcher/NotifAccess;

    move-result-object v0

    .line 175
    .local v0, "n":Lid/desk/launcher/NotifAccess;
    if-nez v0, :cond_132

    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->a11yMiss()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 176
    :cond_132
    const-string v2, "power"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_133

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess;->power()Z

    goto :goto_44

    :cond_133
    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess;->closeAll()V

    .line 177
    :goto_44
    return-object v8
.end method

.method private static hashPass(Ljava/lang/String;[B)Ljava/lang/String;
    .locals 4
    .param p0, "pass"    # Ljava/lang/String;
    .param p1, "salt"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1892
    new-instance v0, Ljavax/crypto/spec/PBEKeySpec;

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    const/16 v2, 0x4e20

    const/16 v3, 0x100

    invoke-direct {v0, v1, p1, v2, v3}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    .line 1893
    .local v0, "spec":Ljavax/crypto/spec/PBEKeySpec;
    const-string v1, "PBKDF2WithHmacSHA256"

    invoke-static {v1}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object v1

    invoke-interface {v1}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object v1

    .line 1894
    .local v1, "h":[B
    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private inKali(Ljava/io/File;)Ljava/io/File;
    .locals 12
    .param p1, "f"    # Ljava/io/File;

    .line 1669
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "kali"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .local v0, "base":Ljava/lang/String;
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 1670
    .local v1, "path":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    return-object p1

    .line 1671
    :cond_0
    new-instance v2, Ljava/util/LinkedList;

    .line 1672
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 1673
    .local v2, "parts":Ljava/util/LinkedList;, "Ljava/util/LinkedList<Ljava/lang/String;>;"
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1674
    .local v4, "cur":Ljava/io/File;
    const/4 v5, 0x0

    .line 1675
    .local v5, "hops":I
    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a

    .line 1676
    invoke-virtual {v2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1677
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_0

    .line 1678
    :cond_2
    const-string v7, ".."

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1679
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    goto :goto_0

    .line 1682
    :cond_3
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1683
    .local v7, "next":Ljava/io/File;
    invoke-static {v7}, Lid/desk/launcher/Bridge;->linkTarget(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    .line 1684
    .local v8, "to":Ljava/lang/String;
    if-nez v8, :cond_4

    move-object v4, v7

    goto :goto_0

    .line 1685
    :cond_4
    add-int/lit8 v5, v5, 0x1

    const/16 v9, 0x28

    if-le v5, v9, :cond_5

    return-object p1

    .line 1686
    :cond_5
    const-string v9, "/data/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v4, v9

    goto :goto_0

    .line 1687
    :cond_6
    const-string v9, "/sdcard"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9

    const-string v9, "/sdcard/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    goto :goto_1

    .line 1691
    :cond_7
    invoke-virtual {v8, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v4, v9

    .line 1692
    :cond_8
    invoke-virtual {v8, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v9}, Ljava/util/LinkedList;->addAll(ILjava/util/Collection;)Z

    .line 1693
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "next":Ljava/io/File;
    .end local v8    # "to":Ljava/lang/String;
    goto :goto_0

    .line 1688
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "next":Ljava/io/File;
    .restart local v8    # "to":Ljava/lang/String;
    :cond_9
    :goto_1
    new-instance v9, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v10

    const/4 v11, 0x7

    invoke-virtual {v8, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v9

    .line 1689
    goto/16 :goto_0

    .line 1694
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "next":Ljava/io/File;
    .end local v8    # "to":Ljava/lang/String;
    :cond_a
    return-object v4
.end method

.method private static inTrash(Ljava/io/File;)Ljava/io/File;
    .locals 3
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1785
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1786
    .local v0, "box":Ljava/io/File;
    if-eqz v0, :cond_0

    invoke-static {}, Lid/desk/launcher/Bridge;->trashDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1788
    return-object v0

    .line 1787
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Bukan isi Tempat Sampah"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static linkTarget(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .param p0, "f"    # Ljava/io/File;

    .line 1660
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/system/Os;->readlink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1661
    :catch_0
    move-exception v0

    .local v0, "e":Landroid/system/ErrnoException;
    const/4 v1, 0x0

    return-object v1
.end method

.method private list(Ljava/io/File;)Lorg/json/JSONArray;
    .locals 10
    .param p1, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1708
    invoke-direct {p0, p1}, Lid/desk/launcher/Bridge;->inKali(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    .line 1709
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1710
    .local v0, "files":[Ljava/io/File;
    if-eqz v0, :cond_2

    .line 1711
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1712
    .local v1, "out":Lorg/json/JSONArray;
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    .line 1713
    .local v4, "f":Ljava/io/File;
    invoke-static {v4}, Lid/desk/launcher/Bridge;->entry(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v5

    .line 1714
    .local v5, "o":Lorg/json/JSONObject;
    invoke-direct {p0, v4}, Lid/desk/launcher/Bridge;->inKali(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    .line 1715
    .local v6, "to":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 1716
    const-string v7, "to"

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1717
    const-string v7, "dir"

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1718
    const-string v7, "size"

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v5, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1720
    :cond_0
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1712
    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "o":Lorg/json/JSONObject;
    .end local v6    # "to":Ljava/io/File;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1722
    :cond_1
    return-object v1

    .line 1710
    .end local v1    # "out":Lorg/json/JSONArray;
    :cond_2
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Folder tidak bisa dibaca. Cek izin akses file."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private mediaAccess()Z
    .locals 5

    .line 1585
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-class v3, Lid/desk/launcher/MediaListener;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1586
    .local v1, "cn":Landroid/content/ComponentName;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1b

    const/4 v4, 0x1

    if-lt v2, v3, :cond_1

    .line 1587
    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v3, "notification"

    invoke-virtual {v2, v3}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 1588
    .local v2, "nm":Landroid/app/NotificationManager;
    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Landroid/app/NotificationManager;->isNotificationListenerAccessGranted(Landroid/content/ComponentName;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v0, v4

    :cond_0
    return v0

    .line 1590
    .end local v2    # "nm":Landroid/app/NotificationManager;
    :cond_1
    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v2}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "enabled_notification_listeners"

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1591
    .local v2, "s":Ljava/lang/String;
    if-eqz v2, :cond_2

    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_2

    move v0, v4

    :cond_2
    return v0

    .line 1592
    .end local v1    # "cn":Landroid/content/ComponentName;
    .end local v2    # "s":Ljava/lang/String;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method private static mediaArtUri(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 9
    .param p0, "src"    # Landroid/graphics/Bitmap;

    .line 109
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 111
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .local v1, "w":I
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 112
    .local v2, "h":I
    if-lez v1, :cond_4

    if-gtz v2, :cond_1

    goto :goto_1

    .line 113
    :cond_1
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x43a00000    # 320.0f

    div-float/2addr v4, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 114
    .local v4, "k":F
    cmpg-float v3, v4, v3

    if-gez v3, :cond_2

    int-to-float v3, v1

    mul-float/2addr v3, v4

    .line 115
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v5, 0x1

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v6, v2

    mul-float/2addr v6, v4

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 114
    invoke-static {p0, v3, v6, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    goto :goto_0

    .line 115
    :cond_2
    move-object v3, p0

    :goto_0
    nop

    .line 116
    .local v3, "b":Landroid/graphics/Bitmap;
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 117
    .local v5, "out":Ljava/io/ByteArrayOutputStream;
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x52

    invoke-virtual {v3, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 118
    if-eq v3, p0, :cond_3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 119
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "data:image/jpeg;base64,"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    const/4 v8, 0x2

    invoke-static {v7, v8}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 112
    .end local v3    # "b":Landroid/graphics/Bitmap;
    .end local v4    # "k":F
    .end local v5    # "out":Ljava/io/ByteArrayOutputStream;
    :cond_4
    :goto_1
    return-object v0

    .line 120
    .end local v1    # "w":I
    .end local v2    # "h":I
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method private static move(Ljava/io/File;Ljava/io/File;Z)V
    .locals 1
    .param p0, "from"    # Ljava/io/File;
    .param p1, "to"    # Ljava/io/File;
    .param p2, "delete"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1741
    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1742
    :cond_0
    invoke-static {p0, p1}, Lid/desk/launcher/Bridge;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 1743
    if-eqz p2, :cond_1

    invoke-static {p0}, Lid/desk/launcher/Bridge;->remove(Ljava/io/File;)V

    .line 1744
    :cond_1
    return-void
.end method

.method private static noCache()Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1985
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1986
    .local v0, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "Cache-Control"

    const-string v2, "no-store"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1987
    return-object v0
.end method

.method private ocAuth()Ljava/lang/String;
    .locals 3

    .line 2092
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Basic "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "opencode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/Bridge;->ocPassGood:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lid/desk/launcher/Bridge;->ocPassGood:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v2, v2, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v2}, Lid/desk/launcher/Term;->ocPass()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 2093
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method private ocCandidatePorts()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2206
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2207
    .local v0, "ports":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v1, v1, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v1}, Lid/desk/launcher/Term;->ocPort()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2208
    sget-object v1, Lid/desk/launcher/Bridge;->OC_PORTS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .local v4, "p":Ljava/lang/String;
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v4    # "p":Ljava/lang/String;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2209
    :cond_1
    return-object v0
.end method

.method private ocChat(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 21
    .param p1, "sid"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2236
    move-object/from16 v1, p0

    const-string v0, "providerID"

    const-string v2, "/message?order=desc"

    const-string v3, "GET"

    const-string v4, "error"

    const-string v5, "sid"

    const-string v6, "/api/session/"

    const-string v7, ""

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 2238
    .local v8, "out":Lorg/json/JSONObject;
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lid/desk/launcher/Bridge;->ocEnsure()Ljava/lang/String;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7

    .line 2239
    .local v9, "port":Ljava/lang/String;
    const-string v10, "id"

    const-string v11, "POST"

    if-eqz p1, :cond_1

    :try_start_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v12, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v14, p1

    goto :goto_2

    .line 2274
    .end local v9    # "port":Ljava/lang/String;
    :catch_0
    move-exception v0

    move-object/from16 v14, p1

    move-object v3, v4

    move-object/from16 v18, v7

    goto/16 :goto_9

    .line 2240
    .restart local v9    # "port":Ljava/lang/String;
    :cond_1
    :goto_0
    :try_start_2
    new-instance v12, Lorg/json/JSONObject;

    const-string v13, "/api/session"

    const-string v14, "{}"

    invoke-direct {v1, v9, v11, v13, v14}, Lid/desk/launcher/Bridge;->ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2241
    .local v12, "r":Lorg/json/JSONObject;
    const-string v13, "data"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_7

    .line 2242
    .local v13, "d":Lorg/json/JSONObject;
    if-eqz v13, :cond_2

    :try_start_3
    invoke-virtual {v13, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :cond_2
    :try_start_4
    invoke-virtual {v12, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_7

    .line 2243
    .end local p1    # "sid":Ljava/lang/String;
    .local v14, "sid":Ljava/lang/String;
    :goto_1
    :try_start_5
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    if-nez v15, :cond_a

    .line 2246
    .end local v12    # "r":Lorg/json/JSONObject;
    .end local v13    # "d":Lorg/json/JSONObject;
    :goto_2
    const/4 v12, 0x0

    :try_start_6
    iget-object v13, v1, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v15, "desk"

    invoke-virtual {v13, v15, v12}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v13

    const-string v15, "aiModel"

    invoke-interface {v13, v15, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 2247
    .local v13, "ms":Ljava/lang/String;
    if-eqz v13, :cond_4

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_4

    .line 2248
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2249
    .local v15, "mj":Lorg/json/JSONObject;
    const-string v12, "modelID"

    invoke-virtual {v15, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .local v12, "mid":Ljava/lang/String;
    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v17, v16

    .line 2250
    .local v17, "pid":Ljava/lang/String;
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_3

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_3

    .line 2251
    new-instance v16, Lorg/json/JSONObject;

    invoke-direct/range {v16 .. v16}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v18, v16

    .local v18, "ref":Lorg/json/JSONObject;
    move-object/from16 v16, v13

    move-object/from16 v13, v18

    .end local v18    # "ref":Lorg/json/JSONObject;
    .local v13, "ref":Lorg/json/JSONObject;
    .local v16, "ms":Ljava/lang/String;
    invoke-virtual {v13, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v10, v17

    .end local v17    # "pid":Ljava/lang/String;
    .local v10, "pid":Ljava/lang/String;
    invoke-virtual {v13, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v17, v10

    .end local v10    # "pid":Ljava/lang/String;
    .restart local v17    # "pid":Ljava/lang/String;
    const-string v10, "/model"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v18, v12

    .end local v12    # "mid":Ljava/lang/String;
    .local v18, "mid":Ljava/lang/String;
    const-string v12, "model"

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v9, v11, v0, v10}, Lid/desk/launcher/Bridge;->ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_3

    .line 2250
    .end local v16    # "ms":Ljava/lang/String;
    .end local v18    # "mid":Ljava/lang/String;
    .restart local v12    # "mid":Ljava/lang/String;
    .local v13, "ms":Ljava/lang/String;
    :cond_3
    move-object/from16 v18, v12

    move-object/from16 v16, v13

    .end local v12    # "mid":Ljava/lang/String;
    .end local v13    # "ms":Ljava/lang/String;
    .restart local v16    # "ms":Ljava/lang/String;
    .restart local v18    # "mid":Ljava/lang/String;
    goto :goto_3

    .line 2247
    .end local v15    # "mj":Lorg/json/JSONObject;
    .end local v16    # "ms":Ljava/lang/String;
    .end local v17    # "pid":Ljava/lang/String;
    .end local v18    # "mid":Ljava/lang/String;
    .restart local v13    # "ms":Ljava/lang/String;
    :cond_4
    move-object/from16 v16, v13

    .end local v13    # "ms":Ljava/lang/String;
    .restart local v16    # "ms":Ljava/lang/String;
    goto :goto_3

    .line 2255
    .end local v16    # "ms":Ljava/lang/String;
    :catch_1
    move-exception v0

    :goto_3
    nop

    .line 2256
    const-wide/16 v12, 0x0

    .line 2257
    .local v12, "before":J
    const/4 v10, 0x0

    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v9, v3, v0, v10}, Lid/desk/launcher/Bridge;->ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/Bridge;->ocLatest(Ljava/lang/String;)J

    move-result-wide v15
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    move-wide v12, v15

    goto :goto_4

    :catch_2
    move-exception v0

    .line 2258
    :goto_4
    :try_start_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "/prompt"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "text"
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5

    move-object/from16 v17, v4

    move-object/from16 v4, p2

    :try_start_9
    invoke-virtual {v15, v10, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v9, v11, v0, v10}, Lid/desk/launcher/Bridge;->ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_4

    .line 2261
    move-wide v10, v12

    .line 2262
    .local v10, "after":J
    move-object v0, v7

    .line 2263
    .local v0, "reply":Ljava/lang/String;
    const/4 v15, 0x0

    .line 2264
    .local v15, "stable":I
    const/16 v18, 0x0

    move/from16 v4, v18

    .local v4, "i":I
    :goto_5
    move-object/from16 v18, v7

    const/16 v7, 0x6e

    if-ge v4, v7, :cond_8

    .line 2265
    const-wide/16 v19, 0x3e8

    :try_start_a
    invoke-static/range {v19 .. v20}, Ljava/lang/Thread;->sleep(J)V

    .line 2266
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v19, v2

    const/4 v2, 0x0

    invoke-direct {v1, v9, v3, v7, v2}, Lid/desk/launcher/Bridge;->ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v10, v11}, Lid/desk/launcher/Bridge;->ocTurn(Ljava/lang/String;J)[Ljava/lang/String;

    move-result-object v7

    .line 2267
    .local v7, "r":[Ljava/lang/String;
    const/16 v16, 0x0

    aget-object v2, v7, v16

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    aget-object v2, v7, v16

    move-object v0, v2

    const/4 v2, 0x0

    move v15, v2

    .end local v15    # "stable":I
    .local v2, "stable":I
    goto :goto_6

    .line 2268
    .end local v2    # "stable":I
    .restart local v15    # "stable":I
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    add-int/lit8 v15, v15, 0x1

    .line 2269
    :cond_6
    :goto_6
    const/4 v2, 0x1

    aget-object v2, v7, v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    const/4 v2, 0x4

    if-lt v15, v2, :cond_7

    goto :goto_7

    .line 2264
    .end local v7    # "r":[Ljava/lang/String;
    :cond_7
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v7, v18

    move-object/from16 v2, v19

    goto :goto_5

    .line 2274
    .end local v0    # "reply":Ljava/lang/String;
    .end local v4    # "i":I
    .end local v9    # "port":Ljava/lang/String;
    .end local v10    # "after":J
    .end local v12    # "before":J
    .end local v15    # "stable":I
    :catch_3
    move-exception v0

    goto :goto_8

    .line 2271
    .restart local v0    # "reply":Ljava/lang/String;
    .restart local v9    # "port":Ljava/lang/String;
    .restart local v10    # "after":J
    .restart local v12    # "before":J
    .restart local v15    # "stable":I
    :cond_8
    :goto_7
    invoke-virtual {v8, v5, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2272
    const-string v2, "reply"

    invoke-virtual {v8, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2273
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    const-string v2, "AI tidak menghasilkan teks (mungkin menunggu izin alat atau model lambat)"
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    move-object/from16 v3, v17

    :try_start_b
    invoke-virtual {v8, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2277
    .end local v0    # "reply":Ljava/lang/String;
    .end local v9    # "port":Ljava/lang/String;
    .end local v10    # "after":J
    .end local v12    # "before":J
    .end local v15    # "stable":I
    :cond_9
    goto :goto_c

    .line 2274
    :catch_4
    move-exception v0

    move-object/from16 v18, v7

    :goto_8
    move-object/from16 v3, v17

    goto :goto_9

    :catch_5
    move-exception v0

    move-object v3, v4

    move-object/from16 v18, v7

    goto :goto_9

    .line 2243
    .restart local v9    # "port":Ljava/lang/String;
    .local v12, "r":Lorg/json/JSONObject;
    .local v13, "d":Lorg/json/JSONObject;
    :cond_a
    move-object v3, v4

    move-object/from16 v18, v7

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Sesi AI gagal dibuat"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v8    # "out":Lorg/json/JSONObject;
    .end local v14    # "sid":Ljava/lang/String;
    .end local p2    # "text":Ljava/lang/String;
    throw v0
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6

    .line 2274
    .end local v9    # "port":Ljava/lang/String;
    .end local v12    # "r":Lorg/json/JSONObject;
    .end local v13    # "d":Lorg/json/JSONObject;
    .restart local v8    # "out":Lorg/json/JSONObject;
    .restart local v14    # "sid":Ljava/lang/String;
    .restart local p2    # "text":Ljava/lang/String;
    :catch_6
    move-exception v0

    goto :goto_9

    .end local v14    # "sid":Ljava/lang/String;
    .restart local p1    # "sid":Ljava/lang/String;
    :catch_7
    move-exception v0

    move-object v3, v4

    move-object/from16 v18, v7

    move-object/from16 v14, p1

    .line 2275
    .end local p1    # "sid":Ljava/lang/String;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v14    # "sid":Ljava/lang/String;
    :goto_9
    if-nez v14, :cond_b

    move-object/from16 v7, v18

    goto :goto_a

    :cond_b
    move-object v7, v14

    :goto_a
    invoke-virtual {v8, v5, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2276
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_c

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_b
    invoke-virtual {v8, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2278
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_c
    return-object v8
.end method

.method private ocEnsure()Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2214
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->ocServePort()I

    move-result v0

    .line 2215
    .local v0, "own":I
    const/4 v1, 0x1

    if-lez v0, :cond_0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lid/desk/launcher/Bridge;->ocProbe(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v1, :cond_0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 2216
    :cond_0
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->ocCandidatePorts()Ljava/util/List;

    move-result-object v2

    .line 2217
    .local v2, "ports":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .local v4, "p":Ljava/lang/String;
    invoke-direct {p0, v4}, Lid/desk/launcher/Bridge;->ocProbe(Ljava/lang/String;)I

    move-result v5

    if-ne v5, v1, :cond_1

    return-object v4

    .end local v4    # "p":Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 2218
    :cond_2
    const/4 v3, 0x0

    .line 2219
    .local v3, "port":Ljava/lang/String;
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .local v5, "p":Ljava/lang/String;
    invoke-direct {p0, v5}, Lid/desk/launcher/Bridge;->ocProbe(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_3

    move-object v3, v5

    goto :goto_2

    .end local v5    # "p":Ljava/lang/String;
    :cond_3
    goto :goto_1

    .line 2220
    :cond_4
    :goto_2
    if-eqz v3, :cond_b

    .line 2221
    iget-object v4, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v4, v4, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v4, v3}, Lid/desk/launcher/Term;->ocServe(Ljava/lang/String;)V

    .line 2222
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    const/16 v5, 0x1e

    if-ge v4, v5, :cond_7

    .line 2223
    const-wide/16 v5, 0x3e8

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 2224
    rem-int/lit8 v5, v4, 0x5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_5

    iget-object v5, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v5, v5, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v5}, Lid/desk/launcher/Term;->ocCfgReload()V

    .line 2225
    :cond_5
    invoke-direct {p0, v3}, Lid/desk/launcher/Bridge;->ocProbe(Ljava/lang/String;)I

    move-result v5

    if-ne v5, v1, :cond_6

    return-object v3

    .line 2222
    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 2227
    .end local v4    # "i":I
    :cond_7
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v1, v1, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v1}, Lid/desk/launcher/Term;->ocLog()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 2228
    .local v1, "lg":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x12c

    if-le v4, v5, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 2229
    :cond_8
    new-instance v4, Ljava/io/IOException;

    iget-object v5, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v5, v5, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v5}, Lid/desk/launcher/Term;->ocInstalled()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 2230
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Server AI belum hidup (port "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v6, ""

    goto :goto_4

    :cond_9
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " Log: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    const/16 v8, 0x20

    invoke-virtual {v1, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_4
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    .line 2231
    :cond_a
    const-string v5, "OpenCode belum terpasang (Data Tambahan)."

    :goto_5
    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 2220
    .end local v1    # "lg":Ljava/lang/String;
    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v4, "Tidak ada port kosong untuk server AI"

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static ocLatest(Ljava/lang/String;)J
    .locals 11
    .param p0, "json"    # Ljava/lang/String;

    .line 2168
    const-string v0, "info"

    const-wide/16 v1, 0x0

    .line 2170
    .local v1, "max":J
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "data"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2171
    .local v3, "d":Lorg/json/JSONArray;
    if-eqz v3, :cond_3

    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 2172
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 2173
    .local v5, "m":Lorg/json/JSONObject;
    if-nez v5, :cond_0

    goto :goto_2

    .line 2174
    :cond_0
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    goto :goto_1

    :cond_1
    move-object v6, v5

    .line 2175
    .local v6, "src":Lorg/json/JSONObject;
    :goto_1
    const-string v7, "time"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 2176
    .local v7, "tm":Lorg/json/JSONObject;
    if-eqz v7, :cond_2

    const-string v8, "created"

    const-wide/16 v9, 0x0

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    invoke-static {v1, v2, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v1, v8

    .line 2171
    .end local v5    # "m":Lorg/json/JSONObject;
    .end local v6    # "src":Lorg/json/JSONObject;
    .end local v7    # "tm":Lorg/json/JSONObject;
    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 2178
    .end local v3    # "d":Lorg/json/JSONArray;
    .end local v4    # "i":I
    :catch_0
    move-exception v0

    :cond_3
    nop

    .line 2179
    return-wide v1
.end method

.method private ocPassList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2082
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 2083
    .local v0, "s":Ljava/util/LinkedHashSet;, "Ljava/util/LinkedHashSet<Ljava/lang/String;>;"
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v1, v1, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v1}, Lid/desk/launcher/Term;->ocServePass()Ljava/lang/String;

    move-result-object v1

    .line 2084
    .local v1, "sp":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 2085
    :cond_0
    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v2, v2, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v2}, Lid/desk/launcher/Term;->ocPass()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 2086
    const-string v2, "rahasia123"

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 2087
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v2
.end method

.method private ocProbe(Ljava/lang/String;)I
    .locals 5
    .param p1, "port"    # Ljava/lang/String;

    .line 2194
    invoke-static {p1}, Lid/desk/launcher/Bridge;->ocUp(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 2195
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    iget-object v0, v0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->ocCfgReload()V

    .line 2196
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->ocPassList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2197
    .local v1, "pass":Ljava/lang/String;
    iput-object v1, p0, Lid/desk/launcher/Bridge;->ocPassGood:Ljava/lang/String;

    .line 2198
    :try_start_0
    const-string v3, "GET"

    const-string v4, "/api/info"

    invoke-direct {p0, p1, v3, v4, v2}, Lid/desk/launcher/Bridge;->ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    .line 2199
    :catch_0
    move-exception v2

    .line 2200
    .end local v1    # "pass":Ljava/lang/String;
    goto :goto_0

    .line 2201
    :cond_1
    iput-object v2, p0, Lid/desk/launcher/Bridge;->ocPassGood:Ljava/lang/String;

    .line 2202
    const/4 v0, 0x2

    return v0
.end method

.method private ocReq(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p1, "port"    # Ljava/lang/String;
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "path"    # Ljava/lang/String;
    .param p4, "body"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2097
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://127.0.0.1:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 2099
    .local v0, "c":Ljava/net/HttpURLConnection;
    const/16 v1, 0xbb8

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 2100
    const/16 v1, 0x2ee0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 2101
    invoke-virtual {v0, p2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 2102
    const-string v1, "Authorization"

    invoke-direct {p0}, Lid/desk/launcher/Bridge;->ocAuth()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2103
    const-string v1, "UTF-8"

    if-eqz p4, :cond_0

    .line 2104
    const/4 v2, 0x1

    :try_start_1
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 2105
    const-string v2, "Content-Type"

    const-string v3, "application/json"

    invoke-virtual {v0, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2106
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 2107
    .local v2, "o":Ljava/io/OutputStream;
    :try_start_2
    invoke-virtual {p4, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "port":Ljava/lang/String;
    .end local p2    # "method":Ljava/lang/String;
    .end local p3    # "path":Ljava/lang/String;
    .end local p4    # "body":Ljava/lang/String;
    throw v1

    .line 2109
    .end local v2    # "o":Ljava/io/OutputStream;
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "port":Ljava/lang/String;
    .restart local p2    # "method":Ljava/lang/String;
    .restart local p3    # "path":Ljava/lang/String;
    .restart local p4    # "body":Ljava/lang/String;
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 2110
    .local v2, "code":I
    const/16 v3, 0x190

    if-lt v2, v3, :cond_1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 2111
    .local v4, "in":Ljava/io/InputStream;
    :goto_1
    const-string v5, "Server AI: HTTP "

    if-eqz v4, :cond_4

    .line 2112
    :try_start_4
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2113
    .local v6, "bo":Ljava/io/ByteArrayOutputStream;
    const/16 v7, 0x1000

    new-array v7, v7, [B
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 2115
    .local v7, "buf":[B
    :goto_2
    :try_start_5
    invoke-virtual {v4, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    move v9, v8

    .local v9, "n":I
    if-lez v8, :cond_2

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    const v10, 0x2dc6c0

    if-ge v8, v10, :cond_2

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :cond_2
    :try_start_6
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 2116
    if-ge v2, v3, :cond_3

    .line 2117
    invoke-virtual {v6, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 2118
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 2117
    return-object v1

    .line 2116
    :cond_3
    :try_start_7
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "port":Ljava/lang/String;
    .end local p2    # "method":Ljava/lang/String;
    .end local p3    # "path":Ljava/lang/String;
    .end local p4    # "body":Ljava/lang/String;
    throw v1

    .line 2115
    .end local v9    # "n":I
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "port":Ljava/lang/String;
    .restart local p2    # "method":Ljava/lang/String;
    .restart local p3    # "path":Ljava/lang/String;
    .restart local p4    # "body":Ljava/lang/String;
    :catchall_1
    move-exception v1

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "port":Ljava/lang/String;
    .end local p2    # "method":Ljava/lang/String;
    .end local p3    # "path":Ljava/lang/String;
    .end local p4    # "body":Ljava/lang/String;
    throw v1

    .line 2111
    .end local v6    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v7    # "buf":[B
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "port":Ljava/lang/String;
    .restart local p2    # "method":Ljava/lang/String;
    .restart local p3    # "path":Ljava/lang/String;
    .restart local p4    # "body":Ljava/lang/String;
    :cond_4
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "port":Ljava/lang/String;
    .end local p2    # "method":Ljava/lang/String;
    .end local p3    # "path":Ljava/lang/String;
    .end local p4    # "body":Ljava/lang/String;
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 2118
    .end local v2    # "code":I
    .end local v4    # "in":Ljava/io/InputStream;
    .restart local v0    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "port":Ljava/lang/String;
    .restart local p2    # "method":Ljava/lang/String;
    .restart local p3    # "path":Ljava/lang/String;
    .restart local p4    # "body":Ljava/lang/String;
    :catchall_2
    move-exception v1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v1
.end method

.method private static ocTurn(Ljava/lang/String;J)[Ljava/lang/String;
    .locals 26
    .param p0, "json"    # Ljava/lang/String;
    .param p1, "after"    # J

    .line 2125
    const-string v0, "text"

    const-string v1, "parts"

    const-string v2, "type"

    const-string v3, ""

    const-string v4, "data"

    const-string v5, ""

    .line 2126
    .local v5, "text":Ljava/lang/String;
    const/4 v6, 0x0

    .line 2127
    .local v6, "done":Z
    const-wide/16 v7, -0x1

    .line 2129
    .local v7, "txtAt":J
    :try_start_0
    new-instance v9, Lorg/json/JSONObject;

    move-object/from16 v10, p0

    invoke-direct {v9, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2130
    .local v9, "root":Lorg/json/JSONObject;
    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    .line 2131
    .local v11, "d":Lorg/json/JSONArray;
    if-nez v11, :cond_0

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    if-eqz v12, :cond_0

    new-instance v12, Lorg/json/JSONArray;

    invoke-direct {v12}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v12, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object v11, v4

    .line 2132
    :cond_0
    if-eqz v11, :cond_15

    .line 2133
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    :try_start_1
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v4, v12, :cond_14

    .line 2134
    invoke-virtual {v11, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 2135
    .local v12, "m":Lorg/json/JSONObject;
    if-nez v12, :cond_1

    move-object/from16 v25, v0

    move-object/from16 v23, v1

    move-object/from16 v18, v9

    move-object/from16 v19, v11

    goto/16 :goto_9

    .line 2136
    :cond_1
    const-string v13, "info"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    .line 2137
    .local v13, "info":Lorg/json/JSONObject;
    if-eqz v13, :cond_2

    move-object v14, v13

    goto :goto_1

    :cond_2
    move-object v14, v12

    .line 2138
    .local v14, "src":Lorg/json/JSONObject;
    :goto_1
    const-string v15, "time"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v15
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 2139
    .local v15, "tm":Lorg/json/JSONObject;
    move-object/from16 v16, v5

    move/from16 v17, v6

    .end local v5    # "text":Ljava/lang/String;
    .end local v6    # "done":Z
    .local v16, "text":Ljava/lang/String;
    .local v17, "done":Z
    if-nez v15, :cond_3

    move-object/from16 v18, v9

    const-wide/16 v5, 0x0

    goto :goto_2

    :cond_3
    :try_start_2
    const-string v5, "created"

    move-object/from16 v18, v9

    const-wide/16 v9, 0x0

    .end local v9    # "root":Lorg/json/JSONObject;
    .local v18, "root":Lorg/json/JSONObject;
    invoke-virtual {v15, v5, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 2140
    .local v5, "cr":J
    :goto_2
    if-nez v15, :cond_4

    move-object/from16 v19, v11

    const-wide/16 v9, 0x0

    goto :goto_3

    :cond_4
    const-string v9, "completed"

    move-object/from16 v19, v11

    const-wide/16 v10, 0x0

    .end local v11    # "d":Lorg/json/JSONArray;
    .local v19, "d":Lorg/json/JSONArray;
    invoke-virtual {v15, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v20

    move-wide/from16 v9, v20

    .line 2141
    .local v9, "cp":J
    :goto_3
    const-string v11, "role"

    invoke-virtual {v14, v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v14, v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 2142
    .local v11, "ty":Ljava/lang/String;
    move-object/from16 v20, v13

    .end local v13    # "info":Lorg/json/JSONObject;
    .local v20, "info":Lorg/json/JSONObject;
    const-string v13, "idle"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    const-string v13, "finish"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    const-string v13, "done"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    :cond_5
    cmp-long v13, v5, p1

    if-lez v13, :cond_6

    const/4 v13, 0x1

    .end local v17    # "done":Z
    .local v13, "done":Z
    goto :goto_4

    .line 2143
    .end local v13    # "done":Z
    .restart local v17    # "done":Z
    :cond_6
    move/from16 v13, v17

    .end local v17    # "done":Z
    .restart local v13    # "done":Z
    :goto_4
    move/from16 v17, v13

    .end local v13    # "done":Z
    .restart local v17    # "done":Z
    const-string v13, "assistant"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_13

    cmp-long v13, v5, p1

    if-gtz v13, :cond_7

    move-object/from16 v25, v0

    move-object/from16 v23, v1

    goto/16 :goto_8

    .line 2144
    :cond_7
    invoke-virtual {v12, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 2145
    .local v13, "c":Lorg/json/JSONArray;
    move-object/from16 v21, v11

    .end local v11    # "ty":Ljava/lang/String;
    .local v21, "ty":Ljava/lang/String;
    const-string v11, "content"

    if-nez v13, :cond_8

    :try_start_3
    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v22

    move-object/from16 v13, v22

    .line 2146
    :cond_8
    if-nez v13, :cond_9

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v22

    move-object/from16 v13, v22

    .line 2147
    :cond_9
    if-nez v13, :cond_a

    invoke-virtual {v14, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    move-object v13, v11

    .line 2148
    :cond_a
    if-nez v13, :cond_b

    move-object/from16 v25, v0

    move-object/from16 v23, v1

    goto/16 :goto_8

    .line 2149
    :cond_b
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 2150
    .local v11, "b":Ljava/lang/StringBuilder;
    const/16 v22, 0x0

    move-object/from16 v23, v1

    move/from16 v1, v22

    .local v1, "j":I
    :goto_5
    move-object/from16 v22, v12

    .end local v12    # "m":Lorg/json/JSONObject;
    .local v22, "m":Lorg/json/JSONObject;
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v1, v12, :cond_10

    .line 2151
    invoke-virtual {v13, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 2152
    .local v12, "p":Lorg/json/JSONObject;
    if-eqz v12, :cond_f

    move-object/from16 v24, v13

    .end local v13    # "c":Lorg/json/JSONArray;
    .local v24, "c":Lorg/json/JSONArray;
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_c

    move-object/from16 v25, v0

    goto :goto_7

    .line 2153
    :cond_c
    invoke-virtual {v12, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 2154
    .local v13, "t":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v25

    if-eqz v25, :cond_d

    move-object/from16 v25, v0

    goto :goto_7

    .line 2155
    :cond_d
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v25

    if-lez v25, :cond_e

    move-object/from16 v25, v0

    const/16 v0, 0xa

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_e
    move-object/from16 v25, v0

    .line 2156
    :goto_6
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 2152
    .end local v24    # "c":Lorg/json/JSONArray;
    .local v13, "c":Lorg/json/JSONArray;
    :cond_f
    move-object/from16 v25, v0

    move-object/from16 v24, v13

    .line 2150
    .end local v12    # "p":Lorg/json/JSONObject;
    .end local v13    # "c":Lorg/json/JSONArray;
    .restart local v24    # "c":Lorg/json/JSONArray;
    :goto_7
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v12, v22

    move-object/from16 v13, v24

    move-object/from16 v0, v25

    goto :goto_5

    .end local v24    # "c":Lorg/json/JSONArray;
    .restart local v13    # "c":Lorg/json/JSONArray;
    :cond_10
    move-object/from16 v25, v0

    move-object/from16 v24, v13

    .line 2158
    .end local v1    # "j":I
    .end local v13    # "c":Lorg/json/JSONArray;
    .restart local v24    # "c":Lorg/json/JSONArray;
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_11

    cmp-long v0, v5, v7

    if-ltz v0, :cond_11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .end local v16    # "text":Ljava/lang/String;
    .local v0, "text":Ljava/lang/String;
    move-wide v7, v5

    move-object/from16 v16, v0

    .line 2159
    .end local v0    # "text":Ljava/lang/String;
    .restart local v16    # "text":Ljava/lang/String;
    :cond_11
    const-wide/16 v0, 0x0

    cmp-long v0, v9, v0

    if-lez v0, :cond_12

    const/4 v0, 0x1

    move v6, v0

    move-object/from16 v5, v16

    .end local v17    # "done":Z
    .local v0, "done":Z
    goto :goto_9

    .end local v0    # "done":Z
    .restart local v17    # "done":Z
    :cond_12
    move-object/from16 v5, v16

    move/from16 v6, v17

    goto :goto_9

    .line 2143
    .end local v21    # "ty":Ljava/lang/String;
    .end local v22    # "m":Lorg/json/JSONObject;
    .end local v24    # "c":Lorg/json/JSONArray;
    .local v11, "ty":Ljava/lang/String;
    .local v12, "m":Lorg/json/JSONObject;
    :cond_13
    move-object/from16 v25, v0

    move-object/from16 v23, v1

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    .line 2133
    .end local v5    # "cr":J
    .end local v9    # "cp":J
    .end local v11    # "ty":Ljava/lang/String;
    .end local v12    # "m":Lorg/json/JSONObject;
    .end local v14    # "src":Lorg/json/JSONObject;
    .end local v15    # "tm":Lorg/json/JSONObject;
    .end local v20    # "info":Lorg/json/JSONObject;
    :goto_8
    move-object/from16 v5, v16

    move/from16 v6, v17

    .end local v16    # "text":Ljava/lang/String;
    .end local v17    # "done":Z
    .local v5, "text":Ljava/lang/String;
    .restart local v6    # "done":Z
    :goto_9
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v10, p0

    move-object/from16 v9, v18

    move-object/from16 v11, v19

    move-object/from16 v1, v23

    move-object/from16 v0, v25

    goto/16 :goto_0

    .line 2162
    .end local v4    # "i":I
    .end local v5    # "text":Ljava/lang/String;
    .end local v6    # "done":Z
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "d":Lorg/json/JSONArray;
    .restart local v16    # "text":Ljava/lang/String;
    .restart local v17    # "done":Z
    :catch_0
    move-exception v0

    move-object/from16 v5, v16

    move/from16 v6, v17

    goto :goto_a

    .line 2133
    .end local v16    # "text":Ljava/lang/String;
    .end local v17    # "done":Z
    .restart local v4    # "i":I
    .restart local v5    # "text":Ljava/lang/String;
    .restart local v6    # "done":Z
    .local v9, "root":Lorg/json/JSONObject;
    .local v11, "d":Lorg/json/JSONArray;
    :cond_14
    move-object/from16 v16, v5

    move/from16 v17, v6

    move-object/from16 v18, v9

    move-object/from16 v19, v11

    .end local v5    # "text":Ljava/lang/String;
    .end local v6    # "done":Z
    .end local v9    # "root":Lorg/json/JSONObject;
    .end local v11    # "d":Lorg/json/JSONArray;
    .restart local v16    # "text":Ljava/lang/String;
    .restart local v17    # "done":Z
    .restart local v18    # "root":Lorg/json/JSONObject;
    .restart local v19    # "d":Lorg/json/JSONArray;
    goto :goto_a

    .line 2162
    .end local v4    # "i":I
    .end local v16    # "text":Ljava/lang/String;
    .end local v17    # "done":Z
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "d":Lorg/json/JSONArray;
    .restart local v5    # "text":Ljava/lang/String;
    .restart local v6    # "done":Z
    :catch_1
    move-exception v0

    move-object/from16 v16, v5

    move/from16 v17, v6

    .end local v5    # "text":Ljava/lang/String;
    .end local v6    # "done":Z
    .restart local v16    # "text":Ljava/lang/String;
    .restart local v17    # "done":Z
    goto :goto_a

    .line 2132
    .end local v16    # "text":Ljava/lang/String;
    .end local v17    # "done":Z
    .restart local v5    # "text":Ljava/lang/String;
    .restart local v6    # "done":Z
    .restart local v9    # "root":Lorg/json/JSONObject;
    .restart local v11    # "d":Lorg/json/JSONArray;
    :cond_15
    move-object/from16 v18, v9

    move-object/from16 v19, v11

    .end local v9    # "root":Lorg/json/JSONObject;
    .end local v11    # "d":Lorg/json/JSONArray;
    .restart local v18    # "root":Lorg/json/JSONObject;
    .restart local v19    # "d":Lorg/json/JSONArray;
    goto :goto_a

    .line 2162
    .end local v18    # "root":Lorg/json/JSONObject;
    .end local v19    # "d":Lorg/json/JSONArray;
    :catch_2
    move-exception v0

    :goto_a
    nop

    .line 2163
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v5, v0, v1

    if-eqz v6, :cond_16

    const-string v3, "1"

    :cond_16
    const/4 v1, 0x1

    aput-object v3, v0, v1

    return-object v0
.end method

.method private static ocUp(Ljava/lang/String;)Z
    .locals 4
    .param p0, "port"    # Ljava/lang/String;

    .line 2184
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 2186
    .local v0, "s":Ljava/net/Socket;
    :try_start_0
    new-instance v1, Ljava/net/InetSocketAddress;

    const-string v2, "127.0.0.1"

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v2, 0x190

    invoke-virtual {v0, v1, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2187
    nop

    .line 2189
    :try_start_1
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 2187
    :goto_0
    const/4 v1, 0x1

    return v1

    .line 2189
    :catchall_0
    move-exception v1

    :try_start_2
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v2

    :goto_1
    throw v1

    .line 2188
    :catch_2
    move-exception v1

    .line 2189
    .local v1, "e":Ljava/lang/Exception;
    :try_start_3
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    move-exception v2

    .line 2188
    :goto_2
    const/4 v2, 0x0

    return v2
.end method

.method private static onOff(Ljava/lang/String;Z)Z
    .locals 1
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "cur"    # Z

    .line 1172
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 1173
    const-string v0, "on"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "nyala"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "hidup"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1174
    :cond_0
    const-string v0, "off"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "mati"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1175
    :cond_1
    xor-int/lit8 v0, p1, 0x1

    return v0

    .line 1174
    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0

    .line 1173
    :cond_3
    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method private openWeb(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "host"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1810
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1811
    .local v0, "u":Landroid/net/Uri;
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    .line 1812
    .local v1, "sch":Ljava/lang/String;
    const-string v2, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "https"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Alamat tidak valid"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1813
    :cond_1
    :goto_0
    new-instance v2, Landroid/content/Intent;

    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-class v4, Lid/desk/launcher/WebActivity;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1814
    .local v2, "i":Landroid/content/Intent;
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1815
    const-string v3, "name"

    invoke-virtual {v2, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1816
    const-string v3, "host"

    invoke-virtual {v2, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1817
    const/high16 v3, 0x8080000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1818
    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v3}, Lid/desk/launcher/FloatWin;->freeformReady(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "web:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move-object v5, p3

    goto :goto_2

    :cond_3
    :goto_1
    const-string v5, "x"

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "auto"

    invoke-static {v3, v2, v4, v5}, Lid/desk/launcher/FloatWin;->open(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1819
    :cond_4
    invoke-direct {p0, v2}, Lid/desk/launcher/Bridge;->start(Landroid/content/Intent;)V

    .line 1820
    :goto_3
    return-void
.end method

.method private static pair(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 2
    .param p0, "k"    # Ljava/lang/String;
    .param p1, "v"    # Ljava/lang/String;

    .line 1833
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez p1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method private pct(Ljava/lang/String;I)I
    .locals 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "cur"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1180
    const-string v0, "+"

    const-string v1, ""

    :try_start_0
    const-string v2, "%"

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object p1, v2

    .line 1181
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "-"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v0, p2

    goto :goto_0

    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1182
    .local v0, "v":I
    :goto_0
    const/16 v1, 0x64

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 1183
    .end local v0    # "v":I
    :catch_0
    move-exception v0

    .line 1184
    .local v0, "e":Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "angka tidak valid: "

    const-string v4, "invalid number: "

    invoke-direct {p0, v3, v4}, Lid/desk/launcher/Bridge;->L(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static png(Landroid/graphics/Bitmap;)Landroid/webkit/WebResourceResponse;
    .locals 5
    .param p0, "b"    # Landroid/graphics/Bitmap;

    .line 2500
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2501
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p0, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 2502
    new-instance v1, Landroid/webkit/WebResourceResponse;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v3, "image/png"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v1
.end method

.method private static prop(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "key"    # Ljava/lang/String;

    .line 1826
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 1827
    :catch_0
    move-exception v0

    .line 1828
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method private raw(Landroid/webkit/WebResourceRequest;Ljava/io/File;)Landroid/webkit/WebResourceResponse;
    .locals 31
    .param p1, "r"    # Landroid/webkit/WebResourceRequest;
    .param p2, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2358
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2359
    .local v8, "mime":Ljava/lang/String;
    const-string v0, "(image|video|audio)/.*"

    invoke-virtual {v8, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "svg"

    invoke-virtual {v8, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 2360
    :cond_0
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->isFile()Z

    move-result v0

    const/16 v1, 0x194

    if-eqz v0, :cond_a

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_6

    .line 2361
    :cond_1
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v9

    .line 2362
    .local v9, "len":J
    const-wide/16 v2, 0x0

    cmp-long v0, v9, v2

    if-gtz v0, :cond_2

    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0

    .line 2363
    :cond_2
    const-wide/16 v4, 0x0

    .local v4, "from":J
    const-wide/16 v6, 0x1

    sub-long v11, v9, v6

    .line 2364
    .local v11, "to":J
    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Range"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2365
    .local v0, "range":Ljava/lang/String;
    if-nez v0, :cond_3

    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v1

    const-string v13, "range"

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Ljava/lang/String;

    :cond_3
    move-object v13, v0

    .line 2366
    .end local v0    # "range":Ljava/lang/String;
    .local v13, "range":Ljava/lang/String;
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v14, v0

    .line 2367
    .local v14, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v0, "Accept-Ranges"

    const-string v1, "bytes"

    invoke-interface {v14, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2368
    const-string v0, "Cache-Control"

    const-string v1, "no-store"

    invoke-interface {v14, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2369
    const/4 v1, 0x0

    .line 2370
    .local v1, "part":Z
    const-string v15, "Content-Range"

    const-string v6, "-"

    if-eqz v13, :cond_8

    const-string v0, "bytes=\\d*-\\d*"

    invoke-virtual {v13, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "bytes=-"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 2371
    const/4 v0, 0x6

    invoke-virtual {v13, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v7, -0x1

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v7

    .line 2373
    .local v7, "x":[Ljava/lang/String;
    const/4 v2, 0x0

    :try_start_0
    aget-object v0, v7, v2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_4

    .line 2374
    aget-object v0, v7, v3

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v19
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    sub-long v2, v9, v19

    move/from16 v19, v1

    const-wide/16 v0, 0x0

    .end local v1    # "part":Z
    .local v19, "part":Z
    :try_start_1
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .end local v4    # "from":J
    .local v0, "from":J
    goto :goto_0

    .line 2376
    .end local v0    # "from":J
    .end local v19    # "part":Z
    .restart local v1    # "part":Z
    .restart local v4    # "from":J
    :cond_4
    move/from16 v19, v1

    .end local v1    # "part":Z
    .restart local v19    # "part":Z
    const/4 v1, 0x0

    aget-object v0, v7, v1

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    move-wide v4, v0

    .line 2377
    aget-object v0, v7, v3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    aget-object v0, v7, v3

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v11, v12, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    move-wide v11, v0

    :cond_5
    move-wide v0, v4

    .line 2379
    .end local v4    # "from":J
    .restart local v0    # "from":J
    :goto_0
    const/4 v2, 0x1

    .line 2382
    .end local v19    # "part":Z
    .local v2, "part":Z
    move-wide v4, v0

    move v1, v2

    goto :goto_2

    .line 2380
    .end local v0    # "from":J
    .end local v2    # "part":Z
    .restart local v4    # "from":J
    .restart local v19    # "part":Z
    :catch_0
    move-exception v0

    goto :goto_1

    .end local v19    # "part":Z
    .restart local v1    # "part":Z
    :catch_1
    move-exception v0

    move/from16 v19, v1

    .line 2381
    .end local v1    # "part":Z
    .local v0, "e":Ljava/lang/NumberFormatException;
    .restart local v19    # "part":Z
    :goto_1
    const/4 v1, 0x0

    .end local v19    # "part":Z
    .restart local v1    # "part":Z
    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1

    .end local v4    # "from":J
    .local v2, "from":J
    sub-long v11, v9, v4

    move-wide v4, v2

    .line 2383
    .end local v0    # "e":Ljava/lang/NumberFormatException;
    .end local v2    # "from":J
    .restart local v4    # "from":J
    :goto_2
    if-eqz v1, :cond_7

    cmp-long v0, v4, v11

    if-gtz v0, :cond_6

    cmp-long v0, v4, v9

    if-ltz v0, :cond_7

    .line 2384
    :cond_6
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 2385
    .local v0, "e":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bytes */"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v15, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2386
    new-instance v2, Landroid/webkit/WebResourceResponse;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    const/4 v6, 0x0

    new-array v6, v6, [B

    invoke-direct {v3, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v23, "text/plain"

    const-string v24, "utf-8"

    const/16 v25, 0x1a0

    const-string v26, "Range Not Satisfiable"

    move-object/from16 v22, v2

    move-object/from16 v27, v0

    move-object/from16 v28, v3

    invoke-direct/range {v22 .. v28}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v2

    .line 2389
    .end local v0    # "e":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v7    # "x":[Ljava/lang/String;
    :cond_7
    move/from16 v19, v1

    move-wide/from16 v29, v4

    move-wide v4, v11

    move-wide/from16 v11, v29

    goto :goto_3

    .line 2370
    :cond_8
    move/from16 v19, v1

    .line 2389
    .end local v1    # "part":Z
    .restart local v19    # "part":Z
    move-wide/from16 v29, v4

    move-wide v4, v11

    move-wide/from16 v11, v29

    .local v4, "to":J
    .local v11, "from":J
    :goto_3
    new-instance v0, Ljava/io/FileInputStream;

    move-object/from16 v7, p2

    invoke-direct {v0, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v3, v0

    .line 2391
    .local v3, "in":Ljava/io/FileInputStream;
    const-string v0, "Content-Length"

    if-eqz v19, :cond_9

    .line 2392
    :try_start_2
    # JANGAN digeser di sini: WebView sendiri melompati stream sesuai header Range (dulu lompat dua kali)

    .line 2393
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bytes "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v14, v15, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2394
    sub-long v1, v4, v11

    const-wide/16 v15, 0x1

    add-long/2addr v1, v15

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v14, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2395
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v6, "Partial Content"

    new-instance v15, Lid/desk/launcher/Bridge$Part;

    sub-long v1, v4, v11

    const-wide/16 v16, 0x1

    add-long v1, v1, v16

    invoke-direct {v15, v3, v1, v2}, Lid/desk/launcher/Bridge$Part;-><init>(Ljava/io/InputStream;J)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    const/16 v16, 0x0

    const/16 v17, 0xce

    move-object v1, v0

    move-object v2, v8

    move-object/from16 v18, v3

    .end local v3    # "in":Ljava/io/FileInputStream;
    .local v18, "in":Ljava/io/FileInputStream;
    move-object/from16 v3, v16

    move-wide/from16 v20, v4

    .end local v4    # "to":J
    .local v20, "to":J
    move/from16 v4, v17

    move-object v5, v6

    move-object v6, v14

    move-object v7, v15

    :try_start_3
    invoke-direct/range {v1 .. v7}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v0

    .line 2399
    .end local v18    # "in":Ljava/io/FileInputStream;
    .end local v20    # "to":J
    .restart local v3    # "in":Ljava/io/FileInputStream;
    .restart local v4    # "to":J
    :catch_2
    move-exception v0

    move-object/from16 v18, v3

    move-wide/from16 v20, v4

    .end local v3    # "in":Ljava/io/FileInputStream;
    .end local v4    # "to":J
    .restart local v18    # "in":Ljava/io/FileInputStream;
    .restart local v20    # "to":J
    goto :goto_4

    .line 2397
    .end local v18    # "in":Ljava/io/FileInputStream;
    .end local v20    # "to":J
    .restart local v3    # "in":Ljava/io/FileInputStream;
    .restart local v4    # "to":J
    :cond_9
    move-object/from16 v18, v3

    move-wide/from16 v20, v4

    .end local v3    # "in":Ljava/io/FileInputStream;
    .end local v4    # "to":J
    .restart local v18    # "in":Ljava/io/FileInputStream;
    .restart local v20    # "to":J
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v14, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2398
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v5, "OK"

    const/4 v3, 0x0

    const/16 v4, 0xc8

    move-object v1, v0

    move-object v2, v8

    move-object v6, v14

    move-object/from16 v7, v18

    invoke-direct/range {v1 .. v7}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    return-object v0

    .line 2399
    :catch_3
    move-exception v0

    :goto_4
    move-object v1, v0

    .line 2400
    .local v1, "e":Ljava/io/IOException;
    :try_start_4
    invoke-virtual/range {v18 .. v18}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_5

    :catch_4
    move-exception v0

    .line 2401
    :goto_5
    throw v1

    .line 2360
    .end local v1    # "e":Ljava/io/IOException;
    .end local v9    # "len":J
    .end local v11    # "from":J
    .end local v13    # "range":Ljava/lang/String;
    .end local v14    # "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v18    # "in":Ljava/io/FileInputStream;
    .end local v19    # "part":Z
    .end local v20    # "to":J
    :cond_a
    :goto_6
    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0

    .line 2359
    :cond_b
    :goto_7
    const/16 v0, 0x193

    invoke-static {v0}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method private static read(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1792
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1793
    .local v0, "in":Ljava/io/InputStream;
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1794
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 1795
    .local v2, "buf":[B
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1796
    .end local v4    # "n":I
    :cond_0
    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1797
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 1796
    return-object v3

    .line 1792
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "buf":[B
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method static realPkg(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "id"    # Ljava/lang/String;

    .line 1415
    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1416
    .local v0, "k":I
    if-gez v0, :cond_0

    move-object v1, p0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method private recent()Lorg/json/JSONArray;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1480
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v1, "usagestats"

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/UsageStatsManager;

    .line 1481
    .local v0, "um":Landroid/app/usage/UsageStatsManager;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1482
    .local v1, "now":J
    const-wide/32 v3, 0x5265c00

    sub-long v3, v1, v3

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v3

    .line 1483
    .local v3, "ev":Landroid/app/usage/UsageEvents;
    new-instance v4, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v4}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 1484
    .local v4, "e":Landroid/app/usage/UsageEvents$Event;
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 1485
    .local v5, "last":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/Long;>;"
    :cond_0
    :goto_0
    invoke-virtual {v3}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1486
    invoke-virtual {v3, v4}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 1487
    invoke-virtual {v4}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_0

    invoke-virtual {v4}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1489
    :cond_1
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->apps()Lorg/json/JSONArray;

    move-result-object v6

    .local v6, "all":Lorg/json/JSONArray;
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 1490
    .local v7, "rows":Lorg/json/JSONArray;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_3

    .line 1491
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 1492
    .local v9, "o":Lorg/json/JSONObject;
    const-string v10, "pkg"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Long;

    .line 1493
    .local v11, "t":Ljava/lang/Long;
    if-nez v11, :cond_2

    goto :goto_2

    .line 1494
    :cond_2
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 1495
    .local v12, "r":Lorg/json/JSONObject;
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v10, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "name"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v10, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t"

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-virtual {v12, v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1496
    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1490
    .end local v9    # "o":Lorg/json/JSONObject;
    .end local v11    # "t":Ljava/lang/Long;
    .end local v12    # "r":Lorg/json/JSONObject;
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1498
    .end local v8    # "i":I
    :cond_3
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1499
    .local v8, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lorg/json/JSONObject;>;"
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_3
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_4

    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 1500
    .end local v9    # "i":I
    :cond_4
    new-instance v9, Lid/desk/launcher/Bridge$15;

    invoke-direct {v9, p0}, Lid/desk/launcher/Bridge$15;-><init>(Lid/desk/launcher/Bridge;)V

    invoke-static {v8, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1503
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    .line 1504
    .local v9, "out":Lorg/json/JSONArray;
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_4
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_5

    const/16 v11, 0x18

    if-ge v10, v11, :cond_5

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 1505
    .end local v10    # "i":I
    :cond_5
    return-object v9
.end method

.method private static remove(Ljava/io/File;)V
    .locals 5
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1771
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    .line 1772
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1771
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1773
    .local v0, "link":Z
    if-eqz v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 1774
    .local v1, "kids":[Ljava/io/File;
    :goto_0
    if-eqz v1, :cond_1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .local v4, "k":Ljava/io/File;
    invoke-static {v4}, Lid/desk/launcher/Bridge;->remove(Ljava/io/File;)V

    .end local v4    # "k":Ljava/io/File;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1775
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1776
    return-void

    .line 1775
    :cond_2
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Gagal menghapus "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private root(Ljava/lang/String;)Z
    .locals 7
    .param p1, "cmd"    # Ljava/lang/String;

    .line 1597
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "su"

    aput-object v3, v2, v0

    const-string v3, "-c"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    aput-object p1, v2, v3

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 1598
    .local v1, "p":Ljava/lang/Process;
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0xf

    invoke-virtual {v1, v5, v6, v2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1599
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 1600
    return v0

    .line 1602
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Process;->exitValue()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_1

    move v0, v4

    :cond_1
    return v0

    .line 1603
    .end local v1    # "p":Ljava/lang/Process;
    :catch_0
    move-exception v1

    .line 1604
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method private roots()Lorg/json/JSONObject;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1627
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 1628
    .local v0, "in":Ljava/io/File;
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1629
    .local v1, "o":Lorg/json/JSONObject;
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "internal"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1630
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1631
    .local v2, "space":Lorg/json/JSONObject;
    invoke-static {v0}, Lid/desk/launcher/Bridge;->space(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1632
    const-string v3, "space"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1633
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "kali.ready"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1634
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "kali/root"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "kali"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1635
    new-instance v3, Ljava/io/File;

    iget-object v5, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v5}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-direct {v3, v5, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "kalifs"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1637
    :cond_0
    new-instance v3, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "download"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1638
    new-instance v3, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "pictures"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1639
    new-instance v3, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "camera"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1640
    new-instance v3, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "video"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1641
    new-instance v3, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "music"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1642
    new-instance v3, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOCUMENTS:Ljava/lang/String;

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "documents"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1643
    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lid/desk/launcher/MainActivity;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v3

    .line 1644
    .local v3, "ext":[Ljava/io/File;
    array-length v4, v3

    const/4 v5, 0x1

    if-le v4, v5, :cond_1

    aget-object v4, v3, v5

    if-eqz v4, :cond_1

    .line 1645
    aget-object v4, v3, v5

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 1646
    .local v4, "p":Ljava/lang/String;
    const-string v6, "/Android/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 1647
    .local v6, "cut":I
    if-lez v6, :cond_1

    .line 1648
    const/4 v7, 0x0

    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const-string v8, "sdcard"

    invoke-virtual {v1, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1649
    aget-object v5, v3, v5

    invoke-static {v5}, Lid/desk/launcher/Bridge;->space(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1652
    .end local v4    # "p":Ljava/lang/String;
    .end local v6    # "cut":I
    :cond_1
    return-object v1
.end method

.method private saveAvatar(Ljava/lang/String;)Ljava/lang/Object;
    .locals 14
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1955
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1956
    .local v0, "src":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1957
    .local v1, "mime":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "image/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, "svg"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 1958
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1959
    .local v2, "o":Landroid/graphics/BitmapFactory$Options;
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1960
    invoke-static {p1, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1961
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const-string v5, "Gambar tidak bisa dibaca"

    if-lez v4, :cond_5

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v4, :cond_5

    .line 1962
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    div-int/lit16 v4, v4, 0x200

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1963
    const/4 v4, 0x0

    iput-boolean v4, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1964
    invoke-static {p1, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 1965
    .local v13, "b":Landroid/graphics/Bitmap;
    if-eqz v13, :cond_4

    .line 1966
    const/4 v5, 0x0

    .line 1968
    .local v5, "deg":I
    :try_start_0
    new-instance v6, Landroid/media/ExifInterface;

    invoke-direct {v6, p1}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    const-string v7, "Orientation"

    invoke-virtual {v6, v7, v3}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1969
    .local v6, "ori":I
    const/4 v7, 0x6

    if-ne v6, v7, :cond_0

    const/16 v4, 0x5a

    goto :goto_0

    :cond_0
    const/4 v7, 0x3

    if-ne v6, v7, :cond_1

    const/16 v4, 0xb4

    goto :goto_0

    :cond_1
    const/16 v7, 0x8

    if-ne v6, v7, :cond_2

    const/16 v4, 0x10e

    :cond_2
    :goto_0
    move v5, v4

    .end local v6    # "ori":I
    goto :goto_1

    .line 1970
    :catch_0
    move-exception v4

    :goto_1
    nop

    .line 1971
    if-eqz v5, :cond_3

    .line 1972
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 1973
    .local v4, "mx":Landroid/graphics/Matrix;
    int-to-float v6, v5

    invoke-virtual {v4, v6}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 1974
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    const/4 v12, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v13

    move-object v11, v4

    invoke-static/range {v6 .. v12}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v13

    .line 1976
    .end local v4    # "mx":Landroid/graphics/Matrix;
    :cond_3
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 1977
    .local v4, "side":I
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    sub-int/2addr v6, v4

    div-int/lit8 v6, v6, 0x2

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    sub-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x2

    invoke-static {v13, v6, v7, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 1978
    .local v6, "sq":Landroid/graphics/Bitmap;
    const/16 v7, 0x100

    invoke-static {v6, v7, v7, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 1979
    .local v7, "out":Landroid/graphics/Bitmap;
    new-instance v8, Ljava/io/FileOutputStream;

    new-instance v9, Ljava/io/File;

    iget-object v10, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v10}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v10

    const-string v11, "avatar.png"

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1980
    .local v8, "fo":Ljava/io/FileOutputStream;
    :try_start_1
    sget-object v9, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v10, 0x64

    invoke-virtual {v7, v9, v10, v8}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 1981
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    return-object v3

    .line 1980
    :catchall_0
    move-exception v3

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    throw v3

    .line 1965
    .end local v4    # "side":I
    .end local v5    # "deg":I
    .end local v6    # "sq":Landroid/graphics/Bitmap;
    .end local v7    # "out":Landroid/graphics/Bitmap;
    .end local v8    # "fo":Ljava/io/FileOutputStream;
    :cond_4
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1961
    .end local v13    # "b":Landroid/graphics/Bitmap;
    :cond_5
    new-instance v3, Ljava/io/IOException;

    invoke-direct {v3, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1957
    .end local v2    # "o":Landroid/graphics/BitmapFactory$Options;
    :cond_6
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Berkas bukan gambar"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private saveFont(Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2008
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2009
    .local v0, "src":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2010
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x1e00000

    cmp-long v1, v1, v3

    if-gtz v1, :cond_3

    .line 2011
    const/4 v1, 0x4

    new-array v2, v1, [B

    .line 2012
    .local v2, "h":[B
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 2014
    .local v3, "in":Ljava/io/InputStream;
    :try_start_0
    invoke-virtual {v3, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-lt v4, v1, :cond_2

    .line 2015
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 2016
    invoke-static {v2}, Lid/desk/launcher/Bridge;->fontExt([B)Ljava/lang/String;

    move-result-object v1

    .line 2017
    .local v1, "ext":Ljava/lang/String;
    if-eqz v1, :cond_1

    .line 2018
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->clearFont()V

    .line 2019
    new-instance v4, Ljava/io/File;

    invoke-direct {p0}, Lid/desk/launcher/Bridge;->fontDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "user."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2020
    .local v4, "out":Ljava/io/File;
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 2021
    .local v5, "i2":Ljava/io/InputStream;
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 2023
    .local v6, "o2":Ljava/io/OutputStream;
    const/high16 v7, 0x10000

    :try_start_1
    new-array v7, v7, [B

    .line 2025
    .local v7, "buf":[B
    :goto_0
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    move v9, v8

    .local v9, "n":I
    if-lez v8, :cond_0

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8, v9}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2026
    .end local v7    # "buf":[B
    .end local v9    # "n":I
    :cond_0
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 2027
    return-object v1

    .line 2026
    :catchall_0
    move-exception v7

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    throw v7

    .line 2017
    .end local v4    # "out":Ljava/io/File;
    .end local v5    # "i2":Ljava/io/InputStream;
    .end local v6    # "o2":Ljava/io/OutputStream;
    :cond_1
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Berkas bukan font yang didukung (TTF, OTF, WOFF, WOFF2)"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 2014
    .end local v1    # "ext":Ljava/lang/String;
    :cond_2
    :try_start_2
    new-instance v1, Ljava/io/IOException;

    const-string v4, "Berkas bukan font"

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v0    # "src":Ljava/io/File;
    .end local v2    # "h":[B
    .end local v3    # "in":Ljava/io/InputStream;
    .end local p1    # "path":Ljava/lang/String;
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2015
    .restart local v0    # "src":Ljava/io/File;
    .restart local v2    # "h":[B
    .restart local v3    # "in":Ljava/io/InputStream;
    .restart local p1    # "path":Ljava/lang/String;
    :catchall_1
    move-exception v1

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    throw v1

    .line 2010
    .end local v2    # "h":[B
    .end local v3    # "in":Ljava/io/InputStream;
    :cond_3
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Font terlalu besar (maks 30 MB)"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2009
    :cond_4
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Berkas font tidak ditemukan"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private saveTermBg(Ljava/lang/String;)Ljava/lang/Object;
    .locals 16
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1929
    move-object/from16 v1, p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    .line 1930
    .local v2, "src":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1931
    .local v3, "mime":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "image/"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "svg"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1932
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v4, v0

    .line 1933
    .local v4, "o":Landroid/graphics/BitmapFactory$Options;
    const/4 v5, 0x1

    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1934
    invoke-static {v1, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1935
    iget v0, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const-string v6, "Gambar tidak bisa dibaca"

    if-lez v0, :cond_5

    iget v0, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v0, :cond_5

    .line 1936
    iget v0, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v7, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    div-int/lit16 v0, v0, 0x500

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1937
    const/4 v0, 0x0

    iput-boolean v0, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1938
    invoke-static {v1, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v14

    .line 1939
    .local v14, "b":Landroid/graphics/Bitmap;
    if-eqz v14, :cond_4

    .line 1941
    :try_start_0
    new-instance v6, Landroid/media/ExifInterface;

    invoke-direct {v6, v1}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    const-string v7, "Orientation"

    invoke-virtual {v6, v7, v5}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v6

    .line 1942
    .local v6, "ori":I
    const/4 v7, 0x6

    if-ne v6, v7, :cond_0

    const/16 v0, 0x5a

    goto :goto_0

    :cond_0
    const/4 v7, 0x3

    if-ne v6, v7, :cond_1

    const/16 v0, 0xb4

    goto :goto_0

    :cond_1
    const/16 v7, 0x8

    if-ne v6, v7, :cond_2

    const/16 v0, 0x10e

    .line 1943
    .local v0, "deg":I
    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 1944
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    move-object v15, v7

    .line 1945
    .local v15, "mx":Landroid/graphics/Matrix;
    int-to-float v7, v0

    invoke-virtual {v15, v7}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 1946
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    const/4 v13, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, v14

    move-object v12, v15

    invoke-static/range {v7 .. v13}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v14, v7

    .end local v14    # "b":Landroid/graphics/Bitmap;
    .local v7, "b":Landroid/graphics/Bitmap;
    goto :goto_1

    .line 1948
    .end local v0    # "deg":I
    .end local v6    # "ori":I
    .end local v7    # "b":Landroid/graphics/Bitmap;
    .end local v15    # "mx":Landroid/graphics/Matrix;
    .restart local v14    # "b":Landroid/graphics/Bitmap;
    :catch_0
    move-exception v0

    :cond_3
    :goto_1
    nop

    .line 1949
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v6, Ljava/io/File;

    move-object/from16 v7, p0

    iget-object v8, v7, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v8}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "termbg.jpg"

    invoke-direct {v6, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v6, v0

    .line 1950
    .local v6, "fo":Ljava/io/FileOutputStream;
    :try_start_1
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v8, 0x58

    invoke-virtual {v14, v0, v8, v6}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 1951
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 1950
    :catchall_0
    move-exception v0

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    throw v0

    .line 1939
    .end local v6    # "fo":Ljava/io/FileOutputStream;
    :cond_4
    move-object/from16 v7, p0

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1935
    .end local v14    # "b":Landroid/graphics/Bitmap;
    :cond_5
    move-object/from16 v7, p0

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1931
    .end local v4    # "o":Landroid/graphics/BitmapFactory$Options;
    :cond_6
    move-object/from16 v7, p0

    new-instance v0, Ljava/io/IOException;

    const-string v4, "Berkas bukan gambar"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private saveWall(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "folder"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1907
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lid/desk/launcher/Bridge;->saveWall(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private saveWall(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Object;
    .locals 5
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "folder"    # Ljava/lang/String;
    .param p3, "force"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1910
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1911
    .local v0, "src":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1912
    .local v1, "mime":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "image/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "video/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_0
    const-string v2, "svg"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1915
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v3}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {v2, v3, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1916
    .local v2, "dir":Ljava/io/File;
    if-nez p3, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v0}, Lid/desk/launcher/WallPrep;->optimized(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1917
    :cond_1
    iget-object v3, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v4, Lid/desk/launcher/Bridge$16;

    invoke-direct {v4, p0}, Lid/desk/launcher/Bridge$16;-><init>(Lid/desk/launcher/Bridge;)V

    invoke-static {v3, v0, v2, v4, p3}, Lid/desk/launcher/WallPrep;->prepare(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lid/desk/launcher/WallPrep$Progress;Z)Ljava/io/File;

    move-result-object v3

    .line 1923
    .local v3, "dst":Ljava/io/File;
    invoke-direct {p0, p2, v3}, Lid/desk/launcher/Bridge;->clearWall(Ljava/lang/String;Ljava/io/File;)V

    .line 1924
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 1913
    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "dst":Ljava/io/File;
    :cond_2
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Berkas bukan gambar atau video"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private smsThread(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 12
    .param p1, "address"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1132
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1133
    .local v0, "out":Lorg/json/JSONArray;
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v1, "content://sms"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v1, 0x3

    new-array v4, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v8, "body"

    aput-object v8, v4, v1

    const/4 v9, 0x1

    const-string v10, "date"

    aput-object v10, v4, v9

    const-string v5, "type"

    const/4 v11, 0x2

    aput-object v5, v4, v11

    new-array v6, v9, [Ljava/lang/String;

    aput-object p1, v6, v1

    const-string v7, "date ASC"

    const-string v5, "address=?"

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1135
    .local v2, "c":Landroid/database/Cursor;
    if-nez v2, :cond_0

    return-object v0

    .line 1137
    :cond_0
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1138
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1139
    .local v3, "o":Lorg/json/JSONObject;
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    const-string v4, ""

    goto :goto_1

    :cond_1
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_1
    invoke-virtual {v3, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1140
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v3, v10, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1141
    const-string v4, "out"

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-ne v5, v11, :cond_2

    move v5, v9

    goto :goto_2

    :cond_2
    move v5, v1

    :goto_2
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1142
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1143
    nop

    .end local v3    # "o":Lorg/json/JSONObject;
    goto :goto_0

    .line 1144
    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1145
    return-object v0

    .line 1144
    :catchall_0
    move-exception v1

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v1
.end method

.method private smsThreads()Lorg/json/JSONArray;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1111
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1112
    .local v0, "out":Lorg/json/JSONArray;
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v1}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v1, "content://sms"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v1, 0x3

    new-array v4, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v8, "address"

    aput-object v8, v4, v1

    const/4 v9, 0x1

    const-string v10, "body"

    aput-object v10, v4, v9

    const/4 v11, 0x2

    const-string v12, "date"

    aput-object v12, v4, v11

    const/4 v6, 0x0

    const-string v7, "date DESC"

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1114
    .local v2, "c":Landroid/database/Cursor;
    if-nez v2, :cond_0

    return-object v0

    .line 1115
    :cond_0
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1117
    .local v3, "seen":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/16 v5, 0x3c

    if-ge v4, v5, :cond_4

    .line 1118
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, ""

    if-nez v4, :cond_1

    move-object v4, v5

    goto :goto_1

    :cond_1
    :try_start_1
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1119
    .local v4, "addr":Ljava/lang/String;
    :goto_1
    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 1120
    :cond_2
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1121
    .local v6, "o":Lorg/json/JSONObject;
    invoke-virtual {v6, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1122
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_3

    goto :goto_2

    :cond_3
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    :goto_2
    invoke-virtual {v6, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1123
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    invoke-virtual {v6, v12, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1124
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1125
    nop

    .end local v4    # "addr":Ljava/lang/String;
    .end local v6    # "o":Lorg/json/JSONObject;
    goto :goto_0

    .line 1126
    :cond_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1127
    return-object v0

    .line 1126
    :catchall_0
    move-exception v1

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v1
.end method

.method private static space(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 4
    .param p0, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1656
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "total"

    invoke-virtual {p0}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "free"

    invoke-virtual {p0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private start(Landroid/content/Intent;)V
    .locals 1
    .param p1, "i"    # Landroid/content/Intent;

    .line 1386
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1387
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0, p1}, Lid/desk/launcher/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 1388
    return-void
.end method

.method private status()Lorg/json/JSONObject;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1550
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1551
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Lid/desk/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 1552
    .local v1, "b":Landroid/content/Intent;
    const/16 v2, 0x64

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 1553
    const-string v5, "level"

    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    mul-int/2addr v5, v2

    .line 1554
    const-string v6, "scale"

    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    div-int/2addr v5, v6

    .line 1553
    const-string v6, "battery"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1555
    const-string v5, "plugged"

    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    if-eqz v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    const-string v6, "charging"

    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1557
    :cond_1
    iget-object v5, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v6, "audio"

    invoke-virtual {v5, v6}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/media/AudioManager;

    .line 1558
    .local v5, "am":Landroid/media/AudioManager;
    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v7

    mul-int/2addr v7, v2

    .line 1559
    invoke-virtual {v5, v6}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr v7, v2

    .line 1558
    const-string v2, "volume"

    invoke-virtual {v0, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1560
    new-instance v2, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1561
    .local v2, "s":Landroid/os/StatFs;
    iget-object v6, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v6}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v7, "screen_brightness"

    const/4 v8, -0x1

    invoke-static {v6, v7, v8}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v6

    .line 1562
    .local v6, "raw":I
    if-gez v6, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v6}, Lid/desk/launcher/Brightness;->toPercent(I)I

    move-result v8

    :goto_1
    const-string v7, "bright"

    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1563
    const-string v7, "total"

    invoke-virtual {v2}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v8

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1564
    const-string v7, "free"

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v8

    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1565
    iget-object v7, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v7}, Lid/desk/launcher/Backup;->storageAccess(Landroid/content/Context;)Z

    move-result v7

    .line 1566
    .local v7, "access":Z
    const-string v8, "access"

    invoke-virtual {v0, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1567
    iget-object v8, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v8}, Lid/desk/launcher/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "wifi"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/wifi/WifiManager;

    .line 1568
    .local v8, "wf":Landroid/net/wifi/WifiManager;
    const-string v10, "a11y"

    invoke-direct {p0}, Lid/desk/launcher/Bridge;->a11yOn()Z

    move-result v11

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1569
    const-string v10, "naccess"

    invoke-direct {p0}, Lid/desk/launcher/Bridge;->mediaAccess()Z

    move-result v11

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1570
    iget-object v10, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v11, "android.permission.CAMERA"

    invoke-virtual {v10, v11}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v10

    if-nez v10, :cond_3

    move v10, v4

    goto :goto_2

    :cond_3
    move v10, v3

    :goto_2
    const-string v11, "cam"

    invoke-virtual {v0, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1571
    iget-object v10, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-static {v10}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v10

    const-string v11, "wsettings"

    invoke-virtual {v0, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1572
    sget v10, Lid/desk/launcher/NotifAccess;->trackState:I

    if-ne v10, v4, :cond_4

    move v10, v4

    goto :goto_3

    :cond_4
    move v10, v3

    :goto_3
    const-string v11, "track"

    invoke-virtual {v0, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1573
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v10

    if-eqz v10, :cond_5

    move v3, v4

    :cond_5
    invoke-virtual {v0, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1574
    const-string v3, "bluetooth_on"

    invoke-direct {p0, v3}, Lid/desk/launcher/Bridge;->global(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "bt"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1575
    const-string v3, "mobile_data"

    invoke-direct {p0, v3}, Lid/desk/launcher/Bridge;->global(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "data"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1576
    const-string v3, "airplane_mode_on"

    invoke-direct {p0, v3}, Lid/desk/launcher/Bridge;->global(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "plane"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1577
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->torchInit()Ljava/lang/String;

    .line 1578
    const-string v3, "torch"

    iget-boolean v4, p0, Lid/desk/launcher/Bridge;->torchOn:Z

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1579
    return-object v0
.end method

.method private still(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 18
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "wq"    # Ljava/lang/String;

    .line 2412
    move-object/from16 v1, p1

    const/16 v2, 0x194

    if-nez v1, :cond_0

    :try_start_0
    invoke-static {v2}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0

    .line 2413
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v3, v0

    .line 2414
    .local v3, "f":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_1

    goto/16 :goto_9

    .line 2415
    :cond_1
    const/16 v4, 0x500

    .line 2416
    .local v4, "maxW":I
    :try_start_1
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v4, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2417
    :goto_0
    const/16 v0, 0x1000

    :try_start_2
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v5, 0x40

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v4, v0

    .line 2418
    const/4 v5, 0x0

    .line 2419
    .local v5, "b":Landroid/graphics/Bitmap;
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "video/"

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v6, 0x1

    if-eqz v0, :cond_3

    .line 2420
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v7, v0

    .line 2422
    .local v7, "mr":Landroid/media/MediaMetadataRetriever;
    :try_start_3
    invoke-virtual {v7, v1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 2423
    const/16 v0, 0x9

    invoke-virtual {v7, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    .line 2424
    .local v0, "d":Ljava/lang/String;
    if-nez v0, :cond_2

    const-wide/16 v8, 0x0

    goto :goto_1

    :cond_2
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    mul-long/2addr v8, v10

    .line 2425
    .local v8, "dur":J
    :goto_1
    const-wide/16 v10, 0x2

    div-long v10, v8, v10

    const-wide/32 v12, 0xf4240

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    const/4 v12, 0x2

    invoke-virtual {v7, v10, v11, v12}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime(JI)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v5, v10

    .line 2427
    .end local v0    # "d":Ljava/lang/String;
    .end local v8    # "dur":J
    :try_start_4
    invoke-virtual {v7}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 2428
    nop

    .line 2429
    .end local v7    # "mr":Landroid/media/MediaMetadataRetriever;
    :goto_2
    goto/16 :goto_7

    .line 2427
    .restart local v7    # "mr":Landroid/media/MediaMetadataRetriever;
    :catchall_0
    move-exception v0

    move-object v6, v0

    :try_start_5
    invoke-virtual {v7}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catch_2
    move-exception v0

    .line 2428
    :goto_3
    nop

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "wq":Ljava/lang/String;
    :try_start_6
    throw v6

    .line 2430
    .end local v7    # "mr":Landroid/media/MediaMetadataRetriever;
    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "wq":Ljava/lang/String;
    :cond_3
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v7, v0

    .line 2431
    .local v7, "o":Landroid/graphics/BitmapFactory$Options;
    iput-boolean v6, v7, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2432
    invoke-static {v1, v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 2433
    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v0, :cond_b

    iget v0, v7, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v0, :cond_4

    goto/16 :goto_8

    .line 2434
    :cond_4
    const/4 v0, 0x1

    .line 2435
    .local v0, "s":I
    :goto_4
    iget v8, v7, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v9, v0, 0x2

    div-int/2addr v8, v9

    if-lt v8, v4, :cond_5

    mul-int/lit8 v0, v0, 0x2

    goto :goto_4

    .line 2436
    :cond_5
    const/4 v8, 0x0

    move-object v15, v5

    move v5, v0

    .end local v0    # "s":I
    .local v5, "s":I
    .local v8, "i":I
    .local v15, "b":Landroid/graphics/Bitmap;
    :goto_5
    const/16 v0, 0x8

    if-ge v8, v0, :cond_7

    if-nez v15, :cond_7

    .line 2437
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    move-object v9, v0

    .line 2438
    .local v9, "d":Landroid/graphics/BitmapFactory$Options;
    iput v5, v9, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 2439
    :try_start_7
    invoke-static {v1, v9}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .end local v15    # "b":Landroid/graphics/Bitmap;
    .local v0, "b":Landroid/graphics/Bitmap;
    move-object v15, v0

    goto :goto_6

    .end local v0    # "b":Landroid/graphics/Bitmap;
    .restart local v15    # "b":Landroid/graphics/Bitmap;
    :catch_3
    move-exception v0

    move-object v10, v0

    move-object v0, v10

    .local v0, "e":Ljava/lang/OutOfMemoryError;
    const/4 v10, 0x0

    move-object v15, v10

    .line 2440
    .end local v0    # "e":Ljava/lang/OutOfMemoryError;
    :goto_6
    if-nez v15, :cond_6

    mul-int/lit8 v5, v5, 0x2

    .line 2436
    .end local v9    # "d":Landroid/graphics/BitmapFactory$Options;
    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 2442
    .end local v8    # "i":I
    :cond_7
    :try_start_8
    invoke-static/range {p1 .. p1}, Lid/desk/launcher/WallPrep;->exifDeg(Ljava/lang/String;)I

    move-result v0

    .line 2443
    .local v0, "deg":I
    if-eqz v15, :cond_8

    if-eqz v0, :cond_8

    .line 2444
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    move-object v14, v8

    .line 2445
    .local v14, "mx":Landroid/graphics/Matrix;
    int-to-float v8, v0

    invoke-virtual {v14, v8}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 2446
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    const/16 v16, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v8, v15

    move-object v13, v14

    move-object/from16 v17, v14

    .end local v14    # "mx":Landroid/graphics/Matrix;
    .local v17, "mx":Landroid/graphics/Matrix;
    move/from16 v14, v16

    invoke-static/range {v8 .. v14}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v8

    move-object v5, v8

    .end local v15    # "b":Landroid/graphics/Bitmap;
    .local v8, "b":Landroid/graphics/Bitmap;
    goto :goto_7

    .line 2449
    .end local v0    # "deg":I
    .end local v5    # "s":I
    .end local v7    # "o":Landroid/graphics/BitmapFactory$Options;
    .end local v8    # "b":Landroid/graphics/Bitmap;
    .end local v17    # "mx":Landroid/graphics/Matrix;
    .restart local v15    # "b":Landroid/graphics/Bitmap;
    :cond_8
    move-object v5, v15

    .end local v15    # "b":Landroid/graphics/Bitmap;
    .local v5, "b":Landroid/graphics/Bitmap;
    :goto_7
    if-nez v5, :cond_9

    invoke-static {v2}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0

    .line 2450
    :cond_9
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-le v0, v4, :cond_a

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-long v7, v0

    int-to-long v9, v4

    mul-long/2addr v7, v9

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-long v9, v0

    div-long/2addr v7, v9

    long-to-int v0, v7

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v5, v4, v0, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v5, v0

    .line 2451
    :cond_a
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2452
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x58

    invoke-virtual {v5, v6, v7, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 2453
    new-instance v6, Landroid/webkit/WebResourceResponse;

    const-string v9, "image/jpeg"

    const-string v12, "OK"

    invoke-static {}, Lid/desk/launcher/Bridge;->noCache()Ljava/util/Map;

    move-result-object v13

    new-instance v14, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    invoke-direct {v14, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const/4 v10, 0x0

    const/16 v11, 0xc8

    move-object v8, v6

    invoke-direct/range {v8 .. v14}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v6

    .line 2433
    .end local v0    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v7    # "o":Landroid/graphics/BitmapFactory$Options;
    :cond_b
    :goto_8
    invoke-static {v2}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0

    .line 2414
    .end local v4    # "maxW":I
    .end local v5    # "b":Landroid/graphics/Bitmap;
    .end local v7    # "o":Landroid/graphics/BitmapFactory$Options;
    :cond_c
    :goto_9
    invoke-static {v2}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    return-object v0

    .line 2454
    .end local v3    # "f":Ljava/io/File;
    :catchall_1
    move-exception v0

    .line 2455
    .local v0, "e":Ljava/lang/Throwable;
    invoke-static {v2}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v2

    return-object v2
.end method

.method private stored(Ljava/io/File;)Landroid/webkit/WebResourceResponse;
    .locals 8
    .param p1, "f"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2040
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    .line 2041
    :cond_0
    new-instance v0, Landroid/webkit/WebResourceResponse;

    invoke-static {}, Lid/desk/launcher/Bridge;->noCache()Ljava/util/Map;

    move-result-object v6

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v2, "image/png"

    const/4 v3, 0x0

    const/16 v4, 0xc8

    const-string v5, "OK"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v0

    .line 2040
    :cond_1
    :goto_0
    const/16 v0, 0x194

    invoke-static {v0}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method private svc()Lid/desk/launcher/NotifAccess;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1536
    sget-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    .line 1537
    .local v0, "n":Lid/desk/launcher/NotifAccess;
    if-nez v0, :cond_0

    invoke-direct {p0}, Lid/desk/launcher/Bridge;->a11yOn()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x14

    if-ge v1, v2, :cond_0

    sget-object v2, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    move-object v0, v2

    if-nez v2, :cond_0

    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1538
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private declared-synchronized torchInit()Ljava/lang/String;
    .locals 10

    monitor-enter p0

    .line 1189
    :try_start_0
    iget-boolean v0, p0, Lid/desk/launcher/Bridge;->torchReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Bridge;->torchId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1190
    .end local p0    # "this":Lid/desk/launcher/Bridge;
    :cond_0
    const/4 v0, 0x1

    :try_start_1
    iput-boolean v0, p0, Lid/desk/launcher/Bridge;->torchReady:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1192
    :try_start_2
    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v2, "camera"

    invoke-virtual {v1, v2}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    .line 1193
    .local v1, "cm":Landroid/hardware/camera2/CameraManager;
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .line 1194
    .local v5, "id":Ljava/lang/String;
    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    .line 1195
    .local v6, "c":Landroid/hardware/camera2/CameraCharacteristics;
    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->FLASH_INFO_AVAILABLE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    .line 1196
    .local v7, "f":Ljava/lang/Boolean;
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 1197
    .local v8, "lens":Ljava/lang/Integer;
    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_2

    iget-object v9, p0, Lid/desk/launcher/Bridge;->torchId:Ljava/lang/String;

    if-eqz v9, :cond_1

    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ne v9, v0, :cond_2

    :cond_1
    iput-object v5, p0, Lid/desk/launcher/Bridge;->torchId:Ljava/lang/String;

    .line 1193
    .end local v5    # "id":Ljava/lang/String;
    .end local v6    # "c":Landroid/hardware/camera2/CameraCharacteristics;
    .end local v7    # "f":Ljava/lang/Boolean;
    .end local v8    # "lens":Ljava/lang/Integer;
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1199
    :cond_3
    iget-object v0, p0, Lid/desk/launcher/Bridge;->torchId:Ljava/lang/String;

    if-eqz v0, :cond_4

    new-instance v0, Lid/desk/launcher/Bridge$14;

    invoke-direct {v0, p0}, Lid/desk/launcher/Bridge$14;-><init>(Lid/desk/launcher/Bridge;)V

    new-instance v2, Landroid/os/Handler;

    .line 1201
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1199
    invoke-virtual {v1, v0, v2}, Landroid/hardware/camera2/CameraManager;->registerTorchCallback(Landroid/hardware/camera2/CameraManager$TorchCallback;Landroid/os/Handler;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1202
    .end local v1    # "cm":Landroid/hardware/camera2/CameraManager;
    :cond_4
    goto :goto_1

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    :try_start_3
    iput-object v1, p0, Lid/desk/launcher/Bridge;->torchId:Ljava/lang/String;

    .line 1203
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    iget-object v0, p0, Lid/desk/launcher/Bridge;->torchId:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 1188
    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method private static trashDir()Ljava/io/File;
    .locals 3

    .line 1779
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, ".DeskTrash"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1780
    .local v0, "t":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1781
    :cond_0
    return-object v0
.end method

.method private static unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 8
    .param p0, "dir"    # Ljava/io/File;
    .param p1, "name"    # Ljava/lang/String;

    .line 1732
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1733
    .local v0, "f":Ljava/io/File;
    const/16 v1, 0x2e

    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 1734
    .local v1, "dot":I
    if-lez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, p1

    .line 1735
    .local v2, "base":Ljava/lang/String;
    :goto_0
    if-lez v1, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string v3, ""

    .line 1736
    .local v3, "ext":Ljava/lang/String;
    :goto_1
    const/4 v4, 0x2

    .local v4, "n":I
    :goto_2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 1737
    .end local v4    # "n":I
    :cond_2
    return-object v0
.end method

.method private userFont()Landroid/webkit/WebResourceResponse;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2031
    invoke-direct {p0}, Lid/desk/launcher/Bridge;->fontDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 2032
    .local v0, "fs":[Ljava/io/File;
    if-eqz v0, :cond_4

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_2

    .line 2033
    :cond_0
    const/4 v1, 0x0

    aget-object v1, v0, v1

    .line 2034
    .local v1, "f":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 2035
    .local v2, "n":Ljava/lang/String;
    const-string v3, ".otf"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "font/otf"

    :goto_0
    move-object v5, v3

    goto :goto_1

    :cond_1
    const-string v3, ".woff2"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "font/woff2"

    goto :goto_0

    :cond_2
    const-string v3, ".woff"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "font/woff"

    goto :goto_0

    :cond_3
    const-string v3, "font/ttf"

    goto :goto_0

    .line 2036
    .local v5, "mime":Ljava/lang/String;
    :goto_1
    new-instance v3, Landroid/webkit/WebResourceResponse;

    invoke-static {}, Lid/desk/launcher/Bridge;->noCache()Ljava/util/Map;

    move-result-object v9

    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v6, 0x0

    const/16 v7, 0xc8

    const-string v8, "OK"

    move-object v4, v3

    invoke-direct/range {v4 .. v10}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v3

    .line 2032
    .end local v1    # "f":Ljava/io/File;
    .end local v2    # "n":Ljava/lang/String;
    .end local v5    # "mime":Ljava/lang/String;
    :cond_4
    :goto_2
    const/16 v1, 0x194

    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1
.end method

.method private userOf(Ljava/lang/String;)Landroid/os/UserHandle;
    .locals 5
    .param p1, "id"    # Ljava/lang/String;

    .line 1420
    const/16 v0, 0x40

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1421
    .local v0, "k":I
    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    .line 1423
    :cond_0
    :try_start_0
    iget-object v2, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v3, "user"

    invoke-virtual {v2, v3}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserManager;

    .line 1424
    .local v2, "um":Landroid/os/UserManager;
    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/os/UserManager;->getUserForSerialNumber(J)Landroid/os/UserHandle;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    .line 1425
    .end local v2    # "um":Landroid/os/UserManager;
    :catchall_0
    move-exception v2

    .line 1426
    .local v2, "e":Ljava/lang/Throwable;
    return-object v1
.end method

.method private static write(Ljava/io/File;Ljava/lang/String;)V
    .locals 3
    .param p0, "f"    # Ljava/io/File;
    .param p1, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1801
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1802
    .local v0, "out":Ljava/io/OutputStream;
    :try_start_0
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1803
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 1804
    .end local v0    # "out":Ljava/io/OutputStream;
    return-void

    .line 1801
    .restart local v0    # "out":Ljava/io/OutputStream;
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method private static yn(Z)Ljava/lang/String;
    .locals 1
    .param p0, "b"    # Z

    .line 1169
    if-eqz p0, :cond_0

    const-string v0, "on"

    goto :goto_0

    :cond_0
    const-string v0, "off"

    :goto_0
    return-object v0
.end method


# virtual methods
.method public call(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "id"    # I
    .param p2, "method"    # Ljava/lang/String;
    .param p3, "args"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 86
    iget-object v0, p0, Lid/desk/launcher/Bridge;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lid/desk/launcher/Bridge$2;

    invoke-direct {v1, p0, p2, p3, p1}, Lid/desk/launcher/Bridge$2;-><init>(Lid/desk/launcher/Bridge;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 105
    return-void
.end method

.method declared-synchronized ctlStart()V
    .locals 3

    monitor-enter p0

    .line 1158
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Bridge;->ctlSrv:Lid/desk/launcher/DeskCtl;

    if-nez v0, :cond_0

    new-instance v0, Lid/desk/launcher/DeskCtl;

    iget-object v1, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    new-instance v2, Lid/desk/launcher/Bridge$13;

    invoke-direct {v2, p0}, Lid/desk/launcher/Bridge$13;-><init>(Lid/desk/launcher/Bridge;)V

    invoke-direct {v0, v1, v2}, Lid/desk/launcher/DeskCtl;-><init>(Landroid/content/Context;Lid/desk/launcher/DeskCtl$Exec;)V

    iput-object v0, p0, Lid/desk/launcher/Bridge;->ctlSrv:Lid/desk/launcher/DeskCtl;

    .line 1161
    .end local p0    # "this":Lid/desk/launcher/Bridge;
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/Bridge;->ctlSrv:Lid/desk/launcher/DeskCtl;

    invoke-virtual {v0}, Lid/desk/launcher/DeskCtl;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1157
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 1162
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 1163
    monitor-exit p0

    return-void
.end method

.method declared-synchronized ctlStop()V
    .locals 1

    monitor-enter p0

    .line 1165
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Bridge;->ctlSrv:Lid/desk/launcher/DeskCtl;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Bridge;->ctlSrv:Lid/desk/launcher/DeskCtl;

    invoke-virtual {v0}, Lid/desk/launcher/DeskCtl;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local p0    # "this":Lid/desk/launcher/Bridge;
    :cond_0
    monitor-exit p0

    return-void

    .line 1165
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getPref(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "k"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 70
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v1, "desk"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method serve(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 12
    .param p1, "r"    # Landroid/webkit/WebResourceRequest;

    .line 2284
    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    .line 2286
    .local v0, "u":Landroid/net/Uri;
    const/16 v1, 0x194

    :try_start_0
    const-string v2, "desk.local"

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_3

    .line 2288
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 2289
    .local v2, "q":Ljava/lang/String;
    :goto_0
    const-string v4, "cdn.jsdelivr.net"

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "GET"

    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "https"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "/npm/three@0.147.0/"

    .line 2290
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "/gh/lihaohong6/BlueArchiveModels@"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    return-object v3

    .line 2291
    :cond_2
    const-string v4, "vps-chatapp.tokenkoding.xyz"

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_otpgo

    return-object v3

    :cond_otpgo
    const/16 v3, 0x193

    invoke-static {v3}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2293
    .end local v2    # "q":Ljava/lang/String;
    :cond_3
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 2294
    .local v2, "p":Ljava/lang/String;
    const-string v4, "/icon"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_6

    .line 2295
    const-string v3, "pkg"

    invoke-virtual {v0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2297
    .local v3, "ipkg":Ljava/lang/String;
    const/16 v4, 0x40

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_5

    .line 2298
    invoke-direct {p0, v3}, Lid/desk/launcher/Bridge;->cloneInfo(Ljava/lang/String;)Landroid/content/pm/LauncherActivityInfo;

    move-result-object v4

    .line 2299
    .local v4, "li":Landroid/content/pm/LauncherActivityInfo;
    if-nez v4, :cond_4

    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2300
    :cond_4
    invoke-virtual {v4, v5}, Landroid/content/pm/LauncherActivityInfo;->getBadgedIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    move-object v4, v6

    .line 2301
    .local v4, "d":Landroid/graphics/drawable/Drawable;
    goto :goto_1

    .end local v4    # "d":Landroid/graphics/drawable/Drawable;
    :cond_5
    iget-object v4, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 2302
    .restart local v4    # "d":Landroid/graphics/drawable/Drawable;
    :goto_1
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v7, 0x80

    invoke-static {v7, v7, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 2303
    .local v6, "b":Landroid/graphics/Bitmap;
    invoke-virtual {v4, v5, v5, v7, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 2304
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 2305
    invoke-static {v6}, Lid/desk/launcher/Bridge;->png(Landroid/graphics/Bitmap;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2307
    .end local v3    # "ipkg":Ljava/lang/String;
    .end local v4    # "d":Landroid/graphics/drawable/Drawable;
    .end local v6    # "b":Landroid/graphics/Bitmap;
    :cond_6
    const-string v4, "/thumb"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "path"

    const/4 v7, 0x1

    if-eqz v4, :cond_9

    .line 2308
    :try_start_1
    invoke-virtual {v0, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2310
    .local v3, "path":Ljava/lang/String;
    invoke-static {v3}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "video/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 2311
    invoke-static {v3, v7}, Landroid/media/ThumbnailUtils;->createVideoThumbnail(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v4

    .local v4, "b":Landroid/graphics/Bitmap;
    goto :goto_2

    .line 2313
    .end local v4    # "b":Landroid/graphics/Bitmap;
    :cond_7
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 2314
    .local v4, "o":Landroid/graphics/BitmapFactory$Options;
    iput-boolean v7, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2315
    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 2316
    iget v6, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v8, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    div-int/lit16 v6, v6, 0xc8

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v4, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 2317
    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2318
    invoke-static {v3, v4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5

    move-object v4, v5

    .line 2320
    .local v4, "b":Landroid/graphics/Bitmap;
    :goto_2
    if-nez v4, :cond_8

    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    goto :goto_3

    :cond_8
    invoke-static {v4}, Lid/desk/launcher/Bridge;->png(Landroid/graphics/Bitmap;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    :goto_3
    return-object v1

    .line 2322
    .end local v3    # "path":Ljava/lang/String;
    .end local v4    # "b":Landroid/graphics/Bitmap;
    :cond_9
    const-string v4, "/still"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {v0, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "w"

    invoke-virtual {v0, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lid/desk/launcher/Bridge;->still(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2323
    :cond_a
    const-string v4, "/userfont"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-direct {p0}, Lid/desk/launcher/Bridge;->userFont()Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2324
    :cond_b
    const-string v4, "/bfont"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v5, "font/ttf"

    const-string v8, "n"

    if-eqz v4, :cond_e

    .line 2325
    :try_start_2
    invoke-virtual {v0, v8}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2326
    .local v4, "n":Ljava/lang/String;
    if-eqz v4, :cond_d

    const-string v6, "[A-Za-z0-9._-]{1,60}\\.ttf"

    invoke-virtual {v4, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    goto :goto_4

    .line 2327
    :cond_c
    new-instance v6, Landroid/webkit/WebResourceResponse;

    iget-object v7, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v7}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "fonts/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v6, v5, v3, v7}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v6

    .line 2326
    :cond_d
    :goto_4
    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2329
    .end local v4    # "n":Ljava/lang/String;
    :cond_e
    const-string v4, "/termbg"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 2330
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "termbg.jpg"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2331
    .local v3, "tb":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_f

    goto :goto_5

    .line 2332
    :cond_f
    new-instance v4, Landroid/webkit/WebResourceResponse;

    const-string v6, "image/jpeg"

    const-string v9, "OK"

    invoke-static {}, Lid/desk/launcher/Bridge;->noCache()Ljava/util/Map;

    move-result-object v10

    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v7, 0x0

    const/16 v8, 0xc8

    move-object v5, v4

    invoke-direct/range {v5 .. v11}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v4

    .line 2331
    :cond_10
    :goto_5
    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2334
    .end local v3    # "tb":Ljava/io/File;
    :cond_11
    const-string v4, "/avatar"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v4}, Lid/desk/launcher/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "avatar.png"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lid/desk/launcher/Bridge;->stored(Ljava/io/File;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2335
    :cond_12
    const-string v4, "/favicon"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    const-string v3, "host"

    invoke-virtual {v0, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lid/desk/launcher/Bridge;->favicon(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2336
    :cond_13
    const-string v4, "/wallimg"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 2337
    invoke-virtual {v0, v8}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2338
    .restart local v4    # "n":Ljava/lang/String;
    if-eqz v4, :cond_15

    const-string v5, "d[1-9]"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_14

    goto :goto_6

    .line 2339
    :cond_14
    new-instance v5, Landroid/webkit/WebResourceResponse;

    const-string v6, "image/jpeg"

    iget-object v7, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    invoke-virtual {v7}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "walls/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".jpg"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v5, v6, v3, v7}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v5

    .line 2338
    :cond_15
    :goto_6
    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2341
    .end local v4    # "n":Ljava/lang/String;
    :cond_16
    const-string v3, "/raw"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    new-instance v3, Ljava/io/File;

    invoke-virtual {v0, v6}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v3}, Lid/desk/launcher/Bridge;->raw(Landroid/webkit/WebResourceRequest;Ljava/io/File;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2342
    :cond_17
    invoke-virtual {v2, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 2343
    .local v3, "name":Ljava/lang/String;
    const-string v4, "index.html"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    const-string v4, "text/html"

    invoke-direct {p0, v3, v4}, Lid/desk/launcher/Bridge;->asset(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2344
    :cond_18
    const-string v4, "style.css"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v6, "text/css"

    if-eqz v4, :cond_19

    :try_start_3
    invoke-direct {p0, v3, v6}, Lid/desk/launcher/Bridge;->asset(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2345
    :cond_19
    const-string v4, "app.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "lock.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "chars.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "pets.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "voice.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "viz.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "term.js"

    .line 2346
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "data.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "adb.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "panel.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "nr.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "langs.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "xterm.js"

    .line 2347
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    const-string v4, "addon-fit.js"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    goto :goto_8

    .line 2348
    :cond_1a
    const-string v4, "suara_orang/[A-Za-z0-9_-]+\\.wav"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_voice

    const-string v4, "audio/wav"

    invoke-direct {p0, v3, v4}, Lid/desk/launcher/Bridge;->asset(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    :cond_voice
    const-string v4, "f_[a-z]+\\.ttf"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-direct {p0, v3, v5}, Lid/desk/launcher/Bridge;->asset(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2349
    :cond_1b
    const-string v4, "lock.css"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d

    const-string v4, "term.css"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d

    const-string v4, "xterm.css"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_7

    .line 2350
    :cond_1c
    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2349
    :cond_1d
    :goto_7
    invoke-direct {p0, v3, v6}, Lid/desk/launcher/Bridge;->asset(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1

    .line 2347
    :cond_1e
    :goto_8
    const-string v4, "application/javascript"

    invoke-direct {p0, v3, v4}, Lid/desk/launcher/Bridge;->asset(Ljava/lang/String;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-object v1

    .line 2351
    .end local v2    # "p":Ljava/lang/String;
    .end local v3    # "name":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 2352
    .local v2, "e":Ljava/lang/Exception;
    invoke-static {v1}, Lid/desk/launcher/Bridge;->empty(I)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1
.end method

.method public setPref(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "k"    # Ljava/lang/String;
    .param p2, "v"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 75
    iget-object v0, p0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    const-string v1, "desk"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 76
    return-void
.end method

.method vizStop()V
    .locals 1

    .line 65
    iget-object v0, p0, Lid/desk/launcher/Bridge;->viz:Lid/desk/launcher/AudioViz;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Bridge;->viz:Lid/desk/launcher/AudioViz;

    invoke-virtual {v0}, Lid/desk/launcher/AudioViz;->stop()V

    :cond_0
    return-void
.end method

.method public webRect(Ljava/lang/String;ZFFFFFFFF)V
    .locals 12
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "on"    # Z
    .param p3, "x"    # F
    .param p4, "y"    # F
    .param p5, "w"    # F
    .param p6, "h"    # F
    .param p7, "cx"    # F
    .param p8, "cy"    # F
    .param p9, "cw"    # F
    .param p10, "ch"    # F
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 81
    move-object v0, p0

    iget-object v1, v0, Lid/desk/launcher/Bridge;->act:Lid/desk/launcher/MainActivity;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-virtual/range {v1 .. v11}, Lid/desk/launcher/MainActivity;->webWinRect(Ljava/lang/String;ZFFFFFFFF)V

    .line 82
    return-void
.end method
