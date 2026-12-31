.class Lid/desk/launcher/MainActivity$56$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$56;->onNotif(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$56;

.field final synthetic val$json:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$56;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$56;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1480
    iput-object p1, p0, Lid/desk/launcher/MainActivity$56$1;->this$1:Lid/desk/launcher/MainActivity$56;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$56$1;->val$json:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1480
    iget-object v0, p0, Lid/desk/launcher/MainActivity$56$1;->this$1:Lid/desk/launcher/MainActivity$56;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$56;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$56$1;->val$json:Ljava/lang/String;

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$5100(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V

    return-void
.end method
