.class Lid/desk/launcher/MainActivity$49;
.super Landroid/telephony/PhoneStateListener;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->callWatch()V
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

    .line 1323
    iput-object p1, p0, Lid/desk/launcher/MainActivity$49;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 2
    .param p1, "state"    # I
    .param p2, "num"    # Ljava/lang/String;

    .line 1325
    iget-object v0, p0, Lid/desk/launcher/MainActivity$49;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$4200(Lid/desk/launcher/MainActivity;)I

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 1326
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$49;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0, p1}, Lid/desk/launcher/MainActivity;->access$4202(Lid/desk/launcher/MainActivity;I)I

    .line 1327
    iget-object v0, p0, Lid/desk/launcher/MainActivity$49;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v1, Lid/desk/launcher/MainActivity$49$1;

    invoke-direct {v1, p0, p1, p2}, Lid/desk/launcher/MainActivity$49$1;-><init>(Lid/desk/launcher/MainActivity$49;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1330
    return-void
.end method
