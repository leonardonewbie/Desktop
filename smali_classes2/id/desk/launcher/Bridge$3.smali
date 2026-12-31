.class Lid/desk/launcher/Bridge$3;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge;->handle(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Bridge;

.field final synthetic val$portrait:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge;Z)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Bridge;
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

    .line 144
    iput-object p1, p0, Lid/desk/launcher/Bridge$3;->this$0:Lid/desk/launcher/Bridge;

    iput-boolean p2, p0, Lid/desk/launcher/Bridge$3;->val$portrait:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 146
    iget-object v0, p0, Lid/desk/launcher/Bridge$3;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v0}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v0

    iget-boolean v1, p0, Lid/desk/launcher/Bridge$3;->val$portrait:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto :goto_0

    .line 147
    :cond_0
    const/4 v1, 0x6

    .line 146
    :goto_0
    invoke-virtual {v0, v1}, Lid/desk/launcher/MainActivity;->setRequestedOrientation(I)V

    .line 148
    return-void
.end method
