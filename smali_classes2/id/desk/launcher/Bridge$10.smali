.class Lid/desk/launcher/Bridge$10;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Bridge;

.field final synthetic val$k:Ljava/lang/String;

.field final synthetic val$tok:Landroid/media/session/MediaSession$Token;


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge;Landroid/media/session/MediaSession$Token;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Bridge;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 694
    iput-object p1, p0, Lid/desk/launcher/Bridge$10;->this$0:Lid/desk/launcher/Bridge;

    iput-object p2, p0, Lid/desk/launcher/Bridge$10;->val$tok:Landroid/media/session/MediaSession$Token;

    iput-object p3, p0, Lid/desk/launcher/Bridge$10;->val$k:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 696
    const/4 v0, 0x0

    .line 698
    .local v0, "mc":Landroid/media/session/MediaController;
    :try_start_0
    new-instance v1, Landroid/media/session/MediaController;

    iget-object v2, p0, Lid/desk/launcher/Bridge$10;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v2}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v2

    iget-object v3, p0, Lid/desk/launcher/Bridge$10;->val$tok:Landroid/media/session/MediaSession$Token;

    invoke-direct {v1, v2, v3}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    move-object v0, v1

    .line 699
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v1

    .line 700
    .local v1, "tc":Landroid/media/session/MediaController$TransportControls;
    const-string v2, "next"

    iget-object v3, p0, Lid/desk/launcher/Bridge$10;->val$k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_0

    .line 701
    :cond_0
    const-string v2, "prev"

    iget-object v3, p0, Lid/desk/launcher/Bridge$10;->val$k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_0

    .line 702
    :cond_1
    const-string v2, "play"

    iget-object v3, p0, Lid/desk/launcher/Bridge$10;->val$k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_0

    .line 703
    :cond_2
    const-string v2, "pause"

    iget-object v3, p0, Lid/desk/launcher/Bridge$10;->val$k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_0

    .line 704
    :cond_3
    const-string v2, "stop"

    iget-object v3, p0, Lid/desk/launcher/Bridge$10;->val$k:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->stop()V

    goto :goto_0

    .line 706
    :cond_4
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v2

    .line 707
    .local v2, "st":Landroid/media/session/PlaybackState;
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_5

    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_0

    .line 708
    :cond_5
    invoke-virtual {v1}, Landroid/media/session/MediaController$TransportControls;->play()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 712
    .end local v1    # "tc":Landroid/media/session/MediaController$TransportControls;
    .end local v2    # "st":Landroid/media/session/PlaybackState;
    :goto_0
    goto :goto_1

    .line 710
    :catch_0
    move-exception v1

    .line 711
    .local v1, "e":Ljava/lang/Exception;
    const/4 v2, 0x0

    sput-object v2, Lid/desk/launcher/NotifAccess;->mediaToken:Landroid/media/session/MediaSession$Token;

    .line 713
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method
