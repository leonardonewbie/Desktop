.class Lid/desk/launcher/MainActivity$28$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$28$1;->onPictureTaken([BLandroid/hardware/Camera;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lid/desk/launcher/MainActivity$28$1;

.field final synthetic val$c:Landroid/hardware/Camera;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$28$1;Landroid/hardware/Camera;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$2"    # Lid/desk/launcher/MainActivity$28$1;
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

    .line 791
    iput-object p1, p0, Lid/desk/launcher/MainActivity$28$1$1;->this$2:Lid/desk/launcher/MainActivity$28$1;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$28$1$1;->val$c:Landroid/hardware/Camera;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$28$1$1;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 793
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28$1$1;->this$2:Lid/desk/launcher/MainActivity$28$1;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$3502(Lid/desk/launcher/MainActivity;Z)Z

    .line 794
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28$1$1;->val$c:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->startPreview()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 795
    :goto_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28$1$1;->val$path:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$28$1$1;->this$2:Lid/desk/launcher/MainActivity$28$1;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.onCamShot&&onCamShot("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/MainActivity$28$1$1;->this$2:Lid/desk/launcher/MainActivity$28$1;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$28;->val$id:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/MainActivity$28$1$1;->val$path:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    goto :goto_1

    .line 796
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$28$1$1;->this$2:Lid/desk/launcher/MainActivity$28$1;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    const-string v1, "toast(\'Gagal menyimpan foto\')"

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$400(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    .line 797
    :goto_1
    return-void
.end method
