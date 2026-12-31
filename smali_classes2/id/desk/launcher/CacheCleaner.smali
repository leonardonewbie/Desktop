.class final Lid/desk/launcher/CacheCleaner;
.super Ljava/lang/Object;
.source "CacheCleaner.java"


# static fields
.field private static final CACHE:[Ljava/lang/String;

.field private static final DATA:[Ljava/lang/String;

.field private static final H:Landroid/os/Handler;

.field private static final OK:[Ljava/lang/String;

.field private static final STORAGE:[Ljava/lang/String;

.field private static final TICK:Ljava/lang/Runnable;

.field private static asked:Z

.field private static current:Ljava/lang/String;

.field private static delay:I

.field private static done:I

.field private static freeBefore:J

.field private static freed:J

.field private static index:I

.field private static mode:Ljava/lang/String;

.field private static final queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static running:Z

.field private static skipped:I

.field private static step:I

.field private static stopBtn:Landroid/widget/Button;

.field private static svc:Lid/desk/launcher/NotifAccess;

.field private static tries:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    .line 25
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "Hapus data"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "Clear data"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sput-object v1, Lid/desk/launcher/CacheCleaner;->DATA:[Ljava/lang/String;

    .line 26
    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v5, "Bersihkan cache"

    aput-object v5, v2, v3

    const-string v5, "Hapus cache"

    aput-object v5, v2, v4

    const-string v5, "Clear cache"

    aput-object v5, v2, v0

    sput-object v2, Lid/desk/launcher/CacheCleaner;->CACHE:[Ljava/lang/String;

    .line 27
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "Penyimpanan"

    aput-object v5, v2, v3

    const-string v5, "Penyimpanan & cache"

    aput-object v5, v2, v4

    const-string v5, "Storage"

    aput-object v5, v2, v0

    const-string v5, "Storage & cache"

    aput-object v5, v2, v1

    sput-object v2, Lid/desk/launcher/CacheCleaner;->STORAGE:[Ljava/lang/String;

    .line 28
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "OK"

    aput-object v1, v0, v3

    const-string v1, "Oke"

    aput-object v1, v0, v4

    sput-object v0, Lid/desk/launcher/CacheCleaner;->OK:[Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    .line 35
    const-string v0, ""

    sput-object v0, Lid/desk/launcher/CacheCleaner;->current:Ljava/lang/String;

    const-string v0, "cache"

    sput-object v0, Lid/desk/launcher/CacheCleaner;->mode:Ljava/lang/String;

    .line 71
    new-instance v0, Lid/desk/launcher/CacheCleaner$3;

    invoke-direct {v0}, Lid/desk/launcher/CacheCleaner$3;-><init>()V

    sput-object v0, Lid/desk/launcher/CacheCleaner;->TICK:Ljava/lang/Runnable;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    .line 23
    sget-boolean v0, Lid/desk/launcher/CacheCleaner;->running:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .locals 0
    .param p0, "x0"    # Z

    .line 23
    sput-boolean p0, Lid/desk/launcher/CacheCleaner;->running:Z

    return p0
.end method

.method static synthetic access$100()Ljava/util/List;
    .locals 1

    .line 23
    sget-object v0, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1002(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 23
    sput p0, Lid/desk/launcher/CacheCleaner;->skipped:I

    return p0
.end method

.method static synthetic access$1100()V
    .locals 0

    .line 23
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->showStop()V

    return-void
.end method

.method static synthetic access$1200()V
    .locals 0

    .line 23
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->open()V

    return-void
.end method

.method static synthetic access$1300()V
    .locals 0

    .line 23
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->finish()V

    return-void
.end method

.method static synthetic access$1400()V
    .locals 0

    .line 23
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->tick()V

    return-void
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Ljava/lang/String;

    .line 23
    sput-object p0, Lid/desk/launcher/CacheCleaner;->mode:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(J)J
    .locals 0
    .param p0, "x0"    # J

    .line 23
    sput-wide p0, Lid/desk/launcher/CacheCleaner;->freeBefore:J

    return-wide p0
.end method

.method static synthetic access$400()J
    .locals 2

    .line 23
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->free()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$502(J)J
    .locals 0
    .param p0, "x0"    # J

    .line 23
    sput-wide p0, Lid/desk/launcher/CacheCleaner;->freed:J

    return-wide p0
.end method

.method static synthetic access$602(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 23
    sput-object p0, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    return-object p0
.end method

.method static synthetic access$702(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 23
    sput p0, Lid/desk/launcher/CacheCleaner;->delay:I

    return p0
.end method

.method static synthetic access$802(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 23
    sput p0, Lid/desk/launcher/CacheCleaner;->index:I

    return p0
.end method

.method static synthetic access$902(I)I
    .locals 0
    .param p0, "x0"    # I

    .line 23
    sput p0, Lid/desk/launcher/CacheCleaner;->done:I

    return p0
.end method

.method private static click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z
    .locals 13
    .param p0, "root"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p1, "labels"    # [Ljava/lang/String;

    .line 137
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_7

    aget-object v3, p1, v2

    .line 138
    .local v3, "label":Ljava/lang/String;
    invoke-virtual {p0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 139
    .local v5, "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_1

    .line 140
    :cond_1
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 141
    :cond_2
    move-object v6, v5

    .local v6, "c":Landroid/view/accessibility/AccessibilityNodeInfo;
    :goto_2
    if-eqz v6, :cond_5

    .line 142
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x10

    invoke-virtual {v6, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1

    .line 141
    :cond_4
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    goto :goto_2

    .line 144
    .end local v6    # "c":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_5
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 145
    .local v6, "r":Landroid/graphics/Rect;
    invoke-virtual {v5, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 146
    invoke-virtual {v6}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_0

    .line 147
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 148
    .local v0, "path":Landroid/graphics/Path;
    invoke-virtual {v6}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v6}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 149
    sget-object v1, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    new-instance v2, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v2}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance v4, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x28

    move-object v7, v4

    move-object v8, v0

    invoke-direct/range {v7 .. v12}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 150
    invoke-virtual {v2, v4}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v2

    .line 149
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v4}, Lid/desk/launcher/NotifAccess;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v1

    return v1

    .line 137
    .end local v0    # "path":Landroid/graphics/Path;
    .end local v3    # "label":Ljava/lang/String;
    .end local v5    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    .end local v6    # "r":Landroid/graphics/Rect;
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 153
    :cond_7
    return v1
.end method

.method private static finish()V
    .locals 4

    .line 169
    sget-boolean v0, Lid/desk/launcher/CacheCleaner;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 170
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lid/desk/launcher/CacheCleaner;->running:Z

    const-string v0, ""

    sput-object v0, Lid/desk/launcher/CacheCleaner;->current:Ljava/lang/String;

    invoke-static {}, Lid/desk/launcher/CacheCleaner;->free()J

    move-result-wide v0

    sget-wide v2, Lid/desk/launcher/CacheCleaner;->freeBefore:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sput-wide v0, Lid/desk/launcher/CacheCleaner;->freed:J

    .line 171
    sget-object v0, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 172
    :try_start_0
    sget-object v0, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Lid/desk/launcher/NotifAccess;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    sget-object v1, Lid/desk/launcher/CacheCleaner;->stopBtn:Landroid/widget/Button;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 174
    :goto_0
    :try_start_1
    sget-object v0, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    new-instance v1, Landroid/content/Intent;

    sget-object v2, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    const-class v3, Lid/desk/launcher/MainActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lid/desk/launcher/NotifAccess;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 175
    :catch_1
    move-exception v0

    :goto_1
    nop

    .line 176
    return-void
.end method

.method private static free()J
    .locals 2

    .line 39
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    return-wide v0
.end method

.method private static installed(Ljava/lang/String;)Z
    .locals 2
    .param p0, "p"    # Ljava/lang/String;

    .line 127
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v1}, Lid/desk/launcher/NotifAccess;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method private static label(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "p"    # Ljava/lang/String;

    .line 131
    :try_start_0
    sget-object v0, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget-object v1, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v1}, Lid/desk/launcher/NotifAccess;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 132
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    return-object p0
.end method

.method private static next(Z)V
    .locals 4
    .param p0, "ok"    # Z

    .line 87
    if-eqz p0, :cond_0

    sget v0, Lid/desk/launcher/CacheCleaner;->done:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lid/desk/launcher/CacheCleaner;->done:I

    goto :goto_0

    :cond_0
    sget v0, Lid/desk/launcher/CacheCleaner;->skipped:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lid/desk/launcher/CacheCleaner;->skipped:I

    .line 88
    :goto_0
    sget v0, Lid/desk/launcher/CacheCleaner;->index:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lid/desk/launcher/CacheCleaner;->index:I

    .line 89
    sget-object v0, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    sget-object v1, Lid/desk/launcher/CacheCleaner;->TICK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 90
    sget-object v0, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/CacheCleaner$4;

    invoke-direct {v1}, Lid/desk/launcher/CacheCleaner$4;-><init>()V

    sget v2, Lid/desk/launcher/CacheCleaner;->delay:I

    div-int/lit8 v2, v2, 0x2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 91
    return-void
.end method

.method private static open()V
    .locals 7

    .line 74
    sget-boolean v0, Lid/desk/launcher/CacheCleaner;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 75
    :cond_0
    sget v0, Lid/desk/launcher/CacheCleaner;->index:I

    sget-object v1, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_1

    invoke-static {}, Lid/desk/launcher/CacheCleaner;->finish()V

    return-void

    .line 76
    :cond_1
    sget-object v0, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    sget v1, Lid/desk/launcher/CacheCleaner;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 77
    .local v0, "pkg":Ljava/lang/String;
    sput-object v0, Lid/desk/launcher/CacheCleaner;->current:Ljava/lang/String;

    const/4 v1, 0x0

    sput v1, Lid/desk/launcher/CacheCleaner;->step:I

    sput v1, Lid/desk/launcher/CacheCleaner;->tries:I

    sput-boolean v1, Lid/desk/launcher/CacheCleaner;->asked:Z

    .line 78
    sget-object v2, Lid/desk/launcher/CacheCleaner;->stopBtn:Landroid/widget/Button;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "STOP  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lid/desk/launcher/CacheCleaner;->index:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 80
    :try_start_0
    sget-object v2, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    new-instance v3, Landroid/content/Intent;

    sget-object v4, Lid/desk/launcher/CacheCleaner;->mode:Ljava/lang/String;

    const-string v5, "uninstall"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "android.intent.action.DELETE"

    goto :goto_0

    :cond_2
    const-string v4, "android.settings.APPLICATION_DETAILS_SETTINGS"

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "package:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 81
    const v4, 0x10018000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    .line 80
    invoke-virtual {v2, v3}, Lid/desk/launcher/NotifAccess;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    nop

    .line 83
    sget-object v1, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    sget-object v2, Lid/desk/launcher/CacheCleaner;->TICK:Ljava/lang/Runnable;

    sget v3, Lid/desk/launcher/CacheCleaner;->delay:I

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 84
    return-void

    .line 82
    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    invoke-static {v1}, Lid/desk/launcher/CacheCleaner;->next(Z)V

    return-void
.end method

.method private static showStop()V
    .locals 8

    .line 157
    new-instance v0, Landroid/widget/Button;

    sget-object v1, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sput-object v0, Lid/desk/launcher/CacheCleaner;->stopBtn:Landroid/widget/Button;

    .line 158
    sget-object v0, Lid/desk/launcher/CacheCleaner;->stopBtn:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setKeepScreenOn(Z)V

    .line 159
    sget-object v0, Lid/desk/launcher/CacheCleaner;->stopBtn:Landroid/widget/Button;

    new-instance v1, Lid/desk/launcher/CacheCleaner$5;

    invoke-direct {v1}, Lid/desk/launcher/CacheCleaner$5;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x88

    const/4 v7, -0x3

    const/4 v3, -0x2

    const/4 v4, -0x2

    const/16 v5, 0x7f0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 164
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    const v1, 0x800035

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 165
    sget-object v1, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Lid/desk/launcher/NotifAccess;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    sget-object v2, Lid/desk/launcher/CacheCleaner;->stopBtn:Landroid/widget/Button;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    return-void
.end method

.method static start(Ljava/lang/String;Ljava/util/List;ZI)V
    .locals 9
    .param p0, "m"    # Ljava/lang/String;
    .param p2, "system"    # Z
    .param p3, "delayMs"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZI)V"
        }
    .end annotation

    .line 42
    .local p1, "pkgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v6, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    .line 43
    .local v6, "s":Lid/desk/launcher/NotifAccess;
    if-eqz v6, :cond_0

    .line 44
    sget-object v7, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    new-instance v8, Lid/desk/launcher/CacheCleaner$1;

    move-object v0, v8

    move-object v1, p0

    move-object v2, v6

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lid/desk/launcher/CacheCleaner$1;-><init>(Ljava/lang/String;Lid/desk/launcher/NotifAccess;Ljava/util/List;ZI)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 62
    return-void

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Aktifkan dulu izin Aksesibilitas"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static state()Lorg/json/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "running"

    sget-boolean v2, Lid/desk/launcher/CacheCleaner;->running:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "index"

    sget v2, Lid/desk/launcher/CacheCleaner;->index:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "total"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    sget v1, Lid/desk/launcher/CacheCleaner;->done:I

    .line 68
    const-string v2, "done"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "skipped"

    sget v2, Lid/desk/launcher/CacheCleaner;->skipped:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "mode"

    sget-object v2, Lid/desk/launcher/CacheCleaner;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "freed"

    sget-wide v2, Lid/desk/launcher/CacheCleaner;->freed:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "app"

    sget-object v2, Lid/desk/launcher/CacheCleaner;->current:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 67
    return-object v0
.end method

.method static stop()V
    .locals 2

    .line 64
    sget-object v0, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/CacheCleaner$2;

    invoke-direct {v1}, Lid/desk/launcher/CacheCleaner$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static tick()V
    .locals 10

    .line 94
    sget-boolean v0, Lid/desk/launcher/CacheCleaner;->running:Z

    if-nez v0, :cond_0

    return-void

    .line 95
    :cond_0
    sget-object v0, Lid/desk/launcher/CacheCleaner;->svc:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 96
    .local v0, "root":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    :goto_0
    const-string v1, ""

    .line 97
    .local v1, "p":Ljava/lang/String;
    :goto_1
    const-string v2, "com.miui.securitycenter"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_4

    const-string v2, "com.android.settings"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    goto :goto_3

    :cond_4
    :goto_2
    move v2, v4

    .line 98
    .local v2, "settings":Z
    :goto_3
    sget-object v5, Lid/desk/launcher/CacheCleaner;->mode:Ljava/lang/String;

    const-string v6, "uninstall"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v7, 0x3

    const/4 v8, 0x2

    if-eqz v5, :cond_7

    .line 99
    sget-object v5, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    sget v9, Lid/desk/launcher/CacheCleaner;->index:I

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lid/desk/launcher/CacheCleaner;->installed(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    invoke-static {v4}, Lid/desk/launcher/CacheCleaner;->next(Z)V

    return-void

    .line 101
    :cond_5
    const-string v5, "packageinstaller"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    if-eqz v2, :cond_f

    :cond_6
    sget-object v5, Lid/desk/launcher/CacheCleaner;->queue:Ljava/util/List;

    sget v9, Lid/desk/launcher/CacheCleaner;->index:I

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lid/desk/launcher/CacheCleaner;->label(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_f

    .line 102
    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/String;

    const-string v9, "OK"

    aput-object v9, v5, v3

    const-string v9, "Oke"

    aput-object v9, v5, v4

    const-string v9, "Uninstal"

    aput-object v9, v5, v8

    const-string v8, "Uninstall"

    aput-object v8, v5, v7

    const/4 v7, 0x4

    const-string v8, "Copot pemasangan"

    aput-object v8, v5, v7

    invoke-static {v0, v5}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    goto/16 :goto_4

    .line 103
    :cond_7
    if-eqz v2, :cond_9

    sget-object v5, Lid/desk/launcher/CacheCleaner;->mode:Ljava/lang/String;

    const-string v9, "stop"

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 104
    sget-boolean v5, Lid/desk/launcher/CacheCleaner;->asked:Z

    if-nez v5, :cond_8

    .line 105
    new-array v5, v7, [Ljava/lang/String;

    const-string v7, "Paksa henti"

    aput-object v7, v5, v3

    const-string v7, "Paksa berhenti"

    aput-object v7, v5, v4

    const-string v7, "Force stop"

    aput-object v7, v5, v8

    invoke-static {v0, v5}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    sput-boolean v4, Lid/desk/launcher/CacheCleaner;->asked:Z

    goto :goto_4

    .line 106
    :cond_8
    sget-object v5, Lid/desk/launcher/CacheCleaner;->OK:[Ljava/lang/String;

    invoke-static {v0, v5}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-static {v4}, Lid/desk/launcher/CacheCleaner;->next(Z)V

    return-void

    .line 107
    :cond_9
    if-eqz v2, :cond_f

    .line 108
    sget v5, Lid/desk/launcher/CacheCleaner;->step:I

    if-nez v5, :cond_c

    .line 109
    sget-object v5, Lid/desk/launcher/CacheCleaner;->CACHE:[Ljava/lang/String;

    invoke-static {v0, v5}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    sput v8, Lid/desk/launcher/CacheCleaner;->step:I

    goto :goto_4

    .line 110
    :cond_a
    sget-object v5, Lid/desk/launcher/CacheCleaner;->DATA:[Ljava/lang/String;

    invoke-static {v0, v5}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    sput v4, Lid/desk/launcher/CacheCleaner;->step:I

    goto :goto_4

    .line 111
    :cond_b
    sget-object v5, Lid/desk/launcher/CacheCleaner;->STORAGE:[Ljava/lang/String;

    invoke-static {v0, v5}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    sput v3, Lid/desk/launcher/CacheCleaner;->tries:I

    goto :goto_4

    .line 112
    :cond_c
    sget v5, Lid/desk/launcher/CacheCleaner;->step:I

    if-ne v5, v4, :cond_d

    .line 113
    sget-object v5, Lid/desk/launcher/CacheCleaner;->CACHE:[Ljava/lang/String;

    invoke-static {v0, v5}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_f

    sput v8, Lid/desk/launcher/CacheCleaner;->step:I

    sput v3, Lid/desk/launcher/CacheCleaner;->tries:I

    goto :goto_4

    .line 116
    :cond_d
    const-string v3, "cache"

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e

    .line 117
    const-string v3, "semua data"

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    sget-object v3, Lid/desk/launcher/CacheCleaner;->OK:[Ljava/lang/String;

    invoke-static {v0, v3}, Lid/desk/launcher/CacheCleaner;->click(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Z

    .line 118
    :cond_e
    invoke-static {v4}, Lid/desk/launcher/CacheCleaner;->next(Z)V

    .line 119
    return-void

    .line 122
    :cond_f
    :goto_4
    sget v5, Lid/desk/launcher/CacheCleaner;->tries:I

    add-int/2addr v5, v4

    sput v5, Lid/desk/launcher/CacheCleaner;->tries:I

    sget v4, Lid/desk/launcher/CacheCleaner;->delay:I

    mul-int/2addr v5, v4

    sget-object v4, Lid/desk/launcher/CacheCleaner;->mode:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    const/16 v4, 0x3a98

    goto :goto_5

    :cond_10
    const/16 v4, 0xfa0

    :goto_5
    if-le v5, v4, :cond_11

    invoke-static {v3}, Lid/desk/launcher/CacheCleaner;->next(Z)V

    return-void

    .line 123
    :cond_11
    sget-object v3, Lid/desk/launcher/CacheCleaner;->H:Landroid/os/Handler;

    sget-object v4, Lid/desk/launcher/CacheCleaner;->TICK:Ljava/lang/Runnable;

    sget v5, Lid/desk/launcher/CacheCleaner;->delay:I

    int-to-long v5, v5

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 124
    return-void
.end method
