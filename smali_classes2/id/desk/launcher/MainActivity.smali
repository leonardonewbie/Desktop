.class public Lid/desk/launcher/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field static final HOST:Ljava/lang/String; = "desk.local"

.field static final REQ_CAM:I = 0x9

.field static final REQ_MIC:I = 0x7

.field static final REQ_PHONE:I = 0xb

.field static final REQ_REC:I = 0xd

.field static final REQ_SMS:I = 0xc

.field static final REQ_WEBMEDIA:I = 0xa


# instance fields
.field private box:Landroid/widget/FrameLayout;

.field private bridge:Lid/desk/launcher/Bridge;

.field private final brightObs:Landroid/database/ContentObserver;

.field private callL:Landroid/telephony/PhoneStateListener;

.field private cam:Landroid/hardware/Camera;

.field private camFacing:I

.field private camId:Ljava/lang/String;

.field private camIdx:I

.field private camPending:Ljava/lang/String;

.field private camShotBusy:Z

.field private camShown:Z

.field private final camViews:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/view/TextureView;",
            ">;"
        }
    .end annotation
.end field

.field private curPad:Z

.field private curPadX:F

.field private curPadY:F

.field private final curPtrs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "[F>;"
        }
    .end annotation
.end field

.field private lastCallState:I

.field private lastKb:I

.field volatile letSleep:Z

.field private nCur:Lid/desk/launcher/NotifAccess$CursorView;

.field private final nCurHide:Ljava/lang/Runnable;

.field private nCurOn:Z

.field private needReload:Z

.field private final netHeaders:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final netSeen:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private padDrag:Z

.field private final padHoldRun:Ljava/lang/Runnable;

.field private padId:I

.field private padJx:F

.field private padJy:F

.field private volatile pausedAt:J

.field private pendReq:Landroid/webkit/PermissionRequest;

.field private final plugRx:Landroid/content/BroadcastReceiver;

.field private recAudio:Ljava/lang/String;

.field private recOrient:Ljava/lang/String;

.field private recPath:Ljava/lang/String;

.field private final recRx:Landroid/content/BroadcastReceiver;

.field private recShake:I

.field private recStop:Ljava/lang/String;

.field private volatile resumed:Z

.field private final screenOffRx:Landroid/content/BroadcastReceiver;

.field private shown:Z

.field private splashMp:Landroid/media/MediaPlayer;

.field private sr:Landroid/speech/SpeechRecognizer;

.field private srLang:Ljava/lang/String;

.field private srOffline:Z

.field private srRetried:Z

.field term:Lid/desk/launcher/Term;

.field private volatile termKeys:Z

.field private tts:Landroid/speech/tts/TextToSpeech;

.field private ttsReady:Z

.field private final updH:Landroid/os/Handler;

.field private final updLoop:Ljava/lang/Runnable;

.field private wall:Lid/desk/launcher/WallPlayer;

.field private wallSeq:I

.field private web:Landroid/webkit/WebView;

.field private final webWins:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 44
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->termKeys:Z

    .line 45
    iput v0, p0, Lid/desk/launcher/MainActivity;->lastKb:I

    .line 82
    iput v0, p0, Lid/desk/launcher/MainActivity;->wallSeq:I

    .line 96
    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->nCurOn:Z

    .line 98
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lid/desk/launcher/MainActivity;->webWins:Ljava/util/HashMap;

    .line 100
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lid/desk/launcher/MainActivity;->camViews:Ljava/util/HashMap;

    .line 108
    iput v0, p0, Lid/desk/launcher/MainActivity;->camFacing:I

    const/4 v1, -0x1

    iput v1, p0, Lid/desk/launcher/MainActivity;->camIdx:I

    .line 109
    const/4 v2, 0x1

    iput-boolean v2, p0, Lid/desk/launcher/MainActivity;->letSleep:Z

    .line 111
    new-instance v3, Lid/desk/launcher/MainActivity$4;

    new-instance v4, Landroid/os/Handler;

    .line 112
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v3, p0, v4}, Lid/desk/launcher/MainActivity$4;-><init>(Lid/desk/launcher/MainActivity;Landroid/os/Handler;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->brightObs:Landroid/database/ContentObserver;

    .line 119
    new-instance v3, Lid/desk/launcher/MainActivity$5;

    invoke-direct {v3, p0}, Lid/desk/launcher/MainActivity$5;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->screenOffRx:Landroid/content/BroadcastReceiver;

    .line 127
    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->resumed:Z

    .line 128
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lid/desk/launcher/MainActivity;->pausedAt:J

    .line 130
    new-instance v3, Lid/desk/launcher/MainActivity$6;

    invoke-direct {v3, p0}, Lid/desk/launcher/MainActivity$6;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->plugRx:Landroid/content/BroadcastReceiver;

    .line 135
    new-instance v3, Lid/desk/launcher/MainActivity$7;

    invoke-direct {v3, p0}, Lid/desk/launcher/MainActivity$7;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->nCurHide:Ljava/lang/Runnable;

    .line 1001
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->netSeen:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1002
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->netHeaders:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1149
    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->curPad:Z

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->padDrag:Z

    .line 1150
    iput v1, p0, Lid/desk/launcher/MainActivity;->padId:I

    .line 1152
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->curPtrs:Ljava/util/HashMap;

    .line 1213
    new-instance v3, Lid/desk/launcher/MainActivity$46;

    invoke-direct {v3, p0}, Lid/desk/launcher/MainActivity$46;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->padHoldRun:Ljava/lang/Runnable;

    .line 1260
    iput-boolean v2, p0, Lid/desk/launcher/MainActivity;->srOffline:Z

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->srRetried:Z

    .line 1261
    const-string v0, "id-ID"

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->srLang:Ljava/lang/String;

    .line 1316
    iput v1, p0, Lid/desk/launcher/MainActivity;->lastCallState:I

    .line 1336
    new-instance v0, Lid/desk/launcher/MainActivity$50;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$50;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recRx:Landroid/content/BroadcastReceiver;

    .line 1344
    const-string v0, "auto"

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recOrient:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recPath:Ljava/lang/String;

    const-string v0, "button"

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recStop:Ljava/lang/String;

    const-string v0, "none"

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recAudio:Ljava/lang/String;

    .line 1345
    const/4 v0, 0x5

    iput v0, p0, Lid/desk/launcher/MainActivity;->recShake:I

    .line 1514
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->updH:Landroid/os/Handler;

    .line 1515
    new-instance v0, Lid/desk/launcher/MainActivity$59;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$59;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->updLoop:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lid/desk/launcher/MainActivity;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->termKeys:Z

    return v0
.end method

.method static synthetic access$002(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->termKeys:Z

    return p1
.end method

.method static synthetic access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$1000(Lid/desk/launcher/MainActivity;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->shown:Z

    return v0
.end method

.method static synthetic access$1102(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->needReload:Z

    return p1
.end method

.method static synthetic access$1200(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->requestStartupPermissions()V

    return-void
.end method

.method static synthetic access$1300(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->splashStop()V

    return-void
.end method

.method static synthetic access$1400(Lid/desk/launcher/MainActivity;)Landroid/media/MediaPlayer;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->splashMp:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$1402(Lid/desk/launcher/MainActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Landroid/media/MediaPlayer;

    .line 38
    iput-object p1, p0, Lid/desk/launcher/MainActivity;->splashMp:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$1500(Lid/desk/launcher/MainActivity;)Landroid/widget/FrameLayout;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$1600(Lid/desk/launcher/MainActivity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Landroid/widget/FrameLayout;
    .param p2, "x2"    # Ljava/lang/Runnable;

    .line 38
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/MainActivity;->startVideoSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$1702(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->nCurOn:Z

    return p1
.end method

.method static synthetic access$1802(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->curPad:Z

    return p1
.end method

.method static synthetic access$1900(Lid/desk/launcher/MainActivity;)Ljava/lang/Runnable;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->nCurHide:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$200(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/WallPlayer;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    return-object v0
.end method

.method static synthetic access$2000(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->webWinDrop(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2100(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Ljava/lang/String;

    .line 38
    invoke-static {p0}, Lid/desk/launcher/MainActivity;->desktopUA(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2200(Lid/desk/launcher/MainActivity;Ljava/lang/String;Landroid/webkit/WebResourceRequest;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Landroid/webkit/WebResourceRequest;

    .line 38
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/MainActivity;->netLog(Ljava/lang/String;Landroid/webkit/WebResourceRequest;)V

    return-void
.end method

.method static synthetic access$2300(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->l2dPage(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2402(Lid/desk/launcher/MainActivity;Landroid/webkit/PermissionRequest;)Landroid/webkit/PermissionRequest;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Landroid/webkit/PermissionRequest;

    .line 38
    iput-object p1, p0, Lid/desk/launcher/MainActivity;->pendReq:Landroid/webkit/PermissionRequest;

    return-object p1
.end method

.method static synthetic access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->webWins:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$2600(Lid/desk/launcher/MainActivity;Landroid/view/View;ZFFFFFFFF)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Landroid/view/View;
    .param p2, "x2"    # Z
    .param p3, "x3"    # F
    .param p4, "x4"    # F
    .param p5, "x5"    # F
    .param p6, "x6"    # F
    .param p7, "x7"    # F
    .param p8, "x8"    # F
    .param p9, "x9"    # F
    .param p10, "x10"    # F

    .line 38
    invoke-direct/range {p0 .. p10}, Lid/desk/launcher/MainActivity;->place(Landroid/view/View;ZFFFFFFFF)V

    return-void
.end method

.method static synthetic access$2700(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->camViews:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$2802(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->camShown:Z

    return p1
.end method

.method static synthetic access$2900(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camStart()V

    return-void
.end method

.method static synthetic access$300(Lid/desk/launcher/MainActivity;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget v0, p0, Lid/desk/launcher/MainActivity;->wallSeq:I

    return v0
.end method

.method static synthetic access$3000(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camStop()V

    return-void
.end method

.method static synthetic access$302(Lid/desk/launcher/MainActivity;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # I

    .line 38
    iput p1, p0, Lid/desk/launcher/MainActivity;->wallSeq:I

    return p1
.end method

.method static synthetic access$3102(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lid/desk/launcher/MainActivity;->camPending:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3200(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->camView(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lid/desk/launcher/MainActivity;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget v0, p0, Lid/desk/launcher/MainActivity;->camFacing:I

    return v0
.end method

.method static synthetic access$3302(Lid/desk/launcher/MainActivity;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # I

    .line 38
    iput p1, p0, Lid/desk/launcher/MainActivity;->camFacing:I

    return p1
.end method

.method static synthetic access$3400(Lid/desk/launcher/MainActivity;)Landroid/hardware/Camera;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    return-object v0
.end method

.method static synthetic access$3500(Lid/desk/launcher/MainActivity;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->camShotBusy:Z

    return v0
.end method

.method static synthetic access$3502(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->camShotBusy:Z

    return p1
.end method

.method static synthetic access$3600(Lid/desk/launcher/MainActivity;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget v0, p0, Lid/desk/launcher/MainActivity;->camIdx:I

    return v0
.end method

.method static synthetic access$3700(Lid/desk/launcher/MainActivity;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->camId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3702(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lid/desk/launcher/MainActivity;->camId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3800(Lid/desk/launcher/MainActivity;)Landroid/speech/tts/TextToSpeech;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    return-object v0
.end method

.method static synthetic access$3802(Lid/desk/launcher/MainActivity;Landroid/speech/tts/TextToSpeech;)Landroid/speech/tts/TextToSpeech;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Landroid/speech/tts/TextToSpeech;

    .line 38
    iput-object p1, p0, Lid/desk/launcher/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    return-object p1
.end method

.method static synthetic access$3900(Lid/desk/launcher/MainActivity;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->ttsReady:Z

    return v0
.end method

.method static synthetic access$3902(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->ttsReady:Z

    return p1
.end method

.method static synthetic access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4002(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->padDrag:Z

    return p1
.end method

.method static synthetic access$4100(Lid/desk/launcher/MainActivity;Landroid/view/MotionEvent;I)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Landroid/view/MotionEvent;
    .param p2, "x2"    # I

    .line 38
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/MainActivity;->padEvent(Landroid/view/MotionEvent;I)V

    return-void
.end method

.method static synthetic access$4200(Lid/desk/launcher/MainActivity;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget v0, p0, Lid/desk/launcher/MainActivity;->lastCallState:I

    return v0
.end method

.method static synthetic access$4202(Lid/desk/launcher/MainActivity;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # I

    .line 38
    iput p1, p0, Lid/desk/launcher/MainActivity;->lastCallState:I

    return p1
.end method

.method static synthetic access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1, p2}, Lid/desk/launcher/MainActivity;->voice(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4402(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    iput-object p1, p0, Lid/desk/launcher/MainActivity;->srLang:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$4500(Lid/desk/launcher/MainActivity;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->srOffline:Z

    return v0
.end method

.method static synthetic access$4502(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->srOffline:Z

    return p1
.end method

.method static synthetic access$4600(Lid/desk/launcher/MainActivity;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->srRetried:Z

    return v0
.end method

.method static synthetic access$4602(Lid/desk/launcher/MainActivity;Z)Z
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Z

    .line 38
    iput-boolean p1, p0, Lid/desk/launcher/MainActivity;->srRetried:Z

    return p1
.end method

.method static synthetic access$4700(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->srStart()V

    return-void
.end method

.method static synthetic access$4800(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->srKill()V

    return-void
.end method

.method static synthetic access$4900(Lid/desk/launcher/MainActivity;)Landroid/speech/SpeechRecognizer;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    return-object v0
.end method

.method static synthetic access$500(Lid/desk/launcher/MainActivity;)Z
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->resumed:Z

    return v0
.end method

.method static synthetic access$5000(Lid/desk/launcher/MainActivity;Landroid/speech/SpeechRecognizer;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Landroid/speech/SpeechRecognizer;

    .line 38
    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->srKillLater(Landroid/speech/SpeechRecognizer;)V

    return-void
.end method

.method static synthetic access$5100(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # Ljava/lang/String;

    .line 38
    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->pushNotif(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5200(Lid/desk/launcher/MainActivity;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->updH:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600(Lid/desk/launcher/MainActivity;)J
    .locals 2
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-wide v0, p0, Lid/desk/launcher/MainActivity;->pausedAt:J

    return-wide v0
.end method

.method static synthetic access$700(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/NotifAccess$CursorView;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    return-object v0
.end method

.method static synthetic access$800(Lid/desk/launcher/MainActivity;)I
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget v0, p0, Lid/desk/launcher/MainActivity;->lastKb:I

    return v0
.end method

.method static synthetic access$802(Lid/desk/launcher/MainActivity;I)I
    .locals 0
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;
    .param p1, "x1"    # I

    .line 38
    iput p1, p0, Lid/desk/launcher/MainActivity;->lastKb:I

    return p1
.end method

.method static synthetic access$900(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/Bridge;
    .locals 1
    .param p0, "x0"    # Lid/desk/launcher/MainActivity;

    .line 38
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    return-object v0
.end method

.method private assetText(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .line 866
    :try_start_0
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 867
    .local v0, "in":Ljava/io/InputStream;
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 868
    .local v1, "bo":Ljava/io/ByteArrayOutputStream;
    const/16 v2, 0x1000

    new-array v2, v2, [B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 870
    .local v2, "b":[B
    :goto_0
    :try_start_1
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 871
    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 870
    .end local v4    # "n":I
    :catchall_0
    move-exception v3

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .end local p1    # "name":Ljava/lang/String;
    throw v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 872
    .end local v0    # "in":Ljava/io/InputStream;
    .end local v1    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "b":[B
    .restart local p1    # "name":Ljava/lang/String;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method

.method private camCloseAll()V
    .locals 4

    .line 818
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camStop()V

    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->camId:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->camShown:Z

    .line 819
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->camViews:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 820
    .local v1, "id":Ljava/lang/String;
    iget-object v2, p0, Lid/desk/launcher/MainActivity;->camViews:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/TextureView;

    .line 821
    .local v2, "tv":Landroid/view/TextureView;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 822
    .end local v1    # "id":Ljava/lang/String;
    .end local v2    # "tv":Landroid/view/TextureView;
    :cond_0
    goto :goto_0

    .line 823
    :cond_1
    return-void
.end method

.method private camIndex(I)I
    .locals 4
    .param p1, "facing"    # I

    .line 714
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v0

    .line 715
    .local v0, "n":I
    new-instance v1, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v1}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 716
    .local v1, "ci":Landroid/hardware/Camera$CameraInfo;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v0, :cond_1

    invoke-static {v2, v1}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    iget v3, v1, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v3, p1, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 717
    .end local v2    # "i":I
    :cond_1
    if-lez v0, :cond_2

    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    const/4 v2, -0x1

    :goto_1
    return v2
.end method

.method private camStart()V
    .locals 8

    .line 721
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    if-nez v0, :cond_8

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->camId:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->camShown:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 722
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->camViews:Ljava/util/HashMap;

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->camId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    .line 723
    .local v0, "tv":Landroid/view/TextureView;
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 724
    :cond_1
    iget v1, p0, Lid/desk/launcher/MainActivity;->camFacing:I

    invoke-direct {p0, v1}, Lid/desk/launcher/MainActivity;->camIndex(I)I

    move-result v1

    .line 725
    .local v1, "idx":I
    if-gez v1, :cond_2

    const-string v2, "toast(\'HP ini tidak punya kamera\')"

    invoke-direct {p0, v2}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    return-void

    .line 727
    :cond_2
    :try_start_0
    invoke-static {v1}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v2

    iput-object v2, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    .line 728
    iput v1, p0, Lid/desk/launcher/MainActivity;->camIdx:I

    .line 729
    new-instance v2, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v2}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 730
    .local v2, "ci":Landroid/hardware/Camera$CameraInfo;
    invoke-static {v1, v2}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 731
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I

    move-result v3

    .line 732
    .local v3, "rot":I
    const/4 v4, 0x1

    if-nez v3, :cond_3

    const/4 v5, 0x0

    goto :goto_0

    :cond_3
    if-ne v3, v4, :cond_4

    const/16 v5, 0x5a

    goto :goto_0

    :cond_4
    const/4 v5, 0x2

    if-ne v3, v5, :cond_5

    const/16 v5, 0xb4

    goto :goto_0

    :cond_5
    const/16 v5, 0x10e

    .line 733
    .local v5, "deg":I
    :goto_0
    iget-object v6, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    iget v7, v2, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v7, v4, :cond_6

    .line 734
    iget v4, v2, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/2addr v4, v5

    rem-int/lit16 v4, v4, 0x168

    rsub-int v4, v4, 0x168

    rem-int/lit16 v4, v4, 0x168

    goto :goto_1

    :cond_6
    iget v4, v2, Landroid/hardware/Camera$CameraInfo;->orientation:I

    sub-int/2addr v4, v5

    add-int/lit16 v4, v4, 0x168

    rem-int/lit16 v4, v4, 0x168

    .line 733
    :goto_1
    invoke-virtual {v6, v4}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 735
    iget-object v4, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    .line 736
    iget-object v4, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    invoke-virtual {v4}, Landroid/hardware/Camera;->startPreview()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 740
    .end local v2    # "ci":Landroid/hardware/Camera$CameraInfo;
    .end local v3    # "rot":I
    .end local v5    # "deg":I
    goto :goto_2

    .line 737
    :catch_0
    move-exception v2

    .line 738
    .local v2, "e":Ljava/lang/Exception;
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camStop()V

    .line 739
    const-string v3, "toast(\'Kamera tidak bisa dibuka\')"

    invoke-direct {p0, v3}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 741
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_2
    return-void

    .line 723
    .end local v1    # "idx":I
    :cond_7
    :goto_3
    return-void

    .line 721
    .end local v0    # "tv":Landroid/view/TextureView;
    :cond_8
    :goto_4
    return-void
.end method

.method private camStop()V
    .locals 2

    .line 744
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    .line 745
    .local v0, "c":Landroid/hardware/Camera;
    const/4 v1, 0x0

    iput-object v1, p0, Lid/desk/launcher/MainActivity;->cam:Landroid/hardware/Camera;

    .line 746
    if-nez v0, :cond_0

    return-void

    .line 747
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/Camera;->stopPreview()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 748
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 749
    :goto_1
    return-void
.end method

.method private camView(Ljava/lang/String;)V
    .locals 7
    .param p1, "id"    # Ljava/lang/String;

    .line 692
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 693
    :cond_0
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camCloseAll()V

    .line 694
    iput-object p1, p0, Lid/desk/launcher/MainActivity;->camId:Ljava/lang/String;

    .line 695
    new-instance v0, Landroid/view/TextureView;

    invoke-direct {v0, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 696
    .local v0, "tv":Landroid/view/TextureView;
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    .line 697
    .local v1, "rad":F
    new-instance v2, Lid/desk/launcher/MainActivity$25;

    invoke-direct {v2, p0, v1}, Lid/desk/launcher/MainActivity$25;-><init>(Lid/desk/launcher/MainActivity;F)V

    invoke-virtual {v0, v2}, Landroid/view/TextureView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 700
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/view/TextureView;->setClipToOutline(Z)V

    .line 701
    new-instance v3, Lid/desk/launcher/MainActivity$26;

    invoke-direct {v3, p0}, Lid/desk/launcher/MainActivity$26;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {v0, v3}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 707
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    if-nez v3, :cond_1

    iget-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v3

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v3

    .line 708
    .local v3, "at":I
    :goto_0
    iget-object v4, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    if-gez v3, :cond_2

    iget-object v5, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v5

    goto :goto_1

    :cond_2
    move v5, v3

    :goto_1
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 709
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/TextureView;->setVisibility(I)V

    .line 710
    iget-object v2, p0, Lid/desk/launcher/MainActivity;->camViews:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 711
    return-void
.end method

.method private curAt(FF)V
    .locals 4
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 1232
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    if-nez v0, :cond_0

    return-void

    .line 1233
    :cond_0
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 1234
    .local v0, "dm":Landroid/util/DisplayMetrics;
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->nCurHide:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lid/desk/launcher/NotifAccess$CursorView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1235
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v2, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    invoke-static {v2, p1}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    .line 1236
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    invoke-static {v2, p2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v1, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    .line 1237
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-virtual {v1}, Lid/desk/launcher/NotifAccess$CursorView;->getAlpha()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-virtual {v1}, Lid/desk/launcher/NotifAccess$CursorView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-virtual {v1, v2}, Lid/desk/launcher/NotifAccess$CursorView;->setAlpha(F)V

    .line 1238
    :cond_1
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-virtual {v1}, Lid/desk/launcher/NotifAccess$CursorView;->invalidate()V

    .line 1239
    return-void
.end method

.method private curTouch(Landroid/view/MotionEvent;)V
    .locals 12
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .line 1156
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1157
    .local v0, "a":I
    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_6

    const/4 v4, 0x5

    if-ne v0, v4, :cond_0

    goto/16 :goto_2

    .line 1161
    :cond_0
    if-ne v0, v1, :cond_4

    .line 1162
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 1163
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v5

    .line 1164
    .local v5, "pid":I
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v6

    .local v6, "x":F
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v7

    .line 1165
    .local v7, "y":F
    iget-object v8, p0, Lid/desk/launcher/MainActivity;->curPtrs:Ljava/util/HashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [F

    .line 1166
    .local v8, "l":[F
    if-nez v8, :cond_1

    iget-object v9, p0, Lid/desk/launcher/MainActivity;->curPtrs:Ljava/util/HashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-array v11, v1, [F

    aput v6, v11, v2

    aput v7, v11, v3

    invoke-virtual {v9, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1167
    :cond_1
    aget v9, v8, v2

    sub-float v9, v6, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    aget v10, v8, v3

    sub-float v10, v7, v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    add-float/2addr v9, v10

    const/high16 v10, 0x3f000000    # 0.5f

    cmpg-float v9, v9, v10

    if-gez v9, :cond_2

    goto :goto_1

    .line 1168
    :cond_2
    aput v6, v8, v2

    aput v7, v8, v3

    .line 1169
    invoke-direct {p0, v6, v7}, Lid/desk/launcher/MainActivity;->curAt(FF)V

    .line 1162
    .end local v5    # "pid":I
    .end local v6    # "x":F
    .end local v7    # "y":F
    .end local v8    # "l":[F
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .end local v4    # "i":I
    :cond_3
    goto :goto_3

    .line 1171
    :cond_4
    const/4 v1, 0x6

    if-eq v0, v1, :cond_5

    if-eq v0, v3, :cond_5

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    .line 1172
    :cond_5
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->curPtrs:Ljava/util/HashMap;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1173
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-gt v1, v3, :cond_7

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->nCurHide:Ljava/lang/Runnable;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v1, v2, v3, v4}, Lid/desk/launcher/NotifAccess$CursorView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3

    .line 1158
    :cond_6
    :goto_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v4

    .line 1159
    .restart local v4    # "i":I
    iget-object v5, p0, Lid/desk/launcher/MainActivity;->curPtrs:Ljava/util/HashMap;

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    new-array v1, v1, [F

    aput v7, v1, v2

    aput v8, v1, v3

    invoke-virtual {v5, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1160
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-direct {p0, v1, v2}, Lid/desk/launcher/MainActivity;->curAt(FF)V

    .line 1161
    .end local v4    # "i":I
    nop

    .line 1175
    :cond_7
    :goto_3
    return-void
.end method

.method private curTouchPad(Landroid/view/MotionEvent;)V
    .locals 11
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .line 1179
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1180
    .local v0, "a":I
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1181
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    iput v2, p0, Lid/desk/launcher/MainActivity;->padId:I

    .line 1182
    iget-object v2, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v2, v2, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iput v2, p0, Lid/desk/launcher/MainActivity;->curPadX:F

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v2, v2, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    iput v2, p0, Lid/desk/launcher/MainActivity;->curPadY:F

    .line 1183
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, p0, Lid/desk/launcher/MainActivity;->padJx:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lid/desk/launcher/MainActivity;->padJy:F

    .line 1184
    iput-boolean v1, p0, Lid/desk/launcher/MainActivity;->padDrag:Z

    .line 1185
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v1, v1, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v2, v2, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    invoke-direct {p0, v1, v2}, Lid/desk/launcher/MainActivity;->curAt(FF)V

    .line 1186
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->padHoldRun:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Lid/desk/launcher/NotifAccess$CursorView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1187
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->padHoldRun:Ljava/lang/Runnable;

    const-wide/16 v3, 0x190

    invoke-virtual {v1, v2, v3, v4}, Lid/desk/launcher/NotifAccess$CursorView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_5

    .line 1188
    :cond_0
    const/high16 v2, 0x41200000    # 10.0f

    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    .line 1189
    iget v1, p0, Lid/desk/launcher/MainActivity;->padId:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 1190
    .local v1, "i":I
    if-gez v1, :cond_1

    return-void

    .line 1191
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    .local v4, "x":F
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    .line 1192
    .local v5, "y":F
    iget v6, p0, Lid/desk/launcher/MainActivity;->curPadX:F

    iget v7, p0, Lid/desk/launcher/MainActivity;->padJx:F

    sub-float v7, v4, v7

    const v8, 0x3fd9999a    # 1.7f

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    iget v7, p0, Lid/desk/launcher/MainActivity;->curPadY:F

    iget v9, p0, Lid/desk/launcher/MainActivity;->padJy:F

    sub-float v9, v5, v9

    mul-float/2addr v9, v8

    add-float/2addr v7, v9

    invoke-direct {p0, v6, v7}, Lid/desk/launcher/MainActivity;->curAt(FF)V

    .line 1193
    iget-boolean v6, p0, Lid/desk/launcher/MainActivity;->padDrag:Z

    if-eqz v6, :cond_2

    invoke-direct {p0, p1, v3}, Lid/desk/launcher/MainActivity;->padEvent(Landroid/view/MotionEvent;I)V

    goto :goto_0

    .line 1194
    :cond_2
    iget v3, p0, Lid/desk/launcher/MainActivity;->padJx:F

    sub-float v3, v4, v3

    float-to-double v6, v3

    iget v3, p0, Lid/desk/launcher/MainActivity;->padJy:F

    sub-float v3, v5, v3

    float-to-double v8, v3

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v2

    float-to-double v2, v3

    cmpl-double v2, v6, v2

    if-lez v2, :cond_4

    .line 1195
    iget-object v2, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget-object v3, p0, Lid/desk/launcher/MainActivity;->padHoldRun:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Lid/desk/launcher/NotifAccess$CursorView;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1197
    .end local v1    # "i":I
    .end local v4    # "x":F
    .end local v5    # "y":F
    :cond_3
    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eq v0, v4, :cond_5

    if-ne v0, v3, :cond_4

    goto :goto_1

    :cond_4
    :goto_0
    goto :goto_5

    .line 1198
    :cond_5
    :goto_1
    iget-object v5, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget-object v6, p0, Lid/desk/launcher/MainActivity;->padHoldRun:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Lid/desk/launcher/NotifAccess$CursorView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1199
    iget-boolean v5, p0, Lid/desk/launcher/MainActivity;->padDrag:Z

    if-eqz v5, :cond_7

    if-ne v0, v4, :cond_6

    move v3, v4

    :cond_6
    invoke-direct {p0, p1, v3}, Lid/desk/launcher/MainActivity;->padEvent(Landroid/view/MotionEvent;I)V

    goto :goto_4

    .line 1200
    :cond_7
    if-ne v0, v4, :cond_a

    .line 1201
    iget v3, p0, Lid/desk/launcher/MainActivity;->padId:I

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    .line 1202
    .local v3, "i":I
    if-ltz v3, :cond_8

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    goto :goto_2

    :cond_8
    iget v5, p0, Lid/desk/launcher/MainActivity;->padJx:F

    .local v5, "x":F
    :goto_2
    if-ltz v3, :cond_9

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    goto :goto_3

    :cond_9
    iget v6, p0, Lid/desk/launcher/MainActivity;->padJy:F

    .line 1203
    .local v6, "y":F
    :goto_3
    iget v7, p0, Lid/desk/launcher/MainActivity;->padJx:F

    sub-float v7, v5, v7

    float-to-double v7, v7

    iget v9, p0, Lid/desk/launcher/MainActivity;->padJy:F

    sub-float v9, v6, v9

    float-to-double v9, v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v9, v2

    float-to-double v9, v9

    cmpg-double v2, v7, v9

    if-gez v2, :cond_a

    .line 1204
    invoke-direct {p0, p1, v1}, Lid/desk/launcher/MainActivity;->padEvent(Landroid/view/MotionEvent;I)V

    .line 1205
    invoke-direct {p0, p1, v4}, Lid/desk/launcher/MainActivity;->padEvent(Landroid/view/MotionEvent;I)V

    .line 1208
    .end local v3    # "i":I
    .end local v5    # "x":F
    .end local v6    # "y":F
    :cond_a
    :goto_4
    iput-boolean v1, p0, Lid/desk/launcher/MainActivity;->padDrag:Z

    .line 1209
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->nCurHide:Ljava/lang/Runnable;

    const-wide/16 v3, 0x5dc

    invoke-virtual {v1, v2, v3, v4}, Lid/desk/launcher/NotifAccess$CursorView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1211
    :goto_5
    return-void
.end method

.method private static desktopUA(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "ua"    # Ljava/lang/String;

    .line 981
    const-string v0, "120.0.0.0"

    .line 982
    .local v0, "ver":Ljava/lang/String;
    const-string v1, "Chrome/([\\d.]+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    if-nez p0, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    move-object v2, p0

    :goto_0
    invoke-virtual {v1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 983
    .local v1, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 984
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Safari/537.36"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private immersive()V
    .locals 2

    .line 1242
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1246
    return-void
.end method

.method private js(Ljava/lang/String;)V
    .locals 2
    .param p1, "code"    # Ljava/lang/String;

    .line 1554
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1555
    :cond_0
    :goto_0
    return-void
.end method

.method private l2dPage(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 24
    .param p1, "addr"    # Ljava/lang/String;

    .line 881
    const-string v0, "UTF-8"

    const/4 v1, 0x0

    .line 883
    .local v1, "c":Ljava/net/HttpURLConnection;
    :try_start_0
    new-instance v3, Ljava/net/URL;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move-object/from16 v4, p1

    :try_start_1
    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    move-object v1, v3

    .line 884
    const/16 v3, 0x1f40

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 885
    const/16 v3, 0x3a98

    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 886
    const-string v3, "Accept-Encoding"

    const-string v5, "identity"

    invoke-virtual {v1, v3, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 887
    const-string v3, "User-Agent"

    invoke-static/range {p0 .. p0}, Landroid/webkit/WebSettings;->getDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 888
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 889
    .local v3, "code":I
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v5

    .line 890
    .local v5, "ct":Ljava/lang/String;
    const/16 v6, 0xc8

    if-ne v3, v6, :cond_5

    if-eqz v5, :cond_0

    const-string v6, "text/html"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    move-object/from16 v14, p0

    move/from16 v16, v3

    goto/16 :goto_3

    .line 891
    :cond_0
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    .line 892
    .local v6, "in":Ljava/io/InputStream;
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 893
    .local v7, "bo":Ljava/io/ByteArrayOutputStream;
    const/16 v8, 0x2000

    new-array v8, v8, [B
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 895
    .local v8, "b":[B
    :goto_0
    :try_start_2
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move v10, v9

    .local v10, "n":I
    const/4 v11, 0x0

    if-lez v9, :cond_1

    :try_start_3
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v9

    const v12, 0x3d0900

    if-ge v9, v12, :cond_1

    invoke-virtual {v7, v8, v11, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .end local v10    # "n":I
    :catchall_0
    move-exception v0

    move-object/from16 v14, p0

    move/from16 v16, v3

    goto/16 :goto_2

    .restart local v10    # "n":I
    :cond_1
    :try_start_4
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 896
    invoke-virtual {v7, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 897
    .local v9, "html":Ljava/lang/String;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "<script>"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "ttssh.js"
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object/from16 v14, p0

    :try_start_5
    invoke-direct {v14, v13}, Lid/desk/launcher/MainActivity;->assetText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "</script>"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 898
    .local v12, "shim":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v13

    const-string v15, "<head"

    invoke-virtual {v13, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    .line 899
    .local v13, "i":I
    if-ltz v13, :cond_3

    const/16 v15, 0x3e

    invoke-virtual {v9, v15, v13}, Ljava/lang/String;->indexOf(II)I

    move-result v15

    .local v15, "j":I
    if-lez v15, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v3

    .end local v3    # "code":I
    .local v16, "code":I
    add-int/lit8 v3, v15, 0x1

    invoke-virtual {v9, v11, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, v15, 0x1

    invoke-virtual {v9, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    goto :goto_1

    .end local v16    # "code":I
    .restart local v3    # "code":I
    :cond_2
    move/from16 v16, v3

    .end local v3    # "code":I
    .restart local v16    # "code":I
    goto :goto_1

    .line 900
    .end local v15    # "j":I
    .end local v16    # "code":I
    .restart local v3    # "code":I
    :cond_3
    move/from16 v16, v3

    .end local v3    # "code":I
    .restart local v16    # "code":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    .line 901
    :goto_1
    new-instance v2, Landroid/webkit/WebResourceResponse;

    const-string v18, "text/html"

    const-string v19, "utf-8"

    const-string v21, "OK"

    new-instance v22, Ljava/util/HashMap;

    invoke-direct/range {v22 .. v22}, Ljava/util/HashMap;-><init>()V

    new-instance v3, Ljava/io/ByteArrayInputStream;

    .line 902
    invoke-virtual {v9, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const/16 v20, 0xc8

    move-object/from16 v17, v2

    move-object/from16 v23, v3

    invoke-direct/range {v17 .. v23}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 904
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 901
    :cond_4
    return-object v2

    .line 895
    .end local v9    # "html":Ljava/lang/String;
    .end local v10    # "n":I
    .end local v12    # "shim":Ljava/lang/String;
    .end local v13    # "i":I
    .end local v16    # "code":I
    .restart local v3    # "code":I
    :catchall_1
    move-exception v0

    move-object/from16 v14, p0

    move/from16 v16, v3

    .end local v3    # "code":I
    .restart local v16    # "code":I
    :goto_2
    :try_start_6
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .end local v1    # "c":Ljava/net/HttpURLConnection;
    .end local p1    # "addr":Ljava/lang/String;
    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 904
    .end local v5    # "ct":Ljava/lang/String;
    .end local v6    # "in":Ljava/io/InputStream;
    .end local v7    # "bo":Ljava/io/ByteArrayOutputStream;
    .end local v8    # "b":[B
    .end local v16    # "code":I
    .restart local v1    # "c":Ljava/net/HttpURLConnection;
    .restart local p1    # "addr":Ljava/lang/String;
    :catchall_2
    move-exception v0

    goto :goto_4

    .line 903
    :catch_0
    move-exception v0

    goto :goto_5

    .line 890
    .restart local v3    # "code":I
    .restart local v5    # "ct":Ljava/lang/String;
    :cond_5
    move-object/from16 v14, p0

    move/from16 v16, v3

    .line 904
    .end local v3    # "code":I
    .restart local v16    # "code":I
    :goto_3
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 890
    :cond_6
    const/4 v2, 0x0

    return-object v2

    .line 904
    .end local v5    # "ct":Ljava/lang/String;
    .end local v16    # "code":I
    :catchall_3
    move-exception v0

    move-object/from16 v14, p0

    goto :goto_4

    .line 903
    :catch_1
    move-exception v0

    move-object/from16 v14, p0

    goto :goto_5

    .line 904
    :catchall_4
    move-exception v0

    move-object/from16 v14, p0

    move-object/from16 v4, p1

    :goto_4
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    throw v0

    .line 903
    :catch_2
    move-exception v0

    move-object/from16 v14, p0

    move-object/from16 v4, p1

    .line 904
    .local v0, "e":Ljava/lang/Exception;
    :goto_5
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 903
    :cond_8
    const/4 v2, 0x0

    return-object v2
.end method

.method private netLog(Ljava/lang/String;Landroid/webkit/WebResourceRequest;)V
    .locals 8
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "r"    # Landroid/webkit/WebResourceRequest;

    .line 1005
    :try_start_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1006
    .local v0, "u":Ljava/lang/String;
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1007
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 1008
    .local v1, "now":J
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->netSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 1009
    .local v3, "prev":Ljava/lang/Long;
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v1, v4

    const-wide/16 v6, 0x5dc

    cmp-long v4, v4, v6

    if-gez v4, :cond_1

    return-void

    .line 1010
    :cond_1
    iget-object v4, p0, Lid/desk/launcher/MainActivity;->netSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v4

    const/16 v5, 0x190

    if-le v4, v5, :cond_2

    iget-object v4, p0, Lid/desk/launcher/MainActivity;->netSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 1011
    :cond_2
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v4

    .line 1012
    .local v4, "hd":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v4, :cond_4

    .line 1013
    iget-object v5, p0, Lid/desk/launcher/MainActivity;->netHeaders:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v5

    const/16 v6, 0x258

    if-le v5, v6, :cond_3

    iget-object v5, p0, Lid/desk/launcher/MainActivity;->netHeaders:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 1014
    :cond_3
    iget-object v5, p0, Lid/desk/launcher/MainActivity;->netHeaders:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\u0000"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1016
    :cond_4
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_5

    const-string v5, "GET"

    goto :goto_0

    :cond_5
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v5

    .line 1017
    .local v5, "method":Ljava/lang/String;
    :goto_0
    new-instance v6, Lid/desk/launcher/MainActivity$39;

    invoke-direct {v6, p0, p1, v5, v0}, Lid/desk/launcher/MainActivity$39;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v6}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "u":Ljava/lang/String;
    .end local v1    # "now":J
    .end local v3    # "prev":Ljava/lang/Long;
    .end local v4    # "hd":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v5    # "method":Ljava/lang/String;
    goto :goto_1

    .line 1020
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 1021
    return-void
.end method

.method private padEvent(Landroid/view/MotionEvent;I)V
    .locals 10
    .param p1, "ev"    # Landroid/view/MotionEvent;
    .param p2, "action"    # I

    .line 1220
    if-nez p1, :cond_0

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v0

    :goto_0
    move-wide v2, v0

    .line 1221
    .local v2, "dt":J
    if-nez p1, :cond_1

    move-wide v4, v2

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v0

    move-wide v4, v0

    .line 1222
    .local v4, "et":J
    :goto_1
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v7, v0, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    iget v8, v0, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    const/4 v9, 0x0

    move v6, p2

    invoke-static/range {v2 .. v9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 1224
    .local v0, "e":Landroid/view/MotionEvent;
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Lid/desk/launcher/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1225
    .local v1, "target":Landroid/view/View;
    if-nez v1, :cond_2

    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    move-object v1, v6

    .line 1226
    :cond_2
    invoke-virtual {v1, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1227
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "e":Landroid/view/MotionEvent;
    .end local v1    # "target":Landroid/view/View;
    .end local v2    # "dt":J
    .end local v4    # "et":J
    goto :goto_2

    .line 1228
    :catch_0
    move-exception v0

    :goto_2
    nop

    .line 1229
    return-void
.end method

.method private place(Landroid/view/View;ZFFFFFFFF)V
    .locals 12
    .param p1, "v"    # Landroid/view/View;
    .param p2, "on"    # Z
    .param p3, "x"    # F
    .param p4, "y"    # F
    .param p5, "w"    # F
    .param p6, "h"    # F
    .param p7, "cx"    # F
    .param p8, "cy"    # F
    .param p9, "cw"    # F
    .param p10, "ch"    # F

    .line 662
    move-object v0, p1

    if-eqz p2, :cond_6

    const/high16 v1, 0x40000000    # 2.0f

    cmpg-float v2, p5, v1

    if-ltz v2, :cond_6

    cmpg-float v1, p6, v1

    if-ltz v1, :cond_6

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p9, v1

    if-ltz v2, :cond_6

    cmpg-float v1, p10, v1

    if-gez v1, :cond_0

    goto/16 :goto_0

    .line 663
    :cond_0
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 664
    .local v1, "d":F
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 665
    .local v2, "lp":Landroid/widget/FrameLayout$LayoutParams;
    mul-float v3, p5, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .local v3, "nw":I
    mul-float v4, p6, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 666
    .local v4, "nh":I
    iget v5, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v5, v3, :cond_1

    iget v5, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-eq v5, v4, :cond_2

    :cond_1
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    invoke-virtual {p1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 667
    :cond_2
    mul-float v5, p3, v1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .local v5, "px":I
    mul-float v6, p4, v1

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 668
    .local v6, "py":I
    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v7

    int-to-float v8, v5

    cmpl-float v7, v7, v8

    if-eqz v7, :cond_3

    int-to-float v7, v5

    invoke-virtual {p1, v7}, Landroid/view/View;->setX(F)V

    .line 669
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v7

    int-to-float v8, v6

    cmpl-float v7, v7, v8

    if-eqz v7, :cond_4

    int-to-float v7, v6

    invoke-virtual {p1, v7}, Landroid/view/View;->setY(F)V

    .line 670
    :cond_4
    new-instance v7, Landroid/graphics/Rect;

    mul-float v8, p7, v1

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    mul-float v9, p8, v1

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-float v10, p7, p9

    mul-float/2addr v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    add-float v11, p8, p10

    mul-float/2addr v11, v1

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-direct {v7, v8, v9, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 671
    .local v7, "clip":Landroid/graphics/Rect;
    invoke-virtual {p1}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {p1, v7}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 672
    :cond_5
    const/4 v8, 0x0

    invoke-virtual {p1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 673
    return-void

    .line 662
    .end local v1    # "d":F
    .end local v2    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    .end local v3    # "nw":I
    .end local v4    # "nh":I
    .end local v5    # "px":I
    .end local v6    # "py":I
    .end local v7    # "clip":Landroid/graphics/Rect;
    :cond_6
    :goto_0
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private pushNotif(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 1544
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.onNotif&&onNotif("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method private requestStartupPermissions()V
    .locals 5

    .line 251
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lt v0, v1, :cond_0

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 253
    new-array v1, v3, [Ljava/lang/String;

    aput-object v0, v1, v2

    const/4 v0, 0x3

    invoke-virtual {p0, v1, v0}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 255
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 257
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v4, v1, v2

    aput-object v0, v1, v3

    invoke-virtual {p0, v1, v3}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 260
    :cond_1
    return-void
.end method

.method private showFirstRunSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z
    .locals 13
    .param p1, "box"    # Landroid/widget/FrameLayout;
    .param p2, "onDone"    # Ljava/lang/Runnable;

    .line 270
    const-string v0, "desk"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lid/desk/launcher/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 271
    .local v0, "sp":Landroid/content/SharedPreferences;
    const-string v2, "splash_done"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    return v1

    .line 272
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 274
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 275
    .local v2, "ov":Landroid/widget/FrameLayout;
    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 277
    new-instance v3, Lid/desk/launcher/MainActivity$15;

    invoke-direct {v3, p0, v2, p1, p2}, Lid/desk/launcher/MainActivity$15;-><init>(Lid/desk/launcher/MainActivity;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V

    .line 295
    .local v3, "dismiss":Ljava/lang/Runnable;
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    invoke-direct {p0, v2, v3}, Lid/desk/launcher/MainActivity;->startVideoSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 299
    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 302
    const-wide/16 v5, 0x3a98

    invoke-virtual {v2, v3, v5, v6}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 303
    return v4

    .line 305
    :cond_1
    invoke-virtual {p1, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 309
    new-instance v5, Lid/desk/launcher/MainActivity$16;

    invoke-direct {v5, p0, v2, v3}, Lid/desk/launcher/MainActivity$16;-><init>(Lid/desk/launcher/MainActivity;Landroid/widget/FrameLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 312
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 313
    .local v5, "img":Landroid/widget/ImageView;
    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 315
    :try_start_0
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    const-string v8, "splash.jpg"

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 316
    nop

    .line 317
    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 318
    const v1, 0x3f8a3d71    # 1.08f

    invoke-virtual {v5, v1}, Landroid/widget/ImageView;->setScaleX(F)V

    .line 319
    invoke-virtual {v5, v1}, Landroid/widget/ImageView;->setScaleY(F)V

    .line 320
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    :try_start_1
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    .line 325
    .local v1, "mp":Landroid/media/MediaPlayer;
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "whoosh.mp3"

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6

    move-object v12, v6

    .line 326
    .local v12, "afd":Landroid/content/res/AssetFileDescriptor;
    invoke-virtual {v12}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-virtual {v12}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v8

    invoke-virtual {v12}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v10

    move-object v6, v1

    invoke-virtual/range {v6 .. v11}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 327
    invoke-virtual {v12}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 328
    new-instance v6, Lid/desk/launcher/MainActivity$17;

    invoke-direct {v6, p0}, Lid/desk/launcher/MainActivity$17;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {v1, v6}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 331
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 332
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .end local v1    # "mp":Landroid/media/MediaPlayer;
    .end local v12    # "afd":Landroid/content/res/AssetFileDescriptor;
    goto :goto_0

    .line 333
    :catch_0
    move-exception v1

    :goto_0
    nop

    .line 335
    invoke-virtual {v5}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v6, 0xa28

    invoke-virtual {v1, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v6, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v6}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v6}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 336
    const-wide/16 v6, 0x157c

    invoke-virtual {v2, v3, v6, v7}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 337
    return v4

    .line 316
    :catch_1
    move-exception v4

    .local v4, "e":Ljava/lang/Exception;
    return v1
.end method

.method private splashStop()V
    .locals 2

    .line 343
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->splashMp:Landroid/media/MediaPlayer;

    .line 344
    .local v0, "m":Landroid/media/MediaPlayer;
    const/4 v1, 0x0

    iput-object v1, p0, Lid/desk/launcher/MainActivity;->splashMp:Landroid/media/MediaPlayer;

    .line 345
    if-nez v0, :cond_0

    return-void

    .line 346
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 347
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 348
    :goto_1
    return-void
.end method

.method private srKill()V
    .locals 1

    .line 1389
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->destroy()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    .line 1390
    :cond_0
    return-void
.end method

.method private srKillLater(Landroid/speech/SpeechRecognizer;)V
    .locals 2
    .param p1, "me"    # Landroid/speech/SpeechRecognizer;

    .line 1394
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lid/desk/launcher/MainActivity$54;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/MainActivity$54;-><init>(Lid/desk/launcher/MainActivity;Landroid/speech/SpeechRecognizer;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 1395
    return-void
.end method

.method private srStart()V
    .locals 5

    .line 1398
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->srKill()V

    .line 1399
    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    .line 1400
    .local v0, "me":Landroid/speech/SpeechRecognizer;
    iput-object v0, p0, Lid/desk/launcher/MainActivity;->sr:Landroid/speech/SpeechRecognizer;

    .line 1401
    new-instance v1, Lid/desk/launcher/MainActivity$55;

    invoke-direct {v1, p0, v0}, Lid/desk/launcher/MainActivity$55;-><init>(Lid/desk/launcher/MainActivity;Landroid/speech/SpeechRecognizer;)V

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    .line 1431
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1432
    .local v1, "i":Landroid/content/Intent;
    const-string v2, "android.speech.extra.LANGUAGE_MODEL"

    const-string v3, "free_form"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1433
    const-string v2, "android.speech.extra.LANGUAGE"

    iget-object v3, p0, Lid/desk/launcher/MainActivity;->srLang:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1434
    const-string v2, "android.speech.extra.LANGUAGE_PREFERENCE"

    iget-object v3, p0, Lid/desk/launcher/MainActivity;->srLang:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1435
    const-string v2, "calling_package"

    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1436
    const-string v2, "android.speech.extra.PARTIAL_RESULTS"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1437
    const-string v2, "android.speech.extra.MAX_RESULTS"

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1438
    const-string v2, "android.speech.extra.PREFER_OFFLINE"

    iget-boolean v3, p0, Lid/desk/launcher/MainActivity;->srOffline:Z

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1439
    const-string v2, "android.speech.extras.SPEECH_INPUT_COMPLETE_SILENCE_LENGTH_MILLIS"

    const-wide/16 v3, 0x578

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1440
    const-string v2, "android.speech.extras.SPEECH_INPUT_POSSIBLY_COMPLETE_SILENCE_LENGTH_MILLIS"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1441
    :try_start_0
    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "error"

    const-string v4, "-1"

    invoke-direct {p0, v3, v4}, Lid/desk/launcher/MainActivity;->voice(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->srKill()V

    .line 1442
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private startVideoSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z
    .locals 10
    .param p1, "ov"    # Landroid/widget/FrameLayout;
    .param p2, "dismiss"    # Ljava/lang/Runnable;

    .line 357
    :try_start_0
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "booting.mp4"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 358
    .local v4, "afd":Landroid/content/res/AssetFileDescriptor;
    new-instance v0, Landroid/view/TextureView;

    invoke-direct {v0, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 359
    .local v0, "tv":Landroid/view/TextureView;
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x1

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 360
    .local v1, "lp":Landroid/widget/FrameLayout$LayoutParams;
    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    new-instance v9, Lid/desk/launcher/MainActivity$18;

    move-object v2, v9

    move-object v3, p0

    move-object v5, p1

    move-object v6, v1

    move-object v7, v0

    move-object v8, p2

    invoke-direct/range {v2 .. v8}, Lid/desk/launcher/MainActivity$18;-><init>(Lid/desk/launcher/MainActivity;Landroid/content/res/AssetFileDescriptor;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/TextureView;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v9}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 407
    const/4 v2, 0x1

    return v2

    .line 357
    .end local v0    # "tv":Landroid/view/TextureView;
    .end local v1    # "lp":Landroid/widget/FrameLayout$LayoutParams;
    .end local v4    # "afd":Landroid/content/res/AssetFileDescriptor;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return v1
.end method

.method private voice(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "data"    # Ljava/lang/String;

    .line 1445
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.onVoice&&onVoice("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1446
    return-void
.end method

.method private webWinDrop(Ljava/lang/String;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/String;

    .line 1134
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->webWins:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    .line 1135
    .local v0, "v":Landroid/webkit/WebView;
    if-nez v0, :cond_0

    return-void

    .line 1136
    :cond_0
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 1137
    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1138
    :cond_1
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 1139
    return-void
.end method


# virtual methods
.method askCam()V
    .locals 3

    .line 855
    const-string v0, "android.permission.CAMERA"

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 856
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v0, 0xa

    invoke-virtual {p0, v1, v0}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 857
    :cond_0
    return-void
.end method

.method askPerms([Ljava/lang/String;I)V
    .locals 1
    .param p1, "p"    # [Ljava/lang/String;
    .param p2, "code"    # I

    .line 1312
    new-instance v0, Lid/desk/launcher/MainActivity$48;

    invoke-direct {v0, p0, p1, p2}, Lid/desk/launcher/MainActivity$48;-><init>(Lid/desk/launcher/MainActivity;[Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1313
    return-void
.end method

.method askRecord(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 1
    .param p1, "orient"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "stop"    # Ljava/lang/String;
    .param p4, "shake"    # I
    .param p5, "audio"    # Ljava/lang/String;

    .line 1348
    if-nez p1, :cond_0

    const-string v0, "auto"

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recOrient:Ljava/lang/String;

    .line 1349
    if-nez p2, :cond_1

    const-string v0, ""

    goto :goto_1

    :cond_1
    move-object v0, p2

    :goto_1
    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recPath:Ljava/lang/String;

    .line 1350
    if-nez p3, :cond_2

    const-string v0, "button"

    goto :goto_2

    :cond_2
    move-object v0, p3

    :goto_2
    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recStop:Ljava/lang/String;

    .line 1351
    iput p4, p0, Lid/desk/launcher/MainActivity;->recShake:I

    .line 1352
    if-nez p5, :cond_3

    const-string v0, "none"

    goto :goto_3

    :cond_3
    move-object v0, p5

    :goto_3
    iput-object v0, p0, Lid/desk/launcher/MainActivity;->recAudio:Ljava/lang/String;

    .line 1353
    new-instance v0, Lid/desk/launcher/MainActivity$51;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$51;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1359
    return-void
.end method

.method callWatch()V
    .locals 3

    .line 1319
    const-string v0, "android.permission.READ_PHONE_STATE"

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1320
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->callL:Landroid/telephony/PhoneStateListener;

    if-eqz v0, :cond_1

    return-void

    .line 1322
    :cond_1
    :try_start_0
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 1323
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    new-instance v1, Lid/desk/launcher/MainActivity$49;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$49;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v1, p0, Lid/desk/launcher/MainActivity;->callL:Landroid/telephony/PhoneStateListener;

    .line 1332
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->callL:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1333
    .end local v0    # "tm":Landroid/telephony/TelephonyManager;
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    iput-object v1, p0, Lid/desk/launcher/MainActivity;->callL:Landroid/telephony/PhoneStateListener;

    .line 1334
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method camClose(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 807
    new-instance v0, Lid/desk/launcher/MainActivity$29;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$29;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 815
    return-void
.end method

.method camFlip(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 752
    new-instance v0, Lid/desk/launcher/MainActivity$27;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$27;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 760
    return-void
.end method

.method camOpen(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 679
    new-instance v0, Lid/desk/launcher/MainActivity$24;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$24;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 689
    return-void
.end method

.method camShot(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 763
    new-instance v0, Lid/desk/launcher/MainActivity$28;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$28;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 804
    return-void
.end method

.method checkUpdate()V
    .locals 1

    .line 1498
    new-instance v0, Lid/desk/launcher/MainActivity$57;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$57;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1499
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .line 1142
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->nCurOn:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    if-eqz v0, :cond_1

    sget v0, Lid/desk/launcher/NotifAccess;->trackState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 1143
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->curPad:Z

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->curTouchPad(Landroid/view/MotionEvent;)V

    return v1

    .line 1144
    :cond_0
    invoke-direct {p0, p1}, Lid/desk/launcher/MainActivity;->curTouch(Landroid/view/MotionEvent;)V

    .line 1146
    :cond_1
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method micAsk()V
    .locals 1

    .line 1270
    new-instance v0, Lid/desk/launcher/MainActivity$47;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$47;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1276
    return-void
.end method

.method micAvailable()Z
    .locals 1

    .line 1267
    invoke-static {p0}, Landroid/speech/SpeechRecognizer;->isRecognitionAvailable(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method micGranted()Z
    .locals 1

    .line 1264
    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method micListen(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "lang"    # Ljava/lang/String;
    .param p2, "offline"    # Z

    .line 1373
    new-instance v0, Lid/desk/launcher/MainActivity$52;

    invoke-direct {v0, p0, p1, p2}, Lid/desk/launcher/MainActivity$52;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Z)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1382
    return-void
.end method

.method micStop()V
    .locals 1

    .line 1385
    new-instance v0, Lid/desk/launcher/MainActivity$53;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$53;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1386
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 9
    .param p1, "req"    # I
    .param p2, "res"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .line 1362
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1363
    const/16 v0, 0xd

    if-ne p1, v0, :cond_1

    .line 1364
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    .line 1365
    iget-object v4, p0, Lid/desk/launcher/MainActivity;->recOrient:Ljava/lang/String;

    iget-object v5, p0, Lid/desk/launcher/MainActivity;->recPath:Ljava/lang/String;

    iget-object v6, p0, Lid/desk/launcher/MainActivity;->recStop:Ljava/lang/String;

    iget v7, p0, Lid/desk/launcher/MainActivity;->recShake:I

    iget-object v8, p0, Lid/desk/launcher/MainActivity;->recAudio:Ljava/lang/String;

    move-object v1, p0

    move v2, p2

    move-object v3, p3

    invoke-static/range {v1 .. v8}, Lid/desk/launcher/ScreenRec;->start(Landroid/content/Context;ILandroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 1366
    const-string v0, "window.onRecStart&&onRecStart()"

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    goto :goto_0

    .line 1367
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.onRecDone&&onRecDone("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1369
    :cond_1
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 1551
    const-string v0, "window.onBackKey&&onBackKey()"

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "b"    # Landroid/os/Bundle;

    .line 140
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 141
    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->enforce(Landroid/app/Activity;)V

    .line 142
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x1

    if-lt v0, v1, :cond_0

    .line 143
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 146
    :cond_0
    new-instance v0, Lid/desk/launcher/MainActivity$8;

    invoke-direct {v0, p0, p0}, Lid/desk/launcher/MainActivity$8;-><init>(Lid/desk/launcher/MainActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    .line 159
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lid/desk/launcher/MainActivity$9;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$9;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 171
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lid/desk/launcher/MainActivity$10;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$10;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 183
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 184
    .local v0, "s":Landroid/webkit/WebSettings;
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 185
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 186
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 187
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 188
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 189
    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 190
    new-instance v2, Lid/desk/launcher/Bridge;

    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-direct {v2, p0, v3}, Lid/desk/launcher/Bridge;-><init>(Lid/desk/launcher/MainActivity;Landroid/webkit/WebView;)V

    iput-object v2, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    .line 191
    invoke-static {p0}, Lid/desk/launcher/Sfx;->init(Landroid/content/Context;)V

    .line 192
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 193
    .local v2, "pf":Landroid/content/IntentFilter;
    const-string v3, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 194
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->plugRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v2}, Lid/desk/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 195
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    iget-object v4, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    const-string v5, "Native"

    invoke-virtual {v3, v4, v5}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v4, Lid/desk/launcher/MainActivity$11;

    invoke-direct {v4, p0}, Lid/desk/launcher/MainActivity$11;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 215
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v3, v1}, Landroid/webkit/WebView;->setLongClickable(Z)V

    .line 216
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v4, Lid/desk/launcher/MainActivity$12;

    invoke-direct {v4, p0}, Lid/desk/launcher/MainActivity$12;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 219
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v3, v1}, Landroid/webkit/WebView;->setHapticFeedbackEnabled(Z)V

    .line 220
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    .line 221
    new-instance v3, Lid/desk/launcher/WallPlayer;

    invoke-direct {v3, p0}, Lid/desk/launcher/WallPlayer;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    .line 222
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    new-instance v4, Lid/desk/launcher/MainActivity$13;

    invoke-direct {v4, p0}, Lid/desk/launcher/MainActivity$13;-><init>(Lid/desk/launcher/MainActivity;)V

    iput-object v4, v3, Lid/desk/launcher/WallPlayer;->onFail:Ljava/lang/Runnable;

    .line 223
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v3, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 225
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 226
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v3, Lid/desk/launcher/NotifAccess$CursorView;

    invoke-direct {v3, p0}, Lid/desk/launcher/NotifAccess$CursorView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    .line 228
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lid/desk/launcher/NotifAccess$CursorView;->setAlpha(F)V

    .line 229
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lid/desk/launcher/MainActivity;->nCur:Lid/desk/launcher/NotifAccess$CursorView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v3}, Lid/desk/launcher/MainActivity;->setContentView(Landroid/view/View;)V

    .line 231
    new-instance v3, Lid/desk/launcher/Term;

    iget-object v4, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    invoke-direct {v3, p0, v4}, Lid/desk/launcher/Term;-><init>(Landroid/content/Context;Landroid/webkit/WebView;)V

    iput-object v3, p0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    .line 232
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->web:Landroid/webkit/WebView;

    const-string v4, "https://desk.local/index.html"

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 234
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->screenOffRx:Landroid/content/BroadcastReceiver;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.SCREEN_OFF"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3, v4}, Lid/desk/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 235
    iget-object v3, p0, Lid/desk/launcher/MainActivity;->recRx:Landroid/content/BroadcastReceiver;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "id.desk.launcher.REC_DONE"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3, v4}, Lid/desk/launcher/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 236
    invoke-static {p0}, Lid/desk/launcher/ChargeGuard;->sync(Landroid/content/Context;)V

    .line 237
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 238
    const-string v4, "screen_brightness"

    invoke-static {v4}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget-object v5, p0, Lid/desk/launcher/MainActivity;->brightObs:Landroid/database/ContentObserver;

    .line 237
    invoke-virtual {v3, v4, v1, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 243
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->box:Landroid/widget/FrameLayout;

    new-instance v3, Lid/desk/launcher/MainActivity$14;

    invoke-direct {v3, p0}, Lid/desk/launcher/MainActivity$14;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-direct {p0, v1, v3}, Lid/desk/launcher/MainActivity;->showFirstRunSplash(Landroid/widget/FrameLayout;Ljava/lang/Runnable;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 246
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->requestStartupPermissions()V

    .line 248
    :cond_1
    return-void
.end method

.method protected onDestroy()V
    .locals 4

    .line 1449
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->srKill()V

    .line 1450
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    invoke-virtual {v0}, Lid/desk/launcher/Bridge;->vizStop()V

    .line 1451
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->term:Lid/desk/launcher/Term;

    invoke-virtual {v0}, Lid/desk/launcher/Term;->stop()V

    .line 1452
    :cond_1
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    invoke-virtual {v0}, Lid/desk/launcher/Bridge;->ctlStop()V

    .line 1453
    :cond_2
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lid/desk/launcher/WallPlayer;->show(Ljava/lang/String;)V

    .line 1454
    :cond_3
    const v0, 0x7fffffff

    iput v0, p0, Lid/desk/launcher/MainActivity;->wallSeq:I

    .line 1455
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->screenOffRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1456
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->plugRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1457
    :goto_0
    :try_start_1
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->recRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 1458
    :goto_1
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->callL:Landroid/telephony/PhoneStateListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 1459
    :try_start_2
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->callL:Landroid/telephony/PhoneStateListener;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 1460
    :goto_2
    iput-object v1, p0, Lid/desk/launcher/MainActivity;->callL:Landroid/telephony/PhoneStateListener;

    .line 1462
    :cond_4
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->brightObs:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 1463
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lid/desk/launcher/MainActivity;->webWins:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .local v2, "id":Ljava/lang/String;
    invoke-direct {p0, v2}, Lid/desk/launcher/MainActivity;->webWinDrop(Ljava/lang/String;)V

    .end local v2    # "id":Ljava/lang/String;
    goto :goto_3

    .line 1464
    :cond_5
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camCloseAll()V

    .line 1465
    :try_start_3
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    iget-object v0, p0, Lid/desk/launcher/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    iput-object v1, p0, Lid/desk/launcher/MainActivity;->tts:Landroid/speech/tts/TextToSpeech;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :catch_3
    move-exception v0

    .line 1466
    :cond_6
    :goto_4
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 1467
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2
    .param p1, "i"    # Landroid/content/Intent;

    .line 1547
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 1548
    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "window.onHomeKey&&onHomeKey()"

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1549
    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1536
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->resumed:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lid/desk/launcher/MainActivity;->pausedAt:J

    .line 1537
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->updH:Landroid/os/Handler;

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->updLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1538
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->srKill()V

    .line 1539
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camStop()V

    .line 1540
    const/4 v0, 0x0

    sput-object v0, Lid/desk/launcher/NotifAccess;->sink:Lid/desk/launcher/NotifAccess$Sink;

    .line 1541
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 1542
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 8
    .param p1, "code"    # I
    .param p2, "perms"    # [Ljava/lang/String;
    .param p3, "res"    # [I

    .line 1279
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 1280
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-static {p0}, Lid/desk/launcher/Backup;->storageAccess(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lid/desk/launcher/Backup;->ensureDir()Z

    .line 1281
    :cond_0
    const/4 v1, 0x7

    const-string v2, ")"

    const/4 v3, 0x0

    if-ne p1, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "window.onMicPerm&&onMicPerm("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v4, p3

    if-lez v4, :cond_1

    aget v4, p3, v3

    if-nez v4, :cond_1

    move v4, v0

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1282
    :cond_2
    const/16 v1, 0xb

    if-ne p1, v1, :cond_6

    .line 1283
    array-length v1, p3

    if-lez v1, :cond_3

    move v1, v0

    goto :goto_1

    :cond_3
    move v1, v3

    .line 1284
    .local v1, "ok":Z
    :goto_1
    array-length v4, p3

    move v5, v3

    :goto_2
    if-ge v5, v4, :cond_5

    aget v6, p3, v5

    .local v6, "x":I
    if-eqz v6, :cond_4

    const/4 v1, 0x0

    .end local v6    # "x":I
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1285
    :cond_5
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->callWatch()V

    .line 1286
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "window.onPhonePerm&&onPhonePerm("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1288
    .end local v1    # "ok":Z
    :cond_6
    const/16 v1, 0xc

    if-ne p1, v1, :cond_a

    .line 1289
    array-length v1, p3

    if-lez v1, :cond_7

    move v1, v0

    goto :goto_3

    :cond_7
    move v1, v3

    .line 1290
    .restart local v1    # "ok":Z
    :goto_3
    array-length v4, p3

    move v5, v3

    :goto_4
    if-ge v5, v4, :cond_9

    aget v6, p3, v5

    .restart local v6    # "x":I
    if-eqz v6, :cond_8

    const/4 v1, 0x0

    .end local v6    # "x":I
    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 1291
    :cond_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "window.onSmsPerm&&onSmsPerm("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1293
    .end local v1    # "ok":Z
    :cond_a
    const/16 v1, 0x9

    const/4 v4, 0x0

    if-ne p1, v1, :cond_d

    .line 1294
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->camPending:Ljava/lang/String;

    .line 1295
    .local v1, "id":Ljava/lang/String;
    iput-object v4, p0, Lid/desk/launcher/MainActivity;->camPending:Ljava/lang/String;

    .line 1296
    array-length v5, p3

    if-lez v5, :cond_b

    aget v5, p3, v3

    if-nez v5, :cond_b

    move v5, v0

    goto :goto_5

    :cond_b
    move v5, v3

    .line 1297
    .local v5, "ok":Z
    :goto_5
    if-eqz v5, :cond_c

    if-eqz v1, :cond_c

    invoke-direct {p0, v1}, Lid/desk/launcher/MainActivity;->camView(Ljava/lang/String;)V

    .line 1298
    :cond_c
    if-eqz v1, :cond_d

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "window.onCamPerm&&onCamPerm("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1300
    .end local v1    # "id":Ljava/lang/String;
    .end local v5    # "ok":Z
    :cond_d
    const/16 v1, 0xa

    if-ne p1, v1, :cond_13

    .line 1301
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->pendReq:Landroid/webkit/PermissionRequest;

    .line 1302
    .local v1, "r":Landroid/webkit/PermissionRequest;
    iput-object v4, p0, Lid/desk/launcher/MainActivity;->pendReq:Landroid/webkit/PermissionRequest;

    .line 1303
    if-nez v1, :cond_e

    return-void

    .line 1304
    :cond_e
    array-length v2, p3

    if-lez v2, :cond_f

    goto :goto_6

    :cond_f
    move v0, v3

    .line 1305
    .local v0, "ok":Z
    :goto_6
    array-length v2, p3

    :goto_7
    if-ge v3, v2, :cond_11

    aget v4, p3, v3

    .local v4, "x":I
    if-eqz v4, :cond_10

    const/4 v0, 0x0

    .end local v4    # "x":I
    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 1306
    :cond_11
    if-eqz v0, :cond_12

    invoke-virtual {v1}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_8

    :cond_12
    invoke-virtual {v1}, Landroid/webkit/PermissionRequest;->deny()V

    .line 1308
    .end local v0    # "ok":Z
    .end local v1    # "r":Landroid/webkit/PermissionRequest;
    :cond_13
    :goto_8
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 1470
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 1471
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->resumed:Z

    .line 1472
    iget-boolean v0, p0, Lid/desk/launcher/MainActivity;->camShown:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->camStart()V

    .line 1474
    :cond_0
    invoke-static {p0}, Lid/desk/launcher/Backup;->storageAccess(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lid/desk/launcher/Backup;->ensureDir()Z

    .line 1475
    :cond_1
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->callWatch()V

    .line 1476
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->immersive()V

    .line 1477
    const-string v0, ""

    sput-object v0, Lid/desk/launcher/NotifAccess;->lastFg:Ljava/lang/String;

    .line 1478
    new-instance v1, Lid/desk/launcher/MainActivity$56;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$56;-><init>(Lid/desk/launcher/MainActivity;)V

    sput-object v1, Lid/desk/launcher/NotifAccess;->sink:Lid/desk/launcher/NotifAccess$Sink;

    .line 1489
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.onFg&&onFg("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1490
    invoke-static {}, Lid/desk/launcher/NotifAccess;->drain()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .local v1, "j":Ljava/lang/String;
    invoke-direct {p0, v1}, Lid/desk/launcher/MainActivity;->pushNotif(Ljava/lang/String;)V

    .end local v1    # "j":Ljava/lang/String;
    goto :goto_0

    .line 1491
    :cond_2
    const-string v0, "window.onResumeApp&&onResumeApp()"

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1492
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->updH:Landroid/os/Handler;

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->updLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1493
    iget-object v0, p0, Lid/desk/launcher/MainActivity;->updH:Landroid/os/Handler;

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->updLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1494
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 1520
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 1521
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->shown:Z

    .line 1522
    iget-boolean v1, p0, Lid/desk/launcher/MainActivity;->needReload:Z

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->needReload:Z

    invoke-virtual {p0}, Lid/desk/launcher/MainActivity;->recreate()V

    return-void

    .line 1523
    :cond_0
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    invoke-virtual {v1, v0}, Lid/desk/launcher/WallPlayer;->setShown(Z)V

    .line 1524
    :cond_1
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 1529
    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/MainActivity;->shown:Z

    .line 1530
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->bridge:Lid/desk/launcher/Bridge;

    invoke-virtual {v1}, Lid/desk/launcher/Bridge;->vizStop()V

    .line 1531
    :cond_0
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lid/desk/launcher/MainActivity;->wall:Lid/desk/launcher/WallPlayer;

    invoke-virtual {v1, v0}, Lid/desk/launcher/WallPlayer;->setShown(Z)V

    .line 1532
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 1533
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1
    .param p1, "f"    # Z

    .line 1249
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 1250
    if-eqz p1, :cond_0

    .line 1251
    invoke-direct {p0}, Lid/desk/launcher/MainActivity;->immersive()V

    .line 1252
    const-string v0, "window.onFocusApp&&onFocusApp()"

    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1254
    :cond_0
    return-void
.end method

.method pushUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "notes"    # Ljava/lang/String;
    .param p3, "apk"    # Ljava/lang/String;

    .line 1503
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.onUpdate&&onUpdate("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p3}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1504
    .local v0, "code":Ljava/lang/String;
    invoke-direct {p0, v0}, Lid/desk/launcher/MainActivity;->js(Ljava/lang/String;)V

    .line 1508
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lid/desk/launcher/MainActivity$58;

    invoke-direct {v2, p0, v0}, Lid/desk/launcher/MainActivity$58;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    const-wide/16 v3, 0x9c4

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1511
    return-void
.end method

.method replayBoot()V
    .locals 1

    .line 416
    new-instance v0, Lid/desk/launcher/MainActivity$19;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$19;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 440
    return-void
.end method

.method setNativeCursor(ZFZ)V
    .locals 1
    .param p1, "on"    # Z
    .param p2, "k"    # F
    .param p3, "pad"    # Z

    .line 444
    new-instance v0, Lid/desk/launcher/MainActivity$20;

    invoke-direct {v0, p0, p1, p3, p2}, Lid/desk/launcher/MainActivity$20;-><init>(Lid/desk/launcher/MainActivity;ZZF)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 450
    return-void
.end method

.method setWall(Ljava/lang/String;I)V
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "seq"    # I

    .line 86
    new-instance v0, Lid/desk/launcher/MainActivity$3;

    invoke-direct {v0, p0, p2, p1}, Lid/desk/launcher/MainActivity$3;-><init>(Lid/desk/launcher/MainActivity;ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 93
    return-void
.end method

.method speak(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "lang"    # Ljava/lang/String;

    .line 831
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 832
    :cond_0
    new-instance v0, Lid/desk/launcher/MainActivity$30;

    invoke-direct {v0, p0, p2, p1}, Lid/desk/launcher/MainActivity$30;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 852
    return-void

    .line 831
    :cond_1
    :goto_0
    return-void
.end method

.method speakStop()V
    .locals 1

    .line 860
    new-instance v0, Lid/desk/launcher/MainActivity$31;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$31;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 861
    return-void
.end method

.method termIme(Z)V
    .locals 1
    .param p1, "on"    # Z

    .line 64
    new-instance v0, Lid/desk/launcher/MainActivity$2;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$2;-><init>(Lid/desk/launcher/MainActivity;Z)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 81
    return-void
.end method

.method termKeyboard(Z)V
    .locals 1
    .param p1, "on"    # Z

    .line 48
    new-instance v0, Lid/desk/launcher/MainActivity$1;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$1;-><init>(Lid/desk/launcher/MainActivity;Z)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 57
    return-void
.end method

.method webWinBack(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 909
    new-instance v0, Lid/desk/launcher/MainActivity$32;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$32;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 916
    return-void
.end method

.method webWinClear()V
    .locals 1

    .line 989
    new-instance v0, Lid/desk/launcher/MainActivity$38;

    invoke-direct {v0, p0}, Lid/desk/launcher/MainActivity$38;-><init>(Lid/desk/launcher/MainActivity;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 998
    return-void
.end method

.method webWinClose(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 919
    new-instance v0, Lid/desk/launcher/MainActivity$33;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$33;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 920
    return-void
.end method

.method webWinConf(Ljava/lang/String;ZZZ)V
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "desktop"    # Z
    .param p3, "images"    # Z
    .param p4, "jsOn"    # Z

    .line 965
    new-instance v6, Lid/desk/launcher/MainActivity$37;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lid/desk/launcher/MainActivity$37;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;ZZZ)V

    invoke-virtual {p0, v6}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 978
    return-void
.end method

.method webWinDom(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 1057
    new-instance v0, Lid/desk/launcher/MainActivity$42;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$42;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1073
    return-void
.end method

.method webWinEval(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "code"    # Ljava/lang/String;

    .line 948
    new-instance v0, Lid/desk/launcher/MainActivity$36;

    invoke-direct {v0, p0, p1, p2}, Lid/desk/launcher/MainActivity$36;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 961
    return-void
.end method

.method webWinFileDrop(Ljava/lang/String;Lorg/json/JSONArray;FF)V
    .locals 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "paths"    # Lorg/json/JSONArray;
    .param p3, "x"    # F
    .param p4, "y"    # F

    .line 593
    new-instance v6, Lid/desk/launcher/MainActivity$22;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lid/desk/launcher/MainActivity$22;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;FF)V

    invoke-virtual {p0, v6}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 638
    return-void
.end method

.method webWinLoad(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;

    .line 937
    new-instance v0, Lid/desk/launcher/MainActivity$35;

    invoke-direct {v0, p0, p1, p2}, Lid/desk/launcher/MainActivity$35;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 944
    return-void
.end method

.method webWinNav(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "what"    # Ljava/lang/String;

    .line 924
    new-instance v0, Lid/desk/launcher/MainActivity$34;

    invoke-direct {v0, p0, p1, p2}, Lid/desk/launcher/MainActivity$34;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 934
    return-void
.end method

.method webWinNetHeaders(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;

    .line 1026
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1027
    .local v0, "o":Lorg/json/JSONObject;
    iget-object v1, p0, Lid/desk/launcher/MainActivity;->netHeaders:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u0000"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 1028
    .local v1, "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .local v3, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1029
    .end local v3    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1030
    .local v2, "json":Ljava/lang/String;
    new-instance v3, Lid/desk/launcher/MainActivity$40;

    invoke-direct {v3, p0, p1, p2, v2}, Lid/desk/launcher/MainActivity$40;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "o":Lorg/json/JSONObject;
    .end local v1    # "h":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v2    # "json":Ljava/lang/String;
    goto :goto_1

    .line 1033
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 1034
    return-void
.end method

.method webWinOpen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;

    .line 458
    const/4 v4, 0x1

    const/4 v5, 0x1

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lid/desk/launcher/MainActivity;->webWinOpen(Ljava/lang/String;Ljava/lang/String;ZZZ)V

    .line 459
    return-void
.end method

.method webWinOpen(Ljava/lang/String;Ljava/lang/String;ZZZ)V
    .locals 8
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "desktop"    # Z
    .param p4, "images"    # Z
    .param p5, "jsOn"    # Z

    .line 462
    new-instance v7, Lid/desk/launcher/MainActivity$21;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p5

    move v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lid/desk/launcher/MainActivity$21;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;ZZZ)V

    invoke-virtual {p0, v7}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 588
    return-void
.end method

.method webWinPerf(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 1038
    new-instance v0, Lid/desk/launcher/MainActivity$41;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$41;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1053
    return-void
.end method

.method webWinRect(Ljava/lang/String;ZFFFFFFFF)V
    .locals 13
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

    .line 643
    new-instance v12, Lid/desk/launcher/MainActivity$23;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Lid/desk/launcher/MainActivity$23;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;ZFFFFFFFF)V

    move-object v0, p0

    invoke-virtual {p0, v12}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 658
    return-void
.end method

.method webWinSel(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "path"    # Ljava/lang/String;

    .line 1077
    new-instance v0, Lid/desk/launcher/MainActivity$43;

    invoke-direct {v0, p0, p1, p2}, Lid/desk/launcher/MainActivity$43;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1094
    return-void
.end method

.method webWinSource(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 1098
    new-instance v0, Lid/desk/launcher/MainActivity$44;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$44;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1107
    return-void
.end method

.method webWinStorage(Ljava/lang/String;)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 1111
    new-instance v0, Lid/desk/launcher/MainActivity$45;

    invoke-direct {v0, p0, p1}, Lid/desk/launcher/MainActivity$45;-><init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1131
    return-void
.end method
