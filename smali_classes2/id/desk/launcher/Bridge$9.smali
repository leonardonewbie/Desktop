.class Lid/desk/launcher/Bridge$9;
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

.field final synthetic val$done:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$o:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge;Lorg/json/JSONObject;Ljava/util/concurrent/CountDownLatch;)V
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

    .line 630
    iput-object p1, p0, Lid/desk/launcher/Bridge$9;->this$0:Lid/desk/launcher/Bridge;

    iput-object p2, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    iput-object p3, p0, Lid/desk/launcher/Bridge$9;->val$done:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 632
    sget-object v0, Lid/desk/launcher/NotifAccess;->mediaToken:Landroid/media/session/MediaSession$Token;

    .line 633
    .local v0, "tok":Landroid/media/session/MediaSession$Token;
    const/4 v1, 0x0

    .line 635
    .local v1, "mc":Landroid/media/session/MediaController;
    if-eqz v0, :cond_b

    .line 636
    :try_start_0
    new-instance v2, Landroid/media/session/MediaController;

    iget-object v3, p0, Lid/desk/launcher/Bridge$9;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v3}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    move-object v1, v2

    .line 637
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v2

    .line 638
    .local v2, "md":Landroid/media/MediaMetadata;
    const-wide/16 v3, 0x0

    if-eqz v2, :cond_5

    .line 639
    const-string v5, "android.media.metadata.TITLE"

    invoke-virtual {v2, v5}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 640
    .local v5, "v":Ljava/lang/CharSequence;
    if-eqz v5, :cond_0

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_0

    iget-object v6, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const-string v7, "title"

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 641
    :cond_0
    const-string v6, "android.media.metadata.ARTIST"

    invoke-virtual {v2, v6}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    move-object v5, v6

    .line 642
    if-eqz v5, :cond_1

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_1

    iget-object v6, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const-string v7, "artist"

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 643
    :cond_1
    const-string v6, "android.media.metadata.ALBUM"

    invoke-virtual {v2, v6}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    move-object v5, v6

    .line 644
    if-eqz v5, :cond_2

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_2

    iget-object v6, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const-string v7, "album"

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 645
    :cond_2
    const-string v6, "android.media.metadata.DURATION"

    invoke-virtual {v2, v6}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 646
    .local v6, "dur":J
    cmp-long v8, v6, v3

    if-lez v8, :cond_3

    iget-object v8, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const-string v9, "duration"

    invoke-virtual {v8, v9, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 647
    :cond_3
    const-string v8, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v2, v8}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-static {v8}, Lid/desk/launcher/Bridge;->access$600(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v8

    .line 648
    .local v8, "art":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_4

    const-string v9, "android.media.metadata.ART"

    invoke-virtual {v2, v9}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-static {v9}, Lid/desk/launcher/Bridge;->access$600(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v9

    move-object v8, v9

    .line 649
    :cond_4
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_art_ok

    const-string v9, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {v2, v9}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-static {v9}, Lid/desk/launcher/Bridge;->access$600(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v8

    :cond_art_ok
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    iget-object v9, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const-string v10, "art"

    invoke-virtual {v9, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 651
    .end local v5    # "v":Ljava/lang/CharSequence;
    .end local v6    # "dur":J
    .end local v8    # "art":Ljava/lang/String;
    :cond_5
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v5

    .line 652
    .local v5, "st":Landroid/media/session/PlaybackState;
    if-eqz v5, :cond_a

    .line 653
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getState()I

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 656
    .local v6, "ps":I
    const/4 v7, 0x3

    const/4 v8, 0x1

    const-string v9, "playing"

    if-eq v6, v7, :cond_8

    const/4 v7, 0x6

    if-eq v6, v7, :cond_8

    const/16 v7, 0x8

    if-ne v6, v7, :cond_6

    goto :goto_0

    .line 659
    :cond_6
    const/4 v7, 0x2

    if-eq v6, v7, :cond_7

    if-eq v6, v8, :cond_7

    if-eqz v6, :cond_7

    const/4 v7, 0x7

    if-ne v6, v7, :cond_9

    .line 662
    :cond_7
    :try_start_1
    iget-object v7, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const/4 v8, 0x0

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_1

    .line 658
    :cond_8
    :goto_0
    iget-object v7, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 663
    :cond_9
    :goto_1
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v7

    cmp-long v3, v7, v3

    if-lez v3, :cond_a

    iget-object v3, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const-string v4, "position"

    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v7

    invoke-virtual {v3, v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 665
    .end local v6    # "ps":I
    :cond_a
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b

    iget-object v3, p0, Lid/desk/launcher/Bridge$9;->val$o:Lorg/json/JSONObject;

    const-string v4, "pkg"

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 670
    .end local v2    # "md":Landroid/media/MediaMetadata;
    .end local v5    # "st":Landroid/media/session/PlaybackState;
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 667
    :catch_0
    move-exception v2

    .line 668
    .local v2, "ignored":Ljava/lang/Exception;
    const/4 v3, 0x0

    :try_start_2
    sput-object v3, Lid/desk/launcher/NotifAccess;->mediaToken:Landroid/media/session/MediaSession$Token;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v2    # "ignored":Ljava/lang/Exception;
    goto :goto_3

    .line 670
    :goto_2
    iget-object v3, p0, Lid/desk/launcher/Bridge$9;->val$done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 671
    throw v2

    .line 670
    :cond_b
    :goto_3
    iget-object v2, p0, Lid/desk/launcher/Bridge$9;->val$done:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 671
    nop

    .line 672
    return-void
.end method
