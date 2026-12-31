.class Lid/desk/launcher/MainActivity$20;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->setNativeCursor(ZFZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$k:F

.field final synthetic val$on:Z

.field final synthetic val$pad:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;ZZF)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 444
    iput-object p1, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    iput-boolean p2, p0, Lid/desk/launcher/MainActivity$20;->val$on:Z

    iput-boolean p3, p0, Lid/desk/launcher/MainActivity$20;->val$pad:Z

    iput p4, p0, Lid/desk/launcher/MainActivity$20;->val$k:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 446
    iget-object v0, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v1, p0, Lid/desk/launcher/MainActivity$20;->val$on:Z

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$1702(Lid/desk/launcher/MainActivity;Z)Z

    iget-object v0, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    iget-boolean v1, p0, Lid/desk/launcher/MainActivity$20;->val$pad:Z

    invoke-static {v0, v1}, Lid/desk/launcher/MainActivity;->access$1802(Lid/desk/launcher/MainActivity;Z)Z

    .line 447
    iget-object v0, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$700(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$700(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    iget v1, p0, Lid/desk/launcher/MainActivity$20;->val$k:F

    iput v1, v0, Lid/desk/launcher/NotifAccess$CursorView;->k:F

    iget-boolean v0, p0, Lid/desk/launcher/MainActivity$20;->val$on:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$700(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$1900(Lid/desk/launcher/MainActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lid/desk/launcher/NotifAccess$CursorView;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lid/desk/launcher/MainActivity$20;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$700(Lid/desk/launcher/MainActivity;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lid/desk/launcher/NotifAccess$CursorView;->setAlpha(F)V

    .line 448
    :cond_0
    return-void
.end method
