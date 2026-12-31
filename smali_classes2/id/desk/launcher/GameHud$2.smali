.class Lid/desk/launcher/GameHud$2;
.super Ljava/lang/Object;
.source "GameHud.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/GameHud;->hide()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 51
    invoke-static {}, Lid/desk/launcher/GameHud;->access$700()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Lid/desk/launcher/GameHud;->access$600()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 52
    invoke-static {}, Lid/desk/launcher/GameHud;->access$800()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$900(Landroid/view/View;)V

    invoke-static {}, Lid/desk/launcher/GameHud;->access$1000()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$900(Landroid/view/View;)V

    invoke-static {}, Lid/desk/launcher/GameHud;->access$000()Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$900(Landroid/view/View;)V

    .line 53
    const/4 v0, 0x0

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$802(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$1002(Landroid/view/View;)Landroid/view/View;

    invoke-static {v0}, Lid/desk/launcher/GameHud;->access$002(Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 54
    return-void
.end method
