.class Lid/desk/launcher/MainActivity$55$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$55;->onError(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$55;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$55;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$55;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1424
    iput-object p1, p0, Lid/desk/launcher/MainActivity$55$1;->this$1:Lid/desk/launcher/MainActivity$55;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1424
    iget-object v0, p0, Lid/desk/launcher/MainActivity$55$1;->this$1:Lid/desk/launcher/MainActivity$55;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$4900(Lid/desk/launcher/MainActivity;)Landroid/speech/SpeechRecognizer;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$55$1;->this$1:Lid/desk/launcher/MainActivity$55;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$55;->val$me:Landroid/speech/SpeechRecognizer;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$55$1;->this$1:Lid/desk/launcher/MainActivity$55;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$4700(Lid/desk/launcher/MainActivity;)V

    :cond_0
    return-void
.end method
