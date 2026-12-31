.class Lid/desk/launcher/Updater$4$2;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Updater$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Updater$4;

.field final synthetic val$ok:Z

.field final synthetic val$out:Ljava/io/File;


# direct methods
.method constructor <init>(Lid/desk/launcher/Updater$4;ZLjava/io/File;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Updater$4;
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

    .line 143
    iput-object p1, p0, Lid/desk/launcher/Updater$4$2;->this$0:Lid/desk/launcher/Updater$4;

    iput-boolean p2, p0, Lid/desk/launcher/Updater$4$2;->val$ok:Z

    iput-object p3, p0, Lid/desk/launcher/Updater$4$2;->val$out:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 144
    const/4 v0, 0x0

    invoke-static {v0}, Lid/desk/launcher/Updater;->access$102(Z)Z

    .line 145
    iget-object v0, p0, Lid/desk/launcher/Updater$4$2;->this$0:Lid/desk/launcher/Updater$4;

    iget-object v0, v0, Lid/desk/launcher/Updater$4;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 146
    iget-boolean v0, p0, Lid/desk/launcher/Updater$4$2;->val$ok:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Updater$4$2;->this$0:Lid/desk/launcher/Updater$4;

    iget-object v0, v0, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update ditolak: sertifikat APK tidak cocok. "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/Updater$4$2;->this$0:Lid/desk/launcher/Updater$4;

    iget-object v2, v2, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    iget-object v3, p0, Lid/desk/launcher/Updater$4$2;->val$out:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lid/desk/launcher/SignatureGuard;->diag(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/Updater;->access$300(Landroid/app/Activity;Ljava/lang/String;)V

    iget-object v0, p0, Lid/desk/launcher/Updater$4$2;->val$out:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void

    .line 147
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/Updater$4$2;->this$0:Lid/desk/launcher/Updater$4;

    iget-object v0, v0, Lid/desk/launcher/Updater$4;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lid/desk/launcher/Updater$4$2;->val$out:Ljava/io/File;

    invoke-static {v0, v1}, Lid/desk/launcher/Updater;->access$400(Landroid/app/Activity;Ljava/io/File;)V

    .line 148
    return-void
.end method
