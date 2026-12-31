.class Lid/desk/launcher/MainActivity$57;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->checkUpdate()V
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

    .line 1498
    iput-object p1, p0, Lid/desk/launcher/MainActivity$57;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1498
    iget-object v0, p0, Lid/desk/launcher/MainActivity$57;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/Updater;->check(Landroid/app/Activity;Z)V

    return-void
.end method
