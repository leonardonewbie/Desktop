.class public Lid/desk/launcher/ChargeGuard$Boot;
.super Landroid/content/BroadcastReceiver;
.source "ChargeGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/ChargeGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Boot"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 153
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "i"    # Landroid/content/Intent;

    .line 154
    invoke-static {p1}, Lid/desk/launcher/ChargeGuard;->sync(Landroid/content/Context;)V

    return-void
.end method
