.class Lid/desk/launcher/Updater$1$1;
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

.field final synthetic val$apk:Ljava/lang/String;

.field final synthetic val$higher:Z

.field final synthetic val$newer:Z

.field final synthetic val$notes:Ljava/lang/String;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/Updater$1;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Updater$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    .line 73
    iput-object p1, p0, Lid/desk/launcher/Updater$1$1;->this$0:Lid/desk/launcher/Updater$1;

    iput-boolean p2, p0, Lid/desk/launcher/Updater$1$1;->val$newer:Z

    iput-object p3, p0, Lid/desk/launcher/Updater$1$1;->val$tag:Ljava/lang/String;

    iput-object p4, p0, Lid/desk/launcher/Updater$1$1;->val$notes:Ljava/lang/String;

    iput-object p5, p0, Lid/desk/launcher/Updater$1$1;->val$apk:Ljava/lang/String;

    iput-boolean p6, p0, Lid/desk/launcher/Updater$1$1;->val$higher:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 74
    const/4 v0, 0x0

    invoke-static {v0}, Lid/desk/launcher/Updater;->access$102(Z)Z

    .line 75
    iget-boolean v0, p0, Lid/desk/launcher/Updater$1$1;->val$newer:Z

    if-eqz v0, :cond_1

    .line 76
    iget-object v0, p0, Lid/desk/launcher/Updater$1$1;->this$0:Lid/desk/launcher/Updater$1;

    iget-object v0, v0, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    instance-of v0, v0, Lid/desk/launcher/MainActivity;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/Updater$1$1;->this$0:Lid/desk/launcher/Updater$1;

    iget-object v0, v0, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    check-cast v0, Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/Updater$1$1;->val$tag:Ljava/lang/String;

    iget-object v2, p0, Lid/desk/launcher/Updater$1$1;->val$notes:Ljava/lang/String;

    iget-object v3, p0, Lid/desk/launcher/Updater$1$1;->val$apk:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lid/desk/launcher/MainActivity;->pushUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 77
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/Updater$1$1;->this$0:Lid/desk/launcher/Updater$1;

    iget-object v0, v0, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lid/desk/launcher/Updater$1$1;->this$0:Lid/desk/launcher/Updater$1;

    iget-object v1, v1, Lid/desk/launcher/Updater$1;->val$sp:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lid/desk/launcher/Updater$1$1;->val$tag:Ljava/lang/String;

    iget-object v3, p0, Lid/desk/launcher/Updater$1$1;->val$notes:Ljava/lang/String;

    iget-object v4, p0, Lid/desk/launcher/Updater$1$1;->val$apk:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, v4}, Lid/desk/launcher/Updater;->access$200(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 78
    :cond_1
    iget-object v0, p0, Lid/desk/launcher/Updater$1$1;->this$0:Lid/desk/launcher/Updater$1;

    iget-boolean v0, v0, Lid/desk/launcher/Updater$1;->val$auto:Z

    if-nez v0, :cond_3

    .line 79
    iget-object v0, p0, Lid/desk/launcher/Updater$1$1;->this$0:Lid/desk/launcher/Updater$1;

    iget-object v0, v0, Lid/desk/launcher/Updater$1;->val$a:Landroid/app/Activity;

    iget-boolean v1, p0, Lid/desk/launcher/Updater$1$1;->val$higher:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Rilis "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/Updater$1$1;->val$tag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " belum punya file APK"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    const-string v1, "Sudah versi terbaru"

    :goto_0
    invoke-static {v0, v1}, Lid/desk/launcher/Updater;->access$300(Landroid/app/Activity;Ljava/lang/String;)V

    .line 81
    :cond_3
    :goto_1
    return-void
.end method
