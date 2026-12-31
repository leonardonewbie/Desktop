.class Lid/desk/launcher/MainActivity$21$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$21;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$21;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$21;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 564
    iput-object p1, p0, Lid/desk/launcher/MainActivity$21$5;->this$1:Lid/desk/launcher/MainActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 4
    .param p1, "u"    # Ljava/lang/String;
    .param p2, "ua"    # Ljava/lang/String;
    .param p3, "cd"    # Ljava/lang/String;
    .param p4, "mime"    # Ljava/lang/String;
    .param p5, "len"    # J

    .line 566
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$5;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 567
    :goto_0
    return-void
.end method
