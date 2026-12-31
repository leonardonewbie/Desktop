.class Lid/desk/launcher/GameHud$1;
.super Ljava/lang/Object;
.source "GameHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/GameHud;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 39
    sget-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    if-eqz v0, :cond_2

    invoke-static {}, Lid/desk/launcher/GameHud;->access$000()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    :try_start_0
    sget-object v0, Lid/desk/launcher/NotifAccess;->inst:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$102(Landroid/content/Context;)Landroid/content/Context;

    .line 42
    invoke-static {}, Lid/desk/launcher/GameHud;->access$100()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$202(Landroid/view/WindowManager;)Landroid/view/WindowManager;

    .line 43
    invoke-static {}, Lid/desk/launcher/GameHud;->access$300()V

    .line 44
    invoke-static {}, Lid/desk/launcher/GameHud;->access$400()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cross"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lid/desk/launcher/GameHud;->access$500()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 45
    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 46
    return-void

    .line 39
    :cond_2
    :goto_1
    return-void
.end method
