.class Lid/desk/launcher/ChargeGuard$1;
.super Landroid/content/BroadcastReceiver;
.source "ChargeGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/ChargeGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/ChargeGuard;


# direct methods
.method constructor <init>(Lid/desk/launcher/ChargeGuard;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/ChargeGuard;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lid/desk/launcher/ChargeGuard$1;->this$0:Lid/desk/launcher/ChargeGuard;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "b"    # Landroid/content/Intent;

    .line 53
    iget-object v0, p0, Lid/desk/launcher/ChargeGuard$1;->this$0:Lid/desk/launcher/ChargeGuard;

    invoke-static {v0, p2}, Lid/desk/launcher/ChargeGuard;->access$000(Lid/desk/launcher/ChargeGuard;Landroid/content/Intent;)V

    return-void
.end method
