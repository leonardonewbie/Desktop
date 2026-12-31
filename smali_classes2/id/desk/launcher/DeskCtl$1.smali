.class Lid/desk/launcher/DeskCtl$1;
.super Ljava/lang/Object;
.source "DeskCtl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/DeskCtl;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/DeskCtl;

.field final synthetic val$s:Ljava/net/ServerSocket;


# direct methods
.method constructor <init>(Lid/desk/launcher/DeskCtl;Ljava/net/ServerSocket;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/DeskCtl;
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

    .line 46
    iput-object p1, p0, Lid/desk/launcher/DeskCtl$1;->this$0:Lid/desk/launcher/DeskCtl;

    iput-object p2, p0, Lid/desk/launcher/DeskCtl$1;->val$s:Ljava/net/ServerSocket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 48
    nop

    :goto_0
    iget-object v0, p0, Lid/desk/launcher/DeskCtl$1;->val$s:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 50
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/DeskCtl$1;->val$s:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 51
    .local v0, "c":Ljava/net/Socket;
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lid/desk/launcher/DeskCtl$1$1;

    invoke-direct {v2, p0, v0}, Lid/desk/launcher/DeskCtl$1$1;-><init>(Lid/desk/launcher/DeskCtl$1;Ljava/net/Socket;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    .end local v0    # "c":Ljava/net/Socket;
    goto :goto_0

    :catch_0
    move-exception v0

    .line 54
    :cond_0
    return-void
.end method
