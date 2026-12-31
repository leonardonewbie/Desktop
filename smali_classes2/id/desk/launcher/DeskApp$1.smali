.class Lid/desk/launcher/DeskApp$1;
.super Ljava/lang/Object;
.source "DeskApp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/DeskApp;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/DeskApp;


# direct methods
.method constructor <init>(Lid/desk/launcher/DeskApp;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/DeskApp;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 15
    iput-object p1, p0, Lid/desk/launcher/DeskApp$1;->this$0:Lid/desk/launcher/DeskApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 18
    nop

    :goto_0
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 19
    :catch_0
    move-exception v0

    .line 20
    .local v0, "e":Ljava/lang/NullPointerException;
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 21
    .local v1, "m":Ljava/lang/String;
    const-string v2, "com.android.server.wm"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 22
    iget-object v2, p0, Lid/desk/launcher/DeskApp$1;->this$0:Lid/desk/launcher/DeskApp;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bug WindowManager diabaikan: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lid/desk/launcher/DeskApp;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 23
    .end local v0    # "e":Ljava/lang/NullPointerException;
    .end local v1    # "m":Ljava/lang/String;
    goto :goto_0

    .line 21
    .restart local v0    # "e":Ljava/lang/NullPointerException;
    .restart local v1    # "m":Ljava/lang/String;
    :cond_0
    throw v0
.end method
