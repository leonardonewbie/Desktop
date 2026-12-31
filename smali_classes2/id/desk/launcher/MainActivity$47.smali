.class Lid/desk/launcher/MainActivity$47;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->micAsk()V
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

    .line 1270
    iput-object p1, p0, Lid/desk/launcher/MainActivity$47;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1272
    iget-object v0, p0, Lid/desk/launcher/MainActivity$47;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->micGranted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$47;->this$0:Lid/desk/launcher/MainActivity;

    const-string v1, "window.onMicPerm&&onMicPerm(true)"

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    return-void

    .line 1273
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$47;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.RECORD_AUDIO"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1274
    return-void
.end method
