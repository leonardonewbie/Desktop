.class Lid/desk/launcher/MainActivity$59;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1515
    iput-object p1, p0, Lid/desk/launcher/MainActivity$59;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1516
    iget-object v0, p0, Lid/desk/launcher/MainActivity$59;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lid/desk/launcher/Updater;->check(Landroid/app/Activity;Z)V

    iget-object v0, p0, Lid/desk/launcher/MainActivity$59;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$5200(Lid/desk/launcher/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0x124f80

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
