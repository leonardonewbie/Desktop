.class Lid/desk/launcher/MainActivity$24;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->camOpen(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 679
    iput-object p1, p0, Lid/desk/launcher/MainActivity$24;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$24;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 681
    iget-object v0, p0, Lid/desk/launcher/MainActivity$24;->this$0:Lid/desk/launcher/MainActivity;

    const-string v1, "android.permission.CAMERA"

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 682
    iget-object v0, p0, Lid/desk/launcher/MainActivity$24;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v2, p0, Lid/desk/launcher/MainActivity$24;->val$id:Ljava/lang/String;

    invoke-static {v0, v2}, Lid/desk/launcher/MainActivity;->access$3102(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 683
    iget-object v0, p0, Lid/desk/launcher/MainActivity$24;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/16 v1, 0x9

    invoke-virtual {v0, v2, v1}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 684
    return-void

    .line 686
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$24;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$24;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$3200(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 687
    return-void
.end method
