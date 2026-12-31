.class Lid/desk/launcher/DeskCtl$1$1;
.super Ljava/lang/Object;
.source "DeskCtl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/DeskCtl$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/DeskCtl$1;

.field final synthetic val$c:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lid/desk/launcher/DeskCtl$1;Ljava/net/Socket;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/DeskCtl$1;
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

    .line 51
    iput-object p1, p0, Lid/desk/launcher/DeskCtl$1$1;->this$1:Lid/desk/launcher/DeskCtl$1;

    iput-object p2, p0, Lid/desk/launcher/DeskCtl$1$1;->val$c:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 51
    iget-object v0, p0, Lid/desk/launcher/DeskCtl$1$1;->this$1:Lid/desk/launcher/DeskCtl$1;

    iget-object v0, v0, Lid/desk/launcher/DeskCtl$1;->this$0:Lid/desk/launcher/DeskCtl;

    iget-object v1, p0, Lid/desk/launcher/DeskCtl$1$1;->val$c:Ljava/net/Socket;

    invoke-static {v0, v1}, Lid/desk/launcher/DeskCtl;->access$000(Lid/desk/launcher/DeskCtl;Ljava/net/Socket;)V

    return-void
.end method
