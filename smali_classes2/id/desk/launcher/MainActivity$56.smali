.class Lid/desk/launcher/MainActivity$56;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lid/desk/launcher/NotifAccess$Sink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1478
    iput-object p1, p0, Lid/desk/launcher/MainActivity$56;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFg(Ljava/lang/String;)V
    .locals 2
    .param p1, "pkg"    # Ljava/lang/String;

    .line 1483
    iget-object v0, p0, Lid/desk/launcher/MainActivity$56;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Lid/desk/launcher/MainActivity$56$2;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/MainActivity$56$2;-><init>(Lid/desk/launcher/MainActivity$56;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1484
    return-void
.end method

.method public onMsg(Ljava/lang/String;)V
    .locals 2
    .param p1, "text"    # Ljava/lang/String;

    .line 1486
    iget-object v0, p0, Lid/desk/launcher/MainActivity$56;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Lid/desk/launcher/MainActivity$56$3;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/MainActivity$56$3;-><init>(Lid/desk/launcher/MainActivity$56;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1487
    return-void
.end method

.method public onNotif(Ljava/lang/String;)V
    .locals 2
    .param p1, "json"    # Ljava/lang/String;

    .line 1480
    iget-object v0, p0, Lid/desk/launcher/MainActivity$56;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Lid/desk/launcher/MainActivity$56$1;

    invoke-direct {v1, p0, p1}, Lid/desk/launcher/MainActivity$56$1;-><init>(Lid/desk/launcher/MainActivity$56;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1481
    return-void
.end method
