.class Lid/desk/launcher/NotifAccess$2;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->setCursor(ZF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/NotifAccess;

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess;Z)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/NotifAccess;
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

    .line 128
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    iput-boolean p2, p0, Lid/desk/launcher/NotifAccess$2;->val$on:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 130
    iget-boolean v0, p0, Lid/desk/launcher/NotifAccess$2;->val$on:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$100(Lid/desk/launcher/NotifAccess;)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$200(Lid/desk/launcher/NotifAccess;)V

    return-void

    .line 131
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$300(Lid/desk/launcher/NotifAccess;)V

    .line 132
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$000(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$000(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$400(Lid/desk/launcher/NotifAccess;)F

    move-result v1

    iput v1, v0, Lid/desk/launcher/NotifAccess$CursorView;->k:F

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$000(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess$CursorView;->invalidate()V

    .line 133
    :cond_1
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$2;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$500(Lid/desk/launcher/NotifAccess;)V

    .line 134
    return-void
.end method
