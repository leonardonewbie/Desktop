.class Lid/desk/launcher/Bridge$1;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Bridge;-><init>(Lid/desk/launcher/MainActivity;Landroid/webkit/WebView;)V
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

    .line 61
    iput-object p1, p0, Lid/desk/launcher/Bridge$1;->this$0:Lid/desk/launcher/Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 61
    iget-object v0, p0, Lid/desk/launcher/Bridge$1;->this$0:Lid/desk/launcher/Bridge;

    invoke-virtual {v0}, Lid/desk/launcher/Bridge;->ctlStart()V

    return-void
.end method
