.class Lid/desk/launcher/Updater$1$2;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Updater$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Updater$1;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lid/desk/launcher/Updater$1;Ljava/lang/Exception;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Updater$1;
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

    .line 83
    iput-object p1, p0, Lid/desk/launcher/Updater$1$2;->this$0:Lid/desk/launcher/Updater$1;

    iput-object p2, p0, Lid/desk/launcher/Updater$1$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 84
    const/4 v0, 0x0

    invoke-static {v0}, Lid/desk/launcher/Updater;->access$102(Z)Z

    .line 85
    iget-object v0, p0, Lid/desk/launcher/Updater$1$2;->this$0:Lid/desk/launcher/Updater$1;

    iget-boolean v0, v0, Lid/desk/launcher/Updater$1;->val$auto:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Updater$1$2;->this$0:Lid/desk/launcher/Updater$1;

    iget-object v0, v0, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gagal cek update: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/Updater$1$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/Updater;->access$300(Landroid/app/Activity;Ljava/lang/String;)V

    .line 86
    :cond_0
    return-void
.end method
