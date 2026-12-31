.class Lid/desk/launcher/MainActivity$21$2;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$21;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$21;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$21;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 493
    iput-object p1, p0, Lid/desk/launcher/MainActivity$21$2;->this$1:Lid/desk/launcher/MainActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public speak(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "lang"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 494
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$2;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0, p1, p2}, Lid/desk/launcher/MainActivity;->speak(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public stop()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 495
    iget-object v0, p0, Lid/desk/launcher/MainActivity$21$2;->this$1:Lid/desk/launcher/MainActivity$21;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$21;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->speakStop()V

    return-void
.end method
