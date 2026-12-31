.class final Lid/desk/launcher/NotifAccess$MediaSnap;
.super Ljava/lang/Object;
.source "NotifAccess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/NotifAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MediaSnap"
.end annotation


# instance fields
.field volatile album:Ljava/lang/String;

.field volatile art:Ljava/lang/String;

.field volatile artist:Ljava/lang/String;

.field volatile pkg:Ljava/lang/String;

.field volatile t:J

.field volatile title:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 355
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 356
    const-string v0, ""

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->title:Ljava/lang/String;

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->artist:Ljava/lang/String;

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->album:Ljava/lang/String;

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->art:Ljava/lang/String;

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->pkg:Ljava/lang/String;

    .line 357
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->t:J

    return-void
.end method


# virtual methods
.method fresh()Z
    .locals 4

    .line 366
    iget-wide v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->t:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->t:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x1b7740

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method declared-synchronized set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "artist"    # Ljava/lang/String;
    .param p4, "album"    # Ljava/lang/String;
    .param p5, "art"    # Ljava/lang/String;

    monitor-enter p0

    .line 359
    if-nez p1, :cond_0

    :try_start_0
    const-string v0, ""

    goto :goto_0

    .line 358
    .end local p0    # "this":Lid/desk/launcher/NotifAccess$MediaSnap;
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "title":Ljava/lang/String;
    .end local p3    # "artist":Ljava/lang/String;
    .end local p4    # "album":Ljava/lang/String;
    .end local p5    # "art":Ljava/lang/String;
    :catchall_0
    move-exception p1

    goto :goto_4

    .line 359
    .restart local p1    # "pkg":Ljava/lang/String;
    .restart local p2    # "title":Ljava/lang/String;
    .restart local p3    # "artist":Ljava/lang/String;
    .restart local p4    # "album":Ljava/lang/String;
    .restart local p5    # "art":Ljava/lang/String;
    :cond_0
    move-object v0, p1

    :goto_0
    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->pkg:Ljava/lang/String;

    .line 360
    if-nez p2, :cond_1

    const-string v0, ""

    goto :goto_1

    :cond_1
    move-object v0, p2

    :goto_1
    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->title:Ljava/lang/String;

    .line 361
    if-nez p3, :cond_2

    const-string v0, ""

    goto :goto_2

    :cond_2
    move-object v0, p3

    :goto_2
    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->artist:Ljava/lang/String;

    .line 362
    if-nez p4, :cond_3

    const-string v0, ""

    goto :goto_3

    :cond_3
    move-object v0, p4

    :goto_3
    iput-object v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->album:Ljava/lang/String;

    .line 363
    if-eqz p5, :cond_4

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iput-object p5, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->art:Ljava/lang/String;

    .line 364
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lid/desk/launcher/NotifAccess$MediaSnap;->t:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 365
    monitor-exit p0

    return-void

    .line 358
    .end local p1    # "pkg":Ljava/lang/String;
    .end local p2    # "title":Ljava/lang/String;
    .end local p3    # "artist":Ljava/lang/String;
    .end local p4    # "album":Ljava/lang/String;
    .end local p5    # "art":Ljava/lang/String;
    :goto_4
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
