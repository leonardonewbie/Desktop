.class Lid/desk/launcher/Bridge$13;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Lid/desk/launcher/DeskCtl$Exec;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge;->ctlStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Bridge;


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Bridge;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1158
    iput-object p1, p0, Lid/desk/launcher/Bridge$13;->this$0:Lid/desk/launcher/Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "c"    # Ljava/lang/String;
    .param p2, "a"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1159
    iget-object v0, p0, Lid/desk/launcher/Bridge$13;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v0, p1, p2}, Lid/desk/launcher/Bridge;->access$700(Lid/desk/launcher/Bridge;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
