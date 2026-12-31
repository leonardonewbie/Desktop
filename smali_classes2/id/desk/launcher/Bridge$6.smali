.class Lid/desk/launcher/Bridge$6;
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

.field final synthetic val$ap:Ljava/lang/String;

.field final synthetic val$tg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/Bridge;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Bridge;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lid/desk/launcher/Bridge$6;->this$0:Lid/desk/launcher/Bridge;

    iput-object p2, p0, Lid/desk/launcher/Bridge$6;->val$tg:Ljava/lang/String;

    iput-object p3, p0, Lid/desk/launcher/Bridge$6;->val$ap:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 463
    iget-object v0, p0, Lid/desk/launcher/Bridge$6;->this$0:Lid/desk/launcher/Bridge;

    invoke-static {v0}, Lid/desk/launcher/Bridge;->access$200(Lid/desk/launcher/Bridge;)Lid/desk/launcher/MainActivity;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/Bridge$6;->val$tg:Ljava/lang/String;

    iget-object v2, p0, Lid/desk/launcher/Bridge$6;->val$ap:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lid/desk/launcher/Updater;->download(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
