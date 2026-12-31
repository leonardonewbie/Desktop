.class Lid/desk/launcher/WallPlayer$5;
.super Ljava/lang/Object;
.source "WallPlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/WallPlayer;->open()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/WallPlayer;


# direct methods
.method constructor <init>(Lid/desk/launcher/WallPlayer;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/WallPlayer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lid/desk/launcher/WallPlayer$5;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 88
    iget-object v0, p0, Lid/desk/launcher/WallPlayer$5;->this$0:Lid/desk/launcher/WallPlayer;

    invoke-static {v0}, Lid/desk/launcher/WallPlayer;->access$600(Lid/desk/launcher/WallPlayer;)V

    return-void
.end method
