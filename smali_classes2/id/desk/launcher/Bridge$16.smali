.class Lid/desk/launcher/Bridge$16;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Lid/desk/launcher/WallPrep$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge;->saveWall(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Bridge;


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Bridge;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1917
    iput-object p1, p0, Lid/desk/launcher/Bridge$16;->this$0:Lid/desk/launcher/Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public on(ILjava/lang/String;)V
    .locals 3
    .param p1, "pct"    # I
    .param p2, "msg"    # Ljava/lang/String;

    .line 1919
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "window.onWallProgress&&onWallProgress("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 1920
    .local v0, "js":Ljava/lang/String;
    iget-object v1, p0, Lid/desk/launcher/Bridge$16;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v1}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v1

    new-instance v2, Lid/desk/launcher/Bridge$16$1;

    invoke-direct {v2, p0, v0}, Lid/desk/launcher/Bridge$16$1;-><init>(Lid/desk/launcher/Bridge$16;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1921
    return-void
.end method
