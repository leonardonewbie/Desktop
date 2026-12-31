.class Lid/desk/launcher/MainActivity$27;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->camFlip(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 752
    iput-object p1, p0, Lid/desk/launcher/MainActivity$27;->this$0:Lid/desk/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 754
    iget-object v0, p0, Lid/desk/launcher/MainActivity$27;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$3000(Lid/desk/launcher/MainActivity;)V

    .line 755
    iget-object v0, p0, Lid/desk/launcher/MainActivity$27;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$27;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$3300(Lid/desk/launcher/MainActivity;)I

    move-result v1

    if-nez v1, :cond_0

    .line 756
    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 755
    :goto_0
    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$3302(Lid/desk/launcher/MainActivity;I)I

    .line 757
    iget-object v0, p0, Lid/desk/launcher/MainActivity$27;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2900(Lid/desk/launcher/MainActivity;)V

    .line 758
    return-void
.end method
