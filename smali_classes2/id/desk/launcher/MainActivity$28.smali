.class Lid/desk/launcher/MainActivity$28;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->camShot(Ljava/lang/String;)V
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

    .line 763
    iput-object p1, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$28;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 765
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$3400(Lid/desk/launcher/MainActivity;)Landroid/hardware/Camera;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$3500(Lid/desk/launcher/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 766
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$3502(Lid/desk/launcher/MainActivity;Z)Z

    .line 768
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$3400(Lid/desk/launcher/MainActivity;)Landroid/hardware/Camera;

    move-result-object v0

    new-instance v1, Lid/desk/launcher/MainActivity$28$1;

    invoke-direct {v1, p0}, Lid/desk/launcher/MainActivity$28$1;-><init>(Lid/desk/launcher/MainActivity$28;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1}, Landroid/hardware/Camera;->takePicture(Landroid/hardware/Camera$ShutterCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 801
    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/Exception;
    iget-object v1, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$3502(Lid/desk/launcher/MainActivity;Z)Z

    iget-object v1, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    const-string v2, "toast(\'Gagal memotret\')"

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 802
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void

    .line 765
    :cond_1
    :goto_1
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    const-string v1, "toast(\'Kamera belum siap\')"

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    return-void
.end method
