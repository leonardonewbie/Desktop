.class Lid/desk/launcher/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->setWall(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$seq:I


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;ILjava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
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

    .line 86
    iput-object p1, p0, Lid/desk/launcher/MainActivity$3;->this$0:Lid/desk/launcher/MainActivity;

    iput p2, p0, Lid/desk/launcher/MainActivity$3;->val$seq:I

    iput-object p3, p0, Lid/desk/launcher/MainActivity$3;->val$path:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 88
    iget-object v0, p0, Lid/desk/launcher/MainActivity$3;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$200(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/WallPlayer;

    move-result-object v0

    if-eqz v0, :cond_1

    iget v0, p0, Lid/desk/launcher/MainActivity$3;->val$seq:I

    iget-object v1, p0, Lid/desk/launcher/MainActivity$3;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$300(Lid/desk/launcher/MainActivity;)I

    move-result v1

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$3;->this$0:Lid/desk/launcher/MainActivity;

    iget v1, p0, Lid/desk/launcher/MainActivity$3;->val$seq:I

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$302(Lid/desk/launcher/MainActivity;I)I

    .line 90
    iget-object v0, p0, Lid/desk/launcher/MainActivity$3;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$200(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/WallPlayer;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$3;->val$path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lid/desk/launcher/WallPlayer;->show(Ljava/lang/String;)V

    .line 91
    return-void

    .line 88
    :cond_1
    :goto_0
    return-void
.end method
