.class Lid/desk/launcher/Bridge$14;
.super Landroid/hardware/camera2/CameraManager$TorchCallback;
.source "Bridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge;->torchInit()Ljava/lang/String;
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

    .line 1199
    iput-object p1, p0, Lid/desk/launcher/Bridge$14;->this$0:Lid/desk/launcher/Bridge;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$TorchCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onTorchModeChanged(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "enabled"    # Z

    .line 1200
    iget-object v0, p0, Lid/desk/launcher/Bridge$14;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v0}, Lid/desk/launcher/Bridge;->access$800(Lid/desk/launcher/Bridge;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Bridge$14;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v0, p2}, Lid/desk/launcher/Bridge;->access$902(Lid/desk/launcher/Bridge;Z)Z

    :cond_0
    return-void
.end method
