.class Lid/desk/launcher/MainActivity$52;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->micListen(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$lang:Ljava/lang/String;

.field final synthetic val$offline:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Z)V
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

    .line 1373
    iput-object p1, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$52;->val$lang:Ljava/lang/String;

    iput-boolean p3, p0, Lid/desk/launcher/MainActivity$52;->val$offline:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1375
    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->micGranted()Z

    move-result v0

    const-string v1, "error"

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    const-string v2, "9"

    invoke-static {v0, v1, v2}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1376
    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v0}, Lid/desk/launcher/MainActivity;->micAvailable()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    const-string v2, "-1"

    invoke-static {v0, v1, v2}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1377
    :cond_1
    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$52;->val$lang:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lid/desk/launcher/MainActivity$52;->val$lang:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lid/desk/launcher/MainActivity$52;->val$lang:Ljava/lang/String;

    goto :goto_1

    :cond_3
    :goto_0
    const-string v1, "id-ID"

    :goto_1
    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$4402(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1378
    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v1, p0, Lid/desk/launcher/MainActivity$52;->val$offline:Z

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$4502(Lid/desk/launcher/MainActivity;Z)Z

    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$4602(Lid/desk/launcher/MainActivity;Z)Z

    .line 1379
    iget-object v0, p0, Lid/desk/launcher/MainActivity$52;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$4700(Lid/desk/launcher/MainActivity;)V

    .line 1380
    return-void
.end method
