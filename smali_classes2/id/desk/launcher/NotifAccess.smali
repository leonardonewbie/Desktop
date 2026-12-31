.class public Lid/desk/launcher/NotifAccess;
.super Landroid/accessibilityservice/AccessibilityService;
.source "NotifAccess.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lid/desk/launcher/NotifAccess$CursorView;,
        Lid/desk/launcher/NotifAccess$Sink;,
        Lid/desk/launcher/NotifAccess$MediaSnap;
    }
.end annotation


# static fields
.field private static final FORCE:[Ljava/lang/String;

.field private static final IDS:[Ljava/lang/String;

.field private static final INTENTS:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Landroid/app/PendingIntent;",
            ">;"
        }
    .end annotation
.end field

.field private static final LABELS:[Ljava/lang/String;

.field private static final LOG:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field static final MEDIA:Lid/desk/launcher/NotifAccess$MediaSnap;

.field private static final MEDIA_PKGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final OK:[Ljava/lang/String;

.field private static final RECENTS_PKGS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SKIP:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile cursorOn:Z

.field static volatile inst:Lid/desk/launcher/NotifAccess;

.field static volatile lastFg:Ljava/lang/String;

.field private static logSeq:J

.field static volatile mediaToken:Landroid/media/session/MediaSession$Token;

.field private static final pending:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile sink:Lid/desk/launcher/NotifAccess$Sink;

.field static volatile trackState:I


# instance fields
.field private closeDone:Ljava/lang/Runnable;

.field private curAnim:Landroid/animation/ValueAnimator;

.field private curScale:F

.field private curView:Lid/desk/launcher/NotifAccess$CursorView;

.field private final h:Landroid/os/Handler;

.field private final hideCur:Ljava/lang/Runnable;

.field private panelMaxX:I

.field private panelMaxY:I

.field private volatile rawDown:Z

.field private volatile rawPend:Z

.field private volatile rawX:F

.field private volatile rawY:F

.field private volatile trackProc:Ljava/lang/Process;

.field private volatile trackRun:Z

.field private volatile trackServer:Ljava/net/ServerSocket;

.field private wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 53
    const-string v0, ""

    sput-object v0, Lid/desk/launcher/NotifAccess;->lastFg:Ljava/lang/String;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lid/desk/launcher/NotifAccess;->pending:Ljava/util/List;

    .line 58
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "com.android.systemui"

    aput-object v4, v2, v3

    const/4 v5, 0x1

    const-string v6, "com.miui.home"

    aput-object v6, v2, v5

    const-string v7, "android"

    const/4 v8, 0x2

    aput-object v7, v2, v8

    const-string v7, "com.miui.securitycenter"

    const/4 v9, 0x3

    aput-object v7, v2, v9

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lid/desk/launcher/NotifAccess;->SKIP:Ljava/util/Set;

    .line 61
    new-instance v0, Ljava/util/HashSet;

    const/16 v2, 0xa

    new-array v2, v2, [Ljava/lang/String;

    const-string v7, "com.google.android.youtube"

    aput-object v7, v2, v3

    const-string v7, "com.google.android.apps.youtube.music"

    aput-object v7, v2, v5

    const-string v7, "com.google.android.apps.youtube.kids"

    aput-object v7, v2, v8

    const-string v7, "com.spotify.music"

    aput-object v7, v2, v9

    const-string v7, "com.soundcloud.android"

    aput-object v7, v2, v1

    const-string v7, "com.apple.android.music"

    const/4 v10, 0x5

    aput-object v7, v2, v10

    const-string v7, "com.amazon.mp3"

    const/4 v11, 0x6

    aput-object v7, v2, v11

    const-string v7, "com.pandora.android"

    const/4 v12, 0x7

    aput-object v7, v2, v12

    const/16 v7, 0x8

    const-string v13, "id.co.dif.playstore"

    aput-object v13, v2, v7

    const/16 v7, 0x9

    const-string v13, "com.deezer.android.app"

    aput-object v13, v2, v7

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lid/desk/launcher/NotifAccess;->MEDIA_PKGS:Ljava/util/Set;

    .line 96
    sput-boolean v3, Lid/desk/launcher/NotifAccess;->cursorOn:Z

    .line 139
    sput v3, Lid/desk/launcher/NotifAccess;->trackState:I

    .line 336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lid/desk/launcher/NotifAccess;->LOG:Ljava/util/List;

    .line 337
    const-wide/16 v13, 0x0

    sput-wide v13, Lid/desk/launcher/NotifAccess;->logSeq:J

    .line 350
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lid/desk/launcher/NotifAccess;->INTENTS:Ljava/util/LinkedHashMap;

    .line 368
    new-instance v0, Lid/desk/launcher/NotifAccess$MediaSnap;

    invoke-direct {v0}, Lid/desk/launcher/NotifAccess$MediaSnap;-><init>()V

    sput-object v0, Lid/desk/launcher/NotifAccess;->MEDIA:Lid/desk/launcher/NotifAccess$MediaSnap;

    .line 559
    new-array v0, v10, [Ljava/lang/String;

    const-string v2, "com.miui.home:id/clearAnimView"

    aput-object v2, v0, v3

    const-string v2, "com.miui.home:id/clear_all_button"

    aput-object v2, v0, v5

    const-string v2, "com.miui.home:id/clearAnimView_container"

    aput-object v2, v0, v8

    const-string v2, "com.android.systemui:id/dismiss_task"

    aput-object v2, v0, v9

    const-string v2, "com.android.systemui:id/clear_all"

    aput-object v2, v0, v1

    sput-object v0, Lid/desk/launcher/NotifAccess;->IDS:[Ljava/lang/String;

    .line 561
    new-array v0, v12, [Ljava/lang/String;

    const-string v2, "Hapus semua"

    aput-object v2, v0, v3

    const-string v2, "Tutup semua"

    aput-object v2, v0, v5

    const-string v2, "Bersihkan semua"

    aput-object v2, v0, v8

    const-string v2, "Bersihkan"

    aput-object v2, v0, v9

    const-string v2, "Clear all"

    aput-object v2, v0, v1

    const-string v2, "Close all"

    aput-object v2, v0, v10

    const-string v2, "Clear"

    aput-object v2, v0, v11

    sput-object v0, Lid/desk/launcher/NotifAccess;->LABELS:[Ljava/lang/String;

    .line 562
    new-instance v0, Ljava/util/HashSet;

    new-array v2, v1, [Ljava/lang/String;

    aput-object v6, v2, v3

    aput-object v4, v2, v5

    const-string v4, "com.mi.android.globallauncher"

    aput-object v4, v2, v8

    const-string v4, "com.android.launcher3"

    aput-object v4, v2, v9

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lid/desk/launcher/NotifAccess;->RECENTS_PKGS:Ljava/util/Set;

    .line 691
    new-array v0, v1, [Ljava/lang/String;

    const-string v2, "Paksa berhenti"

    aput-object v2, v0, v3

    const-string v4, "Paksa Berhenti"

    aput-object v4, v0, v5

    const-string v4, "Force stop"

    aput-object v4, v0, v8

    const-string v6, "Force Stop"

    aput-object v6, v0, v9

    sput-object v0, Lid/desk/launcher/NotifAccess;->FORCE:[Ljava/lang/String;

    .line 692
    new-array v0, v11, [Ljava/lang/String;

    const-string v6, "OK"

    aput-object v6, v0, v3

    const-string v3, "Ok"

    aput-object v3, v0, v5

    const-string v3, "Oke"

    aput-object v3, v0, v8

    const-string v3, "Ya"

    aput-object v3, v0, v9

    aput-object v2, v0, v1

    aput-object v4, v0, v10

    sput-object v0, Lid/desk/launcher/NotifAccess;->OK:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 49
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    .line 100
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lid/desk/launcher/NotifAccess;->curScale:F

    .line 101
    new-instance v0, Lid/desk/launcher/NotifAccess$1;

    invoke-direct {v0, p0}, Lid/desk/launcher/NotifAccess$1;-><init>(Lid/desk/launcher/NotifAccess;)V

    iput-object v0, p0, Lid/desk/launcher/NotifAccess;->hideCur:Ljava/lang/Runnable;

    .line 140
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/NotifAccess;->trackRun:Z

    .line 142
    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lid/desk/launcher/NotifAccess;->rawX:F

    iput v1, p0, Lid/desk/launcher/NotifAccess;->rawY:F

    .line 143
    iput-boolean v0, p0, Lid/desk/launcher/NotifAccess;->rawPend:Z

    iput-boolean v0, p0, Lid/desk/launcher/NotifAccess;->rawDown:Z

    .line 144
    const/4 v0, 0x1

    iput v0, p0, Lid/desk/launcher/NotifAccess;->panelMaxX:I

    iput v0, p0, Lid/desk/launcher/NotifAccess;->panelMaxY:I

    return-void
.end method

.method static synthetic access$000(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess$CursorView;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    return-object v0
.end method

.method static synthetic access$100(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->removeCursor()V

    return-void
.end method

.method static synthetic access$1000(Lid/desk/launcher/NotifAccess;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->hideCur:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1100(Lid/desk/launcher/NotifAccess;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1200(Lid/desk/launcher/NotifAccess;)F
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget v0, p0, Lid/desk/launcher/NotifAccess;->rawX:F

    return v0
.end method

.method static synthetic access$1300(Lid/desk/launcher/NotifAccess;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget v0, p0, Lid/desk/launcher/NotifAccess;->panelMaxX:I

    return v0
.end method

.method static synthetic access$1400(Lid/desk/launcher/NotifAccess;)F
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget v0, p0, Lid/desk/launcher/NotifAccess;->rawY:F

    return v0
.end method

.method static synthetic access$1500(Lid/desk/launcher/NotifAccess;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget v0, p0, Lid/desk/launcher/NotifAccess;->panelMaxY:I

    return v0
.end method

.method static synthetic access$1600(Lid/desk/launcher/NotifAccess;Z)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # Z

    .line 49
    invoke-direct {p0, p1}, Lid/desk/launcher/NotifAccess;->clearButton(Z)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1700(Lid/desk/launcher/NotifAccess;II)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 49
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/NotifAccess;->retry(II)V

    return-void
.end method

.method static synthetic access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # Ljava/lang/String;

    .line 49
    invoke-direct {p0, p1}, Lid/desk/launcher/NotifAccess;->msg(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1900(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->fin()V

    return-void
.end method

.method static synthetic access$200(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->stopTrack()V

    return-void
.end method

.method static synthetic access$2000(Lid/desk/launcher/NotifAccess;Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p2, "x2"    # [Ljava/lang/String;

    .line 49
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/NotifAccess;->findByText(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2100(Lid/desk/launcher/NotifAccess;Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p2, "x2"    # Landroid/graphics/Rect;
    .param p3, "x3"    # I

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lid/desk/launcher/NotifAccess;->nearToggle(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2200(Lid/desk/launcher/NotifAccess;IZ)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # I
    .param p2, "x2"    # Z

    .line 49
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/NotifAccess;->dataStep(IZ)V

    return-void
.end method

.method static synthetic access$2300()[Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lid/desk/launcher/NotifAccess;->FORCE:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2400(Lid/desk/launcher/NotifAccess;Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p2, "x2"    # [Ljava/lang/String;

    .line 49
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/NotifAccess;->findText(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2500(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->home()V

    return-void
.end method

.method static synthetic access$2600(Lid/desk/launcher/NotifAccess;IILjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # Ljava/lang/String;

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lid/desk/launcher/NotifAccess;->forceStep(IILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700()[Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lid/desk/launcher/NotifAccess;->OK:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->ensureCursor()V

    return-void
.end method

.method static synthetic access$400(Lid/desk/launcher/NotifAccess;)F
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget v0, p0, Lid/desk/launcher/NotifAccess;->curScale:F

    return v0
.end method

.method static synthetic access$500(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->startTrack()V

    return-void
.end method

.method static synthetic access$600(Lid/desk/launcher/NotifAccess;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->track()V

    return-void
.end method

.method static synthetic access$702(Lid/desk/launcher/NotifAccess;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # Z

    .line 49
    iput-boolean p1, p0, Lid/desk/launcher/NotifAccess;->trackRun:Z

    return p1
.end method

.method static synthetic access$802(Lid/desk/launcher/NotifAccess;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;
    .param p1, "x1"    # Z

    .line 49
    iput-boolean p1, p0, Lid/desk/launcher/NotifAccess;->rawPend:Z

    return p1
.end method

.method static synthetic access$900(Lid/desk/launcher/NotifAccess;)Landroid/view/WindowManager;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/NotifAccess;

    .line 49
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method private static bitmapUri(Landroid/graphics/Bitmap;I)Ljava/lang/String;
    .locals 9
    .param p0, "src"    # Landroid/graphics/Bitmap;
    .param p1, "max"    # I

    .line 371
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 373
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .local v1, "w":I
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 374
    .local v2, "h":I
    if-lez v1, :cond_4

    if-gtz v2, :cond_1

    goto :goto_1

    .line 375
    :cond_1
    int-to-float v3, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 376
    .local v3, "k":F
    cmpg-float v4, v3, v4

    if-gez v4, :cond_2

    int-to-float v4, v1

    mul-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v6, v2

    mul-float/2addr v6, v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {p0, v4, v6, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_0

    :cond_2
    move-object v4, p0

    .line 377
    .local v4, "b":Landroid/graphics/Bitmap;
    :goto_0
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 378
    .local v5, "out":Ljava/io/ByteArrayOutputStream;
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x52

    invoke-virtual {v4, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 379
    if-eq v4, p0, :cond_3

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 380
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

    .line 374
    .end local v3    # "k":F
    .end local v4    # "b":Landroid/graphics/Bitmap;
    .end local v5    # "out":Ljava/io/ByteArrayOutputStream;
    :cond_4
    :goto_1
    return-object v0

    .line 381
    .end local v1    # "w":I
    .end local v2    # "h":I
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method private clearButton(Z)Z
    .locals 11
    .param p1, "lastResort"    # Z

    .line 613
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->recentsRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 614
    .local v0, "root":Landroid/view/accessibility/AccessibilityNodeInfo;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 616
    :cond_0
    :try_start_0
    sget-object v2, Lid/desk/launcher/NotifAccess;->IDS:[Ljava/lang/String;

    array-length v3, v2

    move v4, v1

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v3, :cond_4

    aget-object v6, v2, v4

    .line 617
    .local v6, "id":Ljava/lang/String;
    invoke-virtual {v0, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 618
    .local v7, "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    if-eqz v7, :cond_3

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/accessibility/AccessibilityNodeInfo;

    .local v9, "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    invoke-virtual {p0, v9}, Lid/desk/launcher/NotifAccess;->click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v10

    if-nez v10, :cond_2

    invoke-virtual {p0, v9}, Lid/desk/launcher/NotifAccess;->tapNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_2

    .end local v9    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_1
    goto :goto_1

    .restart local v9    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_2
    :goto_2
    return v5

    .line 616
    .end local v6    # "id":Ljava/lang/String;
    .end local v7    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    .end local v9    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 620
    :cond_4
    sget-object v2, Lid/desk/launcher/NotifAccess;->LABELS:[Ljava/lang/String;

    array-length v3, v2

    move v4, v1

    :goto_3
    if-ge v4, v3, :cond_8

    aget-object v6, v2, v4

    .line 621
    .local v6, "t":Ljava/lang/String;
    invoke-virtual {v0, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 622
    .restart local v7    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    if-eqz v7, :cond_7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/accessibility/AccessibilityNodeInfo;

    .restart local v9    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    invoke-virtual {p0, v9}, Lid/desk/launcher/NotifAccess;->click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v10

    if-nez v10, :cond_6

    invoke-virtual {p0, v9}, Lid/desk/launcher/NotifAccess;->tapNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_5

    .end local v9    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_5
    goto :goto_4

    .restart local v9    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_6
    :goto_5
    return v5

    .line 620
    .end local v6    # "t":Ljava/lang/String;
    .end local v7    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    .end local v9    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 624
    :cond_8
    invoke-direct {p0, v0, v1}, Lid/desk/launcher/NotifAccess;->scanClear(Landroid/view/accessibility/AccessibilityNodeInfo;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v2

    .line 625
    .local v2, "s":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-eqz v2, :cond_a

    invoke-virtual {p0, v2}, Lid/desk/launcher/NotifAccess;->click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {p0, v2}, Lid/desk/launcher/NotifAccess;->tapNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v3

    if-eqz v3, :cond_a

    :cond_9
    return v5

    .line 626
    :cond_a
    if-eqz p1, :cond_b

    .line 628
    invoke-virtual {p0}, Lid/desk/launcher/NotifAccess;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    .line 629
    .local v3, "dm":Landroid/util/DisplayMetrics;
    iget v4, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    iget v5, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v5, v5

    const v6, 0x3f62d0e5    # 0.886f

    mul-float/2addr v5, v6

    invoke-direct {p0, v4, v5}, Lid/desk/launcher/NotifAccess;->tap(FF)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 626
    .end local v2    # "s":Landroid/view/accessibility/AccessibilityNodeInfo;
    .end local v3    # "dm":Landroid/util/DisplayMetrics;
    :cond_b
    goto :goto_6

    .line 631
    :catch_0
    move-exception v2

    :goto_6
    nop

    .line 632
    return v1
.end method

.method private cursorEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 18
    .param p1, "e"    # Landroid/view/accessibility/AccessibilityEvent;

    .line 306
    move-object/from16 v7, p0

    sget-boolean v0, Lid/desk/launcher/NotifAccess;->cursorOn:Z

    if-eqz v0, :cond_7

    sget v0, Lid/desk/launcher/NotifAccess;->trackState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_7

    sget-object v0, Lid/desk/launcher/NotifAccess;->lastFg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, v7, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 307
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lid/desk/launcher/NotifAccess;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 308
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getSource()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v8

    .line 309
    .local v8, "src":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-nez v8, :cond_2

    return-void

    .line 310
    :cond_2
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    move-object v9, v0

    .line 311
    .local v9, "r":Landroid/graphics/Rect;
    invoke-virtual {v8, v9}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 312
    invoke-virtual {v9}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 313
    :cond_3
    iget-object v10, v7, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    .line 314
    .local v10, "v":Lid/desk/launcher/NotifAccess$CursorView;
    iget v11, v10, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    .local v11, "fx":F
    iget v12, v10, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    .local v12, "fy":F
    invoke-virtual {v9}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v13

    .local v13, "tx":F
    invoke-virtual {v9}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v14

    .line 315
    .local v14, "ty":F
    invoke-virtual {v10}, Lid/desk/launcher/NotifAccess$CursorView;->getAlpha()F

    move-result v0

    const v2, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    move v15, v1

    .line 316
    .local v15, "hidden":Z
    iget-object v0, v7, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_5

    iget-object v0, v7, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 317
    :cond_5
    invoke-virtual {v10}, Lid/desk/launcher/NotifAccess$CursorView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 318
    invoke-virtual {v10}, Lid/desk/launcher/NotifAccess$CursorView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x78

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 319
    if-eqz v15, :cond_6

    iput v13, v10, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iput v14, v10, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    invoke-virtual {v10}, Lid/desk/launcher/NotifAccess$CursorView;->invalidate()V

    move-object/from16 v16, v8

    move-object/from16 v17, v9

    goto :goto_1

    .line 321
    :cond_6
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, v7, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    .line 322
    iget-object v0, v7, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x6e

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 323
    iget-object v6, v7, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    new-instance v5, Lid/desk/launcher/NotifAccess$5;

    move-object v0, v5

    move-object/from16 v1, p0

    move-object v2, v10

    move v3, v11

    move v4, v13

    move-object/from16 v16, v8

    move-object v8, v5

    .end local v8    # "src":Landroid/view/accessibility/AccessibilityNodeInfo;
    .local v16, "src":Landroid/view/accessibility/AccessibilityNodeInfo;
    move v5, v12

    move-object/from16 v17, v9

    move-object v9, v6

    .end local v9    # "r":Landroid/graphics/Rect;
    .local v17, "r":Landroid/graphics/Rect;
    move v6, v14

    invoke-direct/range {v0 .. v6}, Lid/desk/launcher/NotifAccess$5;-><init>(Lid/desk/launcher/NotifAccess;Lid/desk/launcher/NotifAccess$CursorView;FFFF)V

    invoke-virtual {v9, v8}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 329
    iget-object v0, v7, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 331
    :goto_1
    iget-object v0, v7, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    iget-object v1, v7, Lid/desk/launcher/NotifAccess;->hideCur:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 332
    iget-object v0, v7, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    iget-object v1, v7, Lid/desk/launcher/NotifAccess;->hideCur:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 333
    return-void

    .line 306
    .end local v10    # "v":Lid/desk/launcher/NotifAccess$CursorView;
    .end local v11    # "fx":F
    .end local v12    # "fy":F
    .end local v13    # "tx":F
    .end local v14    # "ty":F
    .end local v15    # "hidden":Z
    .end local v16    # "src":Landroid/view/accessibility/AccessibilityNodeInfo;
    .end local v17    # "r":Landroid/graphics/Rect;
    :cond_7
    :goto_2
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private dataStep(IZ)V
    .locals 4
    .param p1, "n"    # I
    .param p2, "on"    # Z

    .line 647
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/NotifAccess$7;

    invoke-direct {v1, p0, p2, p1}, Lid/desk/launcher/NotifAccess$7;-><init>(Lid/desk/launcher/NotifAccess;ZI)V

    .line 663
    if-nez p1, :cond_0

    const-wide/16 v2, 0x44c

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x2bc

    .line 647
    :goto_0
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 664
    return-void
.end method

.method static deliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1
    .param p0, "pkg"    # Ljava/lang/String;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "skipIfFg"    # Z

    .line 411
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lid/desk/launcher/NotifAccess;->deliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/app/PendingIntent;)V

    return-void
.end method

.method static deliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/app/PendingIntent;)V
    .locals 7
    .param p0, "pkg"    # Ljava/lang/String;
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "skipIfFg"    # Z
    .param p4, "intent"    # Landroid/app/PendingIntent;

    .line 415
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 416
    .local v0, "o":Lorg/json/JSONObject;
    const-string v1, "pkg"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 417
    const-string v1, "title"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 418
    const-string v1, "text"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 419
    const-string v1, "t"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 420
    const-class v1, Lid/desk/launcher/NotifAccess;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 421
    :try_start_1
    sget-wide v2, Lid/desk/launcher/NotifAccess;->logSeq:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lid/desk/launcher/NotifAccess;->logSeq:J

    .line 422
    .local v2, "id":J
    const-string v4, "id"

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 423
    if-eqz p4, :cond_1

    .line 424
    sget-object v4, Lid/desk/launcher/NotifAccess;->INTENTS:Ljava/util/LinkedHashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5, p4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    :goto_0
    sget-object v4, Lid/desk/launcher/NotifAccess;->INTENTS:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    const/16 v5, 0x64

    if-le v4, v5, :cond_1

    .line 426
    sget-object v4, Lid/desk/launcher/NotifAccess;->INTENTS:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 427
    .local v4, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Long;>;"
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 428
    :cond_0
    sget-object v5, Lid/desk/launcher/NotifAccess;->INTENTS:Ljava/util/LinkedHashMap;

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    nop

    .end local v4    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/Long;>;"
    goto :goto_0

    .line 431
    :cond_1
    :goto_1
    sget-object v4, Lid/desk/launcher/NotifAccess;->LOG:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 432
    :goto_2
    sget-object v4, Lid/desk/launcher/NotifAccess;->LOG:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0xc8

    const/4 v6, 0x0

    if-le v4, v5, :cond_2

    sget-object v4, Lid/desk/launcher/NotifAccess;->LOG:Ljava/util/List;

    invoke-interface {v4, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_2

    .line 433
    .end local v2    # "id":J
    :cond_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 434
    :try_start_2
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 435
    .local v1, "j":Ljava/lang/String;
    sget-object v2, Lid/desk/launcher/NotifAccess;->sink:Lid/desk/launcher/NotifAccess$Sink;

    .line 436
    .local v2, "s":Lid/desk/launcher/NotifAccess$Sink;
    if-eqz v2, :cond_3

    invoke-interface {v2, v1}, Lid/desk/launcher/NotifAccess$Sink;->onNotif(Ljava/lang/String;)V

    goto :goto_4

    .line 437
    :cond_3
    if-eqz p3, :cond_4

    sget-object v3, Lid/desk/launcher/NotifAccess;->lastFg:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    :cond_4
    const-class v3, Lid/desk/launcher/NotifAccess;

    monitor-enter v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 438
    :try_start_3
    sget-object v4, Lid/desk/launcher/NotifAccess;->pending:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 439
    :goto_3
    sget-object v4, Lid/desk/launcher/NotifAccess;->pending:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x3c

    if-le v4, v5, :cond_5

    sget-object v4, Lid/desk/launcher/NotifAccess;->pending:Ljava/util/List;

    invoke-interface {v4, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_3

    .line 440
    :cond_5
    monitor-exit v3

    goto :goto_4

    :catchall_0
    move-exception v4

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .end local p0    # "pkg":Ljava/lang/String;
    .end local p1    # "title":Ljava/lang/String;
    .end local p2    # "text":Ljava/lang/String;
    .end local p3    # "skipIfFg":Z
    .end local p4    # "intent":Landroid/app/PendingIntent;
    :try_start_4
    throw v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 433
    .end local v1    # "j":Ljava/lang/String;
    .end local v2    # "s":Lid/desk/launcher/NotifAccess$Sink;
    .restart local p0    # "pkg":Ljava/lang/String;
    .restart local p1    # "title":Ljava/lang/String;
    .restart local p2    # "text":Ljava/lang/String;
    .restart local p3    # "skipIfFg":Z
    .restart local p4    # "intent":Landroid/app/PendingIntent;
    :catchall_1
    move-exception v2

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .end local p0    # "pkg":Ljava/lang/String;
    .end local p1    # "title":Ljava/lang/String;
    .end local p2    # "text":Ljava/lang/String;
    .end local p3    # "skipIfFg":Z
    .end local p4    # "intent":Landroid/app/PendingIntent;
    :try_start_6
    throw v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 441
    .end local v0    # "o":Lorg/json/JSONObject;
    .restart local p0    # "pkg":Ljava/lang/String;
    .restart local p1    # "title":Ljava/lang/String;
    .restart local p2    # "text":Ljava/lang/String;
    .restart local p3    # "skipIfFg":Z
    .restart local p4    # "intent":Landroid/app/PendingIntent;
    :catch_0
    move-exception v0

    :cond_6
    :goto_4
    nop

    .line 442
    return-void
.end method

.method static declared-synchronized drain()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lid/desk/launcher/NotifAccess;

    monitor-enter v0

    .line 74
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lid/desk/launcher/NotifAccess;->pending:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 75
    .local v1, "out":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v2, Lid/desk/launcher/NotifAccess;->pending:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    monitor-exit v0

    return-object v1

    .line 73
    .end local v1    # "out":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private ensureCursor()V
    .locals 8

    .line 281
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    if-eqz v0, :cond_0

    return-void

    .line 283
    :cond_0
    :try_start_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lid/desk/launcher/NotifAccess;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lid/desk/launcher/NotifAccess;->wm:Landroid/view/WindowManager;

    .line 284
    new-instance v0, Lid/desk/launcher/NotifAccess$CursorView;

    invoke-direct {v0, p0}, Lid/desk/launcher/NotifAccess$CursorView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    .line 285
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    iget v1, p0, Lid/desk/launcher/NotifAccess;->curScale:F

    iput v1, v0, Lid/desk/launcher/NotifAccess$CursorView;->k:F

    .line 286
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x318

    const/4 v7, -0x3

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/16 v5, 0x7f0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 292
    .local v0, "lp":Landroid/view/WindowManager$LayoutParams;
    iget-object v1, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lid/desk/launcher/NotifAccess$CursorView;->setAlpha(F)V

    .line 293
    iget-object v1, p0, Lid/desk/launcher/NotifAccess;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 294
    .end local v0    # "lp":Landroid/view/WindowManager$LayoutParams;
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "ex":Ljava/lang/Exception;
    const/4 v1, 0x0

    iput-object v1, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    .line 295
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private feed(Ljava/io/BufferedReader;)V
    .locals 11
    .param p1, "in"    # Ljava/io/BufferedReader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 221
    const/high16 v0, -0x40800000    # -1.0f

    .local v0, "x":F
    const/high16 v1, -0x40800000    # -1.0f

    .line 222
    .local v1, "y":F
    const/4 v2, 0x0

    .line 223
    .local v2, "dirty":Z
    :cond_0
    :goto_0
    sget-boolean v3, Lid/desk/launcher/NotifAccess;->cursorOn:Z

    if-eqz v3, :cond_c

    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "line":Ljava/lang/String;
    if-eqz v3, :cond_c

    .line 224
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 225
    .end local v4    # "line":Ljava/lang/String;
    .local v3, "line":Ljava/lang/String;
    const-string v4, "MAX "

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "\\s+"

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_1

    .line 226
    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 227
    .local v4, "m":[Ljava/lang/String;
    array-length v5, v4

    const/4 v8, 0x3

    if-lt v5, v8, :cond_0

    aget-object v5, v4, v7

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lid/desk/launcher/NotifAccess;->panelMaxX:I

    aget-object v5, v4, v6

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lid/desk/launcher/NotifAccess;->panelMaxY:I

    goto :goto_0

    .line 230
    .end local v4    # "m":[Ljava/lang/String;
    :cond_1
    iget v4, p0, Lid/desk/launcher/NotifAccess;->panelMaxX:I

    if-le v4, v7, :cond_0

    iget v4, p0, Lid/desk/launcher/NotifAccess;->panelMaxY:I

    if-gt v4, v7, :cond_2

    goto :goto_0

    .line 231
    :cond_2
    sput v7, Lid/desk/launcher/NotifAccess;->trackState:I

    .line 232
    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 233
    .local v4, "t":[Ljava/lang/String;
    array-length v5, v4

    if-ge v5, v6, :cond_3

    goto :goto_0

    .line 234
    :cond_3
    array-length v5, v4

    sub-int/2addr v5, v6

    aget-object v5, v4, v5

    .local v5, "name":Ljava/lang/String;
    array-length v6, v4

    sub-int/2addr v6, v7

    aget-object v6, v4, v6

    .line 236
    .local v6, "val":Ljava/lang/String;
    :try_start_0
    const-string v8, "ABS_MT_POSITION_X"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/16 v9, 0x10

    if-eqz v8, :cond_4

    invoke-static {v6, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    long-to-float v0, v7

    const/4 v2, 0x1

    goto/16 :goto_1

    .line 237
    :cond_4
    const-string v8, "ABS_MT_POSITION_Y"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-static {v6, v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v7

    long-to-float v1, v7

    const/4 v2, 0x1

    goto :goto_1

    .line 238
    :cond_5
    const-string v8, "ABS_MT_TRACKING_ID"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/high16 v9, -0x40800000    # -1.0f

    const/4 v10, 0x0

    if-eqz v8, :cond_7

    .line 239
    const-string v8, "ffffffff"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    iput-boolean v10, p0, Lid/desk/launcher/NotifAccess;->rawDown:Z

    invoke-direct {p0, v9, v9, v10}, Lid/desk/launcher/NotifAccess;->postRaw(FFZ)V

    goto :goto_1

    .line 240
    :cond_6
    iput-boolean v7, p0, Lid/desk/launcher/NotifAccess;->rawDown:Z

    goto :goto_1

    .line 241
    :cond_7
    const-string v8, "BTN_TOUCH"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 242
    const-string v8, "UP"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    iput-boolean v10, p0, Lid/desk/launcher/NotifAccess;->rawDown:Z

    invoke-direct {p0, v9, v9, v10}, Lid/desk/launcher/NotifAccess;->postRaw(FFZ)V

    goto :goto_1

    .line 243
    :cond_8
    const-string v8, "DOWN"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    iput-boolean v7, p0, Lid/desk/launcher/NotifAccess;->rawDown:Z

    goto :goto_1

    .line 244
    :cond_9
    const-string v8, "SYN_REPORT"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 245
    iget-boolean v8, p0, Lid/desk/launcher/NotifAccess;->rawDown:Z

    if-eqz v8, :cond_a

    if-eqz v2, :cond_a

    const/4 v8, 0x0

    cmpl-float v9, v0, v8

    if-ltz v9, :cond_a

    cmpl-float v8, v1, v8

    if-ltz v8, :cond_a

    invoke-direct {p0, v0, v1, v7}, Lid/desk/launcher/NotifAccess;->postRaw(FFZ)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 246
    :cond_a
    const/4 v2, 0x0

    goto :goto_1

    .line 248
    :catch_0
    move-exception v7

    :cond_b
    :goto_1
    nop

    .line 249
    .end local v4    # "t":[Ljava/lang/String;
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "val":Ljava/lang/String;
    goto/16 :goto_0

    .line 250
    .end local v3    # "line":Ljava/lang/String;
    :cond_c
    return-void
.end method

.method private fin()V
    .locals 2

    .line 519
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->closeDone:Ljava/lang/Runnable;

    .local v0, "d":Ljava/lang/Runnable;
    const/4 v1, 0x0

    iput-object v1, p0, Lid/desk/launcher/NotifAccess;->closeDone:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private findByText(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 7
    .param p1, "root"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p2, "labels"    # [Ljava/lang/String;

    .line 667
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p2, v1

    .line 668
    .local v2, "t":Ljava/lang/String;
    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 669
    .local v3, "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    if-eqz v3, :cond_1

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .local v5, "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v6

    if-eqz v6, :cond_0

    return-object v5

    .end local v5    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_0
    goto :goto_1

    .line 667
    .end local v2    # "t":Ljava/lang/String;
    .end local v3    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 671
    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private findText(Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 7
    .param p1, "root"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p2, "labels"    # [Ljava/lang/String;

    .line 726
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p2, v1

    .line 727
    .local v2, "t":Ljava/lang/String;
    invoke-virtual {p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 728
    .local v3, "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .local v5, "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v6

    if-eqz v6, :cond_0

    :cond_1
    return-object v5

    .line 726
    .end local v2    # "t":Ljava/lang/String;
    .end local v3    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    .end local v5    # "n":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 730
    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method private forceStep(IILjava/lang/String;)V
    .locals 4
    .param p1, "phase"    # I
    .param p2, "n"    # I
    .param p3, "label"    # Ljava/lang/String;

    .line 698
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/NotifAccess$8;

    invoke-direct {v1, p0, p1, p3, p2}, Lid/desk/launcher/NotifAccess$8;-><init>(Lid/desk/launcher/NotifAccess;ILjava/lang/String;I)V

    .line 716
    if-nez p2, :cond_0

    if-nez p1, :cond_0

    const-wide/16 v2, 0x3e8

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x258

    .line 698
    :goto_0
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 717
    return-void
.end method

.method private foreground(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 5
    .param p1, "e"    # Landroid/view/accessibility/AccessibilityEvent;

    .line 498
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 499
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 500
    .local v0, "pkg":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 502
    .local v1, "cls":Ljava/lang/String;
    :goto_0
    const-string v2, "android.widget."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "android.view."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    .line 503
    :cond_2
    sget-object v2, Lid/desk/launcher/NotifAccess;->SKIP:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->imePkg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 504
    :cond_3
    invoke-virtual {p0}, Lid/desk/launcher/NotifAccess;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v0, ""

    .line 505
    :cond_4
    sget-object v2, Lid/desk/launcher/NotifAccess;->lastFg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    return-void

    .line 506
    :cond_5
    sput-object v0, Lid/desk/launcher/NotifAccess;->lastFg:Ljava/lang/String;

    .line 507
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    if-eqz v2, :cond_6

    sget v2, Lid/desk/launcher/NotifAccess;->trackState:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_6

    iget-object v2, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-virtual {v2}, Lid/desk/launcher/NotifAccess$CursorView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x96

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 508
    :cond_6
    sget-object v2, Lid/desk/launcher/NotifAccess;->sink:Lid/desk/launcher/NotifAccess$Sink;

    .line 509
    .local v2, "s":Lid/desk/launcher/NotifAccess$Sink;
    if-eqz v2, :cond_7

    invoke-interface {v2, v0}, Lid/desk/launcher/NotifAccess$Sink;->onFg(Ljava/lang/String;)V

    .line 510
    :cond_7
    return-void

    .line 503
    .end local v2    # "s":Lid/desk/launcher/NotifAccess$Sink;
    :cond_8
    :goto_1
    return-void

    .line 502
    :cond_9
    :goto_2
    return-void
.end method

.method private home()V
    .locals 4

    .line 720
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/NotifAccess$9;

    invoke-direct {v1, p0}, Lid/desk/launcher/NotifAccess$9;-><init>(Lid/desk/launcher/NotifAccess;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 723
    return-void
.end method

.method private iconUri(Ljava/lang/Object;I)Ljava/lang/String;
    .locals 10
    .param p1, "v"    # Ljava/lang/Object;
    .param p2, "max"    # I

    .line 385
    instance-of v0, p1, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static {v0, p2}, Lid/desk/launcher/NotifAccess;->bitmapUri(Landroid/graphics/Bitmap;I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 386
    :cond_0
    instance-of v0, p1, Landroid/graphics/drawable/Icon;

    const-string v1, ""

    if-eqz v0, :cond_4

    .line 388
    :try_start_0
    move-object v0, p1

    check-cast v0, Landroid/graphics/drawable/Icon;

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/Icon;->loadDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 389
    .local v0, "d":Landroid/graphics/drawable/Drawable;
    if-nez v0, :cond_1

    return-object v1

    .line 390
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    goto :goto_0

    :cond_2
    move v2, p2

    .line 391
    .local v2, "w":I
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    if-lez v3, :cond_3

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    goto :goto_1

    :cond_3
    move v3, p2

    .line 392
    .local v3, "h":I
    :goto_1
    int-to-float v4, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 393
    .local v4, "k":F
    int-to-float v5, v2

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v7, v3

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 394
    .local v5, "b":Landroid/graphics/Bitmap;
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 395
    .local v6, "c":Landroid/graphics/Canvas;
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v0, v9, v9, v7, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 396
    invoke-virtual {v0, v6}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 397
    invoke-static {v5, p2}, Lid/desk/launcher/NotifAccess;->bitmapUri(Landroid/graphics/Bitmap;I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 398
    .end local v0    # "d":Landroid/graphics/drawable/Drawable;
    .end local v2    # "w":I
    .end local v3    # "h":I
    .end local v4    # "k":F
    .end local v5    # "b":Landroid/graphics/Bitmap;
    .end local v6    # "c":Landroid/graphics/Canvas;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    return-object v1

    .line 400
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_4
    return-object v1
.end method

.method private imePkg()Ljava/lang/String;
    .locals 3

    .line 491
    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Lid/desk/launcher/NotifAccess;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "default_input_method"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 492
    .local v1, "v":Ljava/lang/String;
    if-nez v1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    .line 493
    .local v2, "c":Landroid/content/ComponentName;
    :goto_0
    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-object v0

    .line 494
    .end local v1    # "v":Ljava/lang/String;
    .end local v2    # "c":Landroid/content/ComponentName;
    :catch_0
    move-exception v1

    .local v1, "ex":Ljava/lang/Exception;
    return-object v0
.end method

.method static declared-synchronized logClear()V
    .locals 2

    const-class v0, Lid/desk/launcher/NotifAccess;

    monitor-enter v0

    .line 347
    :try_start_0
    sget-object v1, Lid/desk/launcher/NotifAccess;->LOG:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    sget-object v1, Lid/desk/launcher/NotifAccess;->INTENTS:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 347
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static declared-synchronized logLast()J
    .locals 3

    const-class v0, Lid/desk/launcher/NotifAccess;

    monitor-enter v0

    .line 339
    :try_start_0
    sget-wide v1, Lid/desk/launcher/NotifAccess;->logSeq:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-wide v1

    .line 339
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static declared-synchronized logSince(J)Ljava/util/List;
    .locals 6
    .param p0, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    const-class v0, Lid/desk/launcher/NotifAccess;

    monitor-enter v0

    .line 342
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 343
    .local v1, "out":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    sget-object v2, Lid/desk/launcher/NotifAccess;->LOG:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .local v3, "o":Lorg/json/JSONObject;
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v4, v4, p0

    if-lez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 344
    .end local v3    # "o":Lorg/json/JSONObject;
    :cond_1
    monitor-exit v0

    return-object v1

    .line 341
    .end local v1    # "out":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    .end local p0    # "id":J
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static maxOf(Ljava/lang/String;)I
    .locals 2
    .param p0, "line"    # Ljava/lang/String;

    .line 167
    const-string v0, "max (\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 168
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private msg(Ljava/lang/String;)V
    .locals 1
    .param p1, "t"    # Ljava/lang/String;

    .line 528
    sget-object v0, Lid/desk/launcher/NotifAccess;->sink:Lid/desk/launcher/NotifAccess$Sink;

    .local v0, "s":Lid/desk/launcher/NotifAccess$Sink;
    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lid/desk/launcher/NotifAccess$Sink;->onMsg(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private nearToggle(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 7
    .param p1, "n"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p2, "label"    # Landroid/graphics/Rect;
    .param p3, "depth"    # I

    .line 676
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    const/16 v1, 0xc

    if-le p3, v1, :cond_0

    goto :goto_2

    .line 677
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    .line 678
    .local v1, "cs":Ljava/lang/CharSequence;
    if-nez v1, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 679
    .local v2, "c":Ljava/lang/String;
    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isCheckable()Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "Switch"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "ToggleButton"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "CheckBox"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 680
    :cond_2
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .local v3, "r":Landroid/graphics/Rect;
    invoke-virtual {p1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 681
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-lez v4, :cond_3

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v5

    mul-int/lit8 v5, v5, 0x2

    const/16 v6, 0x18

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-ge v4, v5, :cond_3

    return-object p1

    .line 683
    .end local v3    # "r":Landroid/graphics/Rect;
    :cond_3
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_5

    .line 684
    invoke-virtual {p1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    add-int/lit8 v5, p3, 0x1

    invoke-direct {p0, v4, p2, v5}, Lid/desk/launcher/NotifAccess;->nearToggle(Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 685
    .local v4, "r":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-eqz v4, :cond_4

    return-object v4

    .line 683
    .end local v4    # "r":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 687
    .end local v3    # "i":I
    :cond_5
    return-object v0

    .line 676
    .end local v1    # "cs":Ljava/lang/CharSequence;
    .end local v2    # "c":Ljava/lang/String;
    :cond_6
    :goto_2
    return-object v0
.end method

.method static openNotif(J)Z
    .locals 3
    .param p0, "id"    # J

    .line 405
    const-class v0, Lid/desk/launcher/NotifAccess;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lid/desk/launcher/NotifAccess;->INTENTS:Ljava/util/LinkedHashMap;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/PendingIntent;

    .local v1, "pi":Landroid/app/PendingIntent;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 406
    const/4 v0, 0x0

    if-nez v1, :cond_0

    return v0

    .line 407
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/app/PendingIntent;->send()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    return v0

    .line 405
    .end local v1    # "pi":Landroid/app/PendingIntent;
    .end local v2    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private postRaw(FFZ)V
    .locals 3
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "down"    # Z

    .line 253
    iput p1, p0, Lid/desk/launcher/NotifAccess;->rawX:F

    iput p2, p0, Lid/desk/launcher/NotifAccess;->rawY:F

    .line 254
    iget-boolean v0, p0, Lid/desk/launcher/NotifAccess;->rawPend:Z

    if-eqz v0, :cond_0

    if-eqz p3, :cond_0

    return-void

    .line 255
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/NotifAccess;->rawPend:Z

    .line 256
    move v0, p3

    .line 257
    .local v0, "d":Z
    iget-object v1, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    new-instance v2, Lid/desk/launcher/NotifAccess$4;

    invoke-direct {v2, p0, v0}, Lid/desk/launcher/NotifAccess$4;-><init>(Lid/desk/launcher/NotifAccess;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 278
    return-void
.end method

.method private recentsRoot()Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 6

    .line 567
    invoke-virtual {p0}, Lid/desk/launcher/NotifAccess;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 568
    .local v0, "r":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v1, Lid/desk/launcher/NotifAccess;->RECENTS_PKGS:Ljava/util/Set;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 570
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lid/desk/launcher/NotifAccess;->getWindows()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 571
    .local v2, "w":Landroid/view/accessibility/AccessibilityWindowInfo;
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 572
    .local v3, "x":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_1

    sget-object v4, Lid/desk/launcher/NotifAccess;->RECENTS_PKGS:Ljava/util/Set;

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_1

    return-object v3

    .line 573
    .end local v2    # "w":Landroid/view/accessibility/AccessibilityWindowInfo;
    .end local v3    # "x":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_1
    goto :goto_0

    .line 574
    :catch_0
    move-exception v1

    :cond_2
    nop

    .line 575
    const/4 v1, 0x0

    return-object v1
.end method

.method private removeCursor()V
    .locals 2

    .line 298
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    iget-object v1, p0, Lid/desk/launcher/NotifAccess;->hideCur:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 299
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->stopTrack()V

    .line 300
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->curAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 301
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->wm:Landroid/view/WindowManager;

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 302
    :cond_1
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/NotifAccess;->curView:Lid/desk/launcher/NotifAccess$CursorView;

    .line 303
    return-void
.end method

.method private retry(II)V
    .locals 4
    .param p1, "n"    # I
    .param p2, "clicks"    # I

    .line 532
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/NotifAccess$6;

    invoke-direct {v1, p0, p1, p2}, Lid/desk/launcher/NotifAccess$6;-><init>(Lid/desk/launcher/NotifAccess;II)V

    .line 556
    if-lez p2, :cond_0

    const-wide/16 v2, 0x384

    goto :goto_1

    :cond_0
    if-nez p1, :cond_1

    const/16 v2, 0x384

    goto :goto_0

    :cond_1
    const/16 v2, 0x1f4

    :goto_0
    int-to-long v2, v2

    .line 532
    :goto_1
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 557
    return-void
.end method

.method private scanClear(Landroid/view/accessibility/AccessibilityNodeInfo;I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 8
    .param p1, "n"    # Landroid/view/accessibility/AccessibilityNodeInfo;
    .param p2, "depth"    # I

    .line 580
    const/4 v0, 0x0

    if-eqz p1, :cond_7

    const/16 v1, 0xe

    if-le p2, v1, :cond_0

    goto :goto_2

    .line 581
    :cond_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    .line 582
    .local v1, "id":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v2

    .line 583
    .local v2, "cd":Ljava/lang/CharSequence;
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, "clear"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v3

    .line 584
    .local v5, "idHit":Z
    :goto_0
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".*(hapus semua|tutup semua|clear all|close all|bersihkan).*"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v3, v4

    .line 585
    .local v3, "cdHit":Z
    :cond_2
    if-nez v5, :cond_3

    if-eqz v3, :cond_4

    :cond_3
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v4

    if-eqz v4, :cond_4

    return-object p1

    .line 586
    :cond_4
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v6

    if-ge v4, v6, :cond_6

    .line 587
    invoke-virtual {p1, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    add-int/lit8 v7, p2, 0x1

    invoke-direct {p0, v6, v7}, Lid/desk/launcher/NotifAccess;->scanClear(Landroid/view/accessibility/AccessibilityNodeInfo;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    .line 588
    .local v6, "r":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-eqz v6, :cond_5

    return-object v6

    .line 586
    .end local v6    # "r":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 590
    .end local v4    # "i":I
    :cond_6
    return-object v0

    .line 580
    .end local v1    # "id":Ljava/lang/String;
    .end local v2    # "cd":Ljava/lang/CharSequence;
    .end local v3    # "cdHit":Z
    .end local v5    # "idHit":Z
    :cond_7
    :goto_2
    return-object v0
.end method

.method private startTrack()V
    .locals 2

    .line 147
    iget-boolean v0, p0, Lid/desk/launcher/NotifAccess;->trackRun:Z

    if-eqz v0, :cond_0

    return-void

    .line 148
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/NotifAccess;->trackRun:Z

    .line 149
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lid/desk/launcher/NotifAccess$3;

    invoke-direct {v1, p0}, Lid/desk/launcher/NotifAccess$3;-><init>(Lid/desk/launcher/NotifAccess;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 155
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 156
    return-void
.end method

.method private stopTrack()V
    .locals 3

    .line 159
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->trackServer:Ljava/net/ServerSocket;

    .line 160
    .local v0, "sv":Ljava/net/ServerSocket;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 161
    :cond_0
    :goto_0
    iget-object v1, p0, Lid/desk/launcher/NotifAccess;->trackProc:Ljava/lang/Process;

    .line 162
    .local v1, "p":Ljava/lang/Process;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 163
    :cond_1
    const/4 v2, 0x0

    iput-object v2, p0, Lid/desk/launcher/NotifAccess;->trackProc:Ljava/lang/Process;

    .line 164
    return-void
.end method

.method private tap(FF)Z
    .locals 9
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 596
    :try_start_0
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .local v0, "p":Landroid/graphics/Path;
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 597
    new-instance v1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {v1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    move-object v7, v1

    .line 598
    .local v7, "b":Landroid/accessibilityservice/GestureDescription$Builder;
    new-instance v8, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x46

    move-object v1, v8

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    invoke-virtual {v7, v8}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 599
    invoke-virtual {v7}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v2}, Lid/desk/launcher/NotifAccess;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 600
    .end local v0    # "p":Landroid/graphics/Path;
    .end local v7    # "b":Landroid/accessibilityservice/GestureDescription$Builder;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return v1
.end method

.method private track()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 174
    :try_start_0
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->trackRoot()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_0

    return-void

    :catch_0
    move-exception v0

    .line 175
    :cond_0
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->trackSocket()V

    .line 176
    return-void
.end method

.method private trackRoot()Z
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "su"

    aput-object v4, v2, v3

    const/4 v5, 0x1

    const-string v6, "-c"

    aput-object v6, v2, v5

    const-string v7, "getevent -pl"

    const/4 v8, 0x2

    aput-object v7, v2, v8

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 181
    .local v0, "p":Ljava/lang/Process;
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v7, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 182
    .local v2, "r":Ljava/io/BufferedReader;
    const/4 v7, 0x0

    .local v7, "cur":Ljava/lang/String;
    const/4 v9, 0x0

    .line 183
    .local v9, "found":Ljava/lang/String;
    const/4 v10, 0x0

    .local v10, "mx":I
    const/4 v11, 0x0

    .line 184
    .local v11, "my":I
    :cond_0
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    move-object v13, v12

    .local v13, "line":Ljava/lang/String;
    if-eqz v12, :cond_4

    .line 185
    const-string v12, "add device"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 186
    if-eqz v7, :cond_1

    if-lez v10, :cond_1

    if-lez v11, :cond_1

    move-object v9, v7

    goto :goto_1

    .line 187
    :cond_1
    const/16 v12, 0x3a

    invoke-virtual {v13, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    add-int/2addr v12, v5

    invoke-virtual {v13, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    const/4 v11, 0x0

    goto :goto_0

    .line 188
    :cond_2
    const-string v12, "ABS_MT_POSITION_X"

    invoke-virtual {v13, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-static {v13}, Lid/desk/launcher/NotifAccess;->maxOf(Ljava/lang/String;)I

    move-result v10

    goto :goto_0

    .line 189
    :cond_3
    const-string v12, "ABS_MT_POSITION_Y"

    invoke-virtual {v13, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-static {v13}, Lid/desk/launcher/NotifAccess;->maxOf(Ljava/lang/String;)I

    move-result v11

    goto :goto_0

    .line 191
    :cond_4
    :goto_1
    if-nez v9, :cond_5

    if-eqz v7, :cond_5

    if-lez v10, :cond_5

    if-lez v11, :cond_5

    move-object v9, v7

    .line 192
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 193
    if-nez v9, :cond_6

    return v3

    .line 194
    :cond_6
    iput v10, p0, Lid/desk/launcher/NotifAccess;->panelMaxX:I

    iput v11, p0, Lid/desk/launcher/NotifAccess;->panelMaxY:I

    .line 195
    new-instance v12, Ljava/lang/ProcessBuilder;

    new-array v1, v1, [Ljava/lang/String;

    aput-object v4, v1, v3

    aput-object v6, v1, v5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "exec getevent -l "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v8

    invoke-direct {v12, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 196
    .local v1, "q":Ljava/lang/Process;
    iput-object v1, p0, Lid/desk/launcher/NotifAccess;->trackProc:Ljava/lang/Process;

    .line 197
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v3}, Lid/desk/launcher/NotifAccess;->feed(Ljava/io/BufferedReader;)V

    .line 198
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 199
    const/4 v3, 0x0

    iput-object v3, p0, Lid/desk/launcher/NotifAccess;->trackProc:Ljava/lang/Process;

    .line 200
    return v5
.end method

.method private trackSocket()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    new-instance v0, Ljava/net/ServerSocket;

    const-string v1, "127.0.0.1"

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    const/16 v2, 0x15df

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    .line 206
    .local v0, "ss":Ljava/net/ServerSocket;
    iput-object v0, p0, Lid/desk/launcher/NotifAccess;->trackServer:Ljava/net/ServerSocket;

    .line 207
    const/4 v1, 0x2

    sput v1, Lid/desk/launcher/NotifAccess;->trackState:I

    .line 209
    :goto_0
    const/4 v2, 0x0

    :try_start_0
    sget-boolean v3, Lid/desk/launcher/NotifAccess;->cursorOn:Z

    if-eqz v3, :cond_0

    .line 210
    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    .local v3, "so":Ljava/net/Socket;
    :try_start_1
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {p0, v4}, Lid/desk/launcher/NotifAccess;->feed(Ljava/io/BufferedReader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 212
    :goto_1
    :try_start_2
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catch_1
    move-exception v4

    .line 213
    :goto_2
    :try_start_3
    sput v1, Lid/desk/launcher/NotifAccess;->trackState:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 214
    .end local v3    # "so":Ljava/net/Socket;
    goto :goto_0

    .line 215
    :cond_0
    :try_start_4
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception v1

    :goto_3
    iput-object v2, p0, Lid/desk/launcher/NotifAccess;->trackServer:Ljava/net/ServerSocket;

    .line 216
    return-void

    .line 215
    :catchall_0
    move-exception v1

    :try_start_5
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    :catch_3
    move-exception v3

    :goto_4
    iput-object v2, p0, Lid/desk/launcher/NotifAccess;->trackServer:Ljava/net/ServerSocket;

    throw v1
.end method


# virtual methods
.method click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 2
    .param p1, "n"    # Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 636
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-eqz p1, :cond_1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_1

    .line 637
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x10

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    return v1

    .line 636
    :cond_0
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    goto :goto_0

    .line 639
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method closeAll()V
    .locals 1

    .line 516
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lid/desk/launcher/NotifAccess;->closeAll(Ljava/lang/Runnable;)V

    return-void
.end method

.method closeAll(Ljava/lang/Runnable;)V
    .locals 1
    .param p1, "done"    # Ljava/lang/Runnable;

    .line 523
    iput-object p1, p0, Lid/desk/launcher/NotifAccess;->closeDone:Ljava/lang/Runnable;

    .line 524
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lid/desk/launcher/NotifAccess;->performGlobalAction(I)Z

    .line 525
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lid/desk/launcher/NotifAccess;->retry(II)V

    .line 526
    return-void
.end method

.method dataToggle(Z)V
    .locals 1
    .param p1, "on"    # Z

    .line 644
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lid/desk/launcher/NotifAccess;->dataStep(IZ)V

    return-void
.end method

.method forceStop(Ljava/lang/String;)V
    .locals 1
    .param p1, "label"    # Ljava/lang/String;

    .line 695
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0, p1}, Lid/desk/launcher/NotifAccess;->forceStep(IILjava/lang/String;)V

    return-void
.end method

.method lock()Z
    .locals 2

    .line 91
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lid/desk/launcher/NotifAccess;->performGlobalAction(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 18
    .param p1, "e"    # Landroid/view/accessibility/AccessibilityEvent;

    .line 445
    move-object/from16 v0, p0

    if-nez p1, :cond_0

    return-void

    .line 446
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v1

    .line 447
    .local v1, "et":I
    const/4 v2, 0x1

    if-eq v1, v2, :cond_14

    const/4 v3, 0x2

    if-eq v1, v3, :cond_14

    const/16 v3, 0x1000

    if-eq v1, v3, :cond_14

    const/16 v3, 0x8

    if-ne v1, v3, :cond_1

    move/from16 v16, v1

    goto/16 :goto_8

    .line 452
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v3

    const/16 v4, 0x20

    if-ne v3, v4, :cond_2

    invoke-direct/range {p0 .. p1}, Lid/desk/launcher/NotifAccess;->foreground(Landroid/view/accessibility/AccessibilityEvent;)V

    return-void

    .line 453
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v3

    const/16 v4, 0x40

    if-eq v3, v4, :cond_3

    return-void

    .line 454
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    const-string v4, ""

    if-nez v3, :cond_4

    move-object v3, v4

    goto :goto_0

    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 455
    .local v3, "pkg":Ljava/lang/String;
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lid/desk/launcher/NotifAccess;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    return-void

    .line 456
    :cond_5
    const-string v5, ""

    .local v5, "title":Ljava/lang/String;
    const-string v6, ""

    .local v6, "text":Ljava/lang/String;
    const-string v7, ""

    .local v7, "sub":Ljava/lang/String;
    const-string v8, ""

    .line 457
    .local v8, "art":Ljava/lang/String;
    const/4 v9, 0x0

    .line 458
    .local v9, "intent":Landroid/app/PendingIntent;
    const/4 v10, 0x0

    .line 459
    .local v10, "tok":Landroid/media/session/MediaSession$Token;
    const/4 v11, 0x0

    .line 460
    .local v11, "mediaish":Z
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getParcelableData()Landroid/os/Parcelable;

    move-result-object v12

    instance-of v12, v12, Landroid/app/Notification;

    if-eqz v12, :cond_d

    .line 461
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getParcelableData()Landroid/os/Parcelable;

    move-result-object v12

    check-cast v12, Landroid/app/Notification;

    .line 462
    .local v12, "n":Landroid/app/Notification;
    iget-object v9, v12, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    .line 463
    iget-object v14, v12, Landroid/app/Notification;->extras:Landroid/os/Bundle;

    .line 464
    .local v14, "x":Landroid/os/Bundle;
    if-eqz v14, :cond_c

    .line 465
    const-string v15, "android.title"

    invoke-virtual {v14, v15}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v15

    .local v15, "a":Ljava/lang/CharSequence;
    const-string v2, "android.text"

    invoke-virtual {v14, v2}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    .local v2, "b":Ljava/lang/CharSequence;
    const-string v13, "android.subText"

    invoke-virtual {v14, v13}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v13

    .line 466
    .local v13, "c":Ljava/lang/CharSequence;
    if-nez v15, :cond_6

    move-object/from16 v16, v4

    goto :goto_1

    :cond_6
    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    :goto_1
    move-object/from16 v5, v16

    .line 467
    if-nez v2, :cond_7

    move-object/from16 v16, v4

    goto :goto_2

    :cond_7
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    :goto_2
    move-object/from16 v6, v16

    .line 468
    if-nez v13, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_3
    move-object v7, v4

    .line 469
    const-string v4, "android.mediaSession"

    invoke-virtual {v14, v4}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    .line 470
    .local v4, "t":Ljava/lang/Object;
    move/from16 v16, v1

    .end local v1    # "et":I
    .local v16, "et":I
    instance-of v1, v4, Landroid/media/session/MediaSession$Token;

    if-eqz v1, :cond_9

    move-object v10, v4

    check-cast v10, Landroid/media/session/MediaSession$Token;

    .line 471
    :cond_9
    if-eqz v10, :cond_a

    const/4 v1, 0x1

    goto :goto_4

    :cond_a
    const/4 v1, 0x0

    :goto_4
    move v11, v1

    .line 472
    const-string v1, "android.largeIcon"

    invoke-virtual {v14, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v17, v2

    .end local v2    # "b":Ljava/lang/CharSequence;
    .local v17, "b":Ljava/lang/CharSequence;
    const/16 v2, 0xa0

    invoke-direct {v0, v1, v2}, Lid/desk/launcher/NotifAccess;->iconUri(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v8

    .line 473
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "android.picture"

    invoke-virtual {v14, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Lid/desk/launcher/NotifAccess;->iconUri(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v8

    :cond_b
    move-object v1, v5

    move-object v2, v7

    move-object v4, v8

    move-object v12, v10

    move v5, v11

    move-object v11, v9

    goto :goto_5

    .line 464
    .end local v4    # "t":Ljava/lang/Object;
    .end local v13    # "c":Ljava/lang/CharSequence;
    .end local v15    # "a":Ljava/lang/CharSequence;
    .end local v16    # "et":I
    .end local v17    # "b":Ljava/lang/CharSequence;
    .restart local v1    # "et":I
    :cond_c
    move/from16 v16, v1

    .end local v1    # "et":I
    .restart local v16    # "et":I
    move-object v1, v5

    move-object v2, v7

    move-object v4, v8

    move-object v12, v10

    move v5, v11

    move-object v11, v9

    goto :goto_5

    .line 460
    .end local v12    # "n":Landroid/app/Notification;
    .end local v14    # "x":Landroid/os/Bundle;
    .end local v16    # "et":I
    .restart local v1    # "et":I
    :cond_d
    move/from16 v16, v1

    .end local v1    # "et":I
    .restart local v16    # "et":I
    move-object v1, v5

    move-object v2, v7

    move-object v4, v8

    move-object v12, v10

    move v5, v11

    move-object v11, v9

    .line 476
    .end local v7    # "sub":Ljava/lang/String;
    .end local v8    # "art":Ljava/lang/String;
    .end local v9    # "intent":Landroid/app/PendingIntent;
    .end local v10    # "tok":Landroid/media/session/MediaSession$Token;
    .local v1, "title":Ljava/lang/String;
    .local v2, "sub":Ljava/lang/String;
    .local v4, "art":Ljava/lang/String;
    .local v5, "mediaish":Z
    .local v11, "intent":Landroid/app/PendingIntent;
    .local v12, "tok":Landroid/media/session/MediaSession$Token;
    :goto_5
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_e

    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_e

    .line 477
    invoke-virtual/range {p1 .. p1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v7

    const/4 v8, 0x0

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v13, v6

    goto :goto_6

    .line 479
    :cond_e
    move-object v13, v6

    .end local v6    # "text":Ljava/lang/String;
    .local v13, "text":Ljava/lang/String;
    :goto_6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_f

    return-void

    .line 480
    :cond_f
    if-nez v5, :cond_10

    sget-object v6, Lid/desk/launcher/NotifAccess;->MEDIA_PKGS:Ljava/util/Set;

    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    :cond_10
    move v14, v5

    .line 481
    .end local v5    # "mediaish":Z
    .local v14, "mediaish":Z
    if-eqz v14, :cond_13

    .line 482
    if-eqz v12, :cond_11

    sput-object v12, Lid/desk/launcher/NotifAccess;->mediaToken:Landroid/media/session/MediaSession$Token;

    goto :goto_7

    .line 483
    :cond_11
    sget-object v5, Lid/desk/launcher/NotifAccess;->MEDIA:Lid/desk/launcher/NotifAccess$MediaSnap;

    iget-object v5, v5, Lid/desk/launcher/NotifAccess$MediaSnap;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    const/4 v5, 0x0

    sput-object v5, Lid/desk/launcher/NotifAccess;->mediaToken:Landroid/media/session/MediaSession$Token;

    .line 484
    :cond_12
    :goto_7
    sget-object v5, Lid/desk/launcher/NotifAccess;->MEDIA:Lid/desk/launcher/NotifAccess$MediaSnap;

    move-object v6, v3

    move-object v7, v1

    move-object v8, v13

    move-object v9, v2

    move-object v10, v4

    invoke-virtual/range {v5 .. v10}, Lid/desk/launcher/NotifAccess$MediaSnap;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    :cond_13
    const/4 v5, 0x1

    invoke-static {v3, v1, v13, v5, v11}, Lid/desk/launcher/NotifAccess;->deliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/app/PendingIntent;)V

    .line 487
    return-void

    .line 447
    .end local v2    # "sub":Ljava/lang/String;
    .end local v3    # "pkg":Ljava/lang/String;
    .end local v4    # "art":Ljava/lang/String;
    .end local v11    # "intent":Landroid/app/PendingIntent;
    .end local v12    # "tok":Landroid/media/session/MediaSession$Token;
    .end local v13    # "text":Ljava/lang/String;
    .end local v14    # "mediaish":Z
    .end local v16    # "et":I
    .local v1, "et":I
    :cond_14
    move/from16 v16, v1

    .line 449
    .end local v1    # "et":I
    .restart local v16    # "et":I
    :goto_8
    invoke-direct/range {p0 .. p1}, Lid/desk/launcher/NotifAccess;->cursorEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 450
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 88
    sget-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    :cond_0
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .line 733
    return-void
.end method

.method protected onServiceConnected()V
    .locals 4

    .line 80
    sput-object p0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    .line 81
    const-string v0, "gamemode"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lid/desk/launcher/NotifAccess;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "hud"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lid/desk/launcher/GameHud;->show()V

    .line 82
    :cond_0
    const-string v0, "desk"

    invoke-virtual {p0, v0, v1}, Lid/desk/launcher/NotifAccess;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 83
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v2, "cursor_other"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "cursor_scale"

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    invoke-virtual {p0, v1, v2}, Lid/desk/launcher/NotifAccess;->setCursor(ZF)V

    .line 84
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1
    .param p1, "i"    # Landroid/content/Intent;

    .line 86
    sget-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    :cond_0
    invoke-direct {p0}, Lid/desk/launcher/NotifAccess;->removeCursor()V

    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result v0

    return v0
.end method

.method power()Z
    .locals 1

    .line 513
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lid/desk/launcher/NotifAccess;->performGlobalAction(I)Z

    move-result v0

    return v0
.end method

.method setCursor(ZF)V
    .locals 2
    .param p1, "on"    # Z
    .param p2, "size"    # F

    .line 126
    sput-boolean p1, Lid/desk/launcher/NotifAccess;->cursorOn:Z

    iput p2, p0, Lid/desk/launcher/NotifAccess;->curScale:F

    .line 127
    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lid/desk/launcher/NotifAccess;->trackRun:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    sput v0, Lid/desk/launcher/NotifAccess;->trackState:I

    .line 128
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/NotifAccess;->h:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/NotifAccess$2;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/NotifAccess$2;-><init>(Lid/desk/launcher/NotifAccess;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    return-void
.end method

.method tapNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 4
    .param p1, "n"    # Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 604
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 605
    .local v0, "r":Landroid/graphics/Rect;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-eqz p1, :cond_1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    .line 606
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 607
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    const/16 v3, 0xa

    if-le v2, v3, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-le v2, v3, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, v2, v3}, Lid/desk/launcher/NotifAccess;->tap(FF)Z

    move-result v2

    return v2

    .line 605
    :cond_0
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    goto :goto_0

    .line 609
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    return v1
.end method
