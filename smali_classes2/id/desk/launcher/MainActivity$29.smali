.class Lid/desk/launcher/MainActivity$29;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->camClose(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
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

    .line 807
    iput-object p1, p0, Lid/desk/launcher/MainActivity$29;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$29;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 809
    iget-object v0, p0, Lid/desk/launcher/MainActivity$29;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2700(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$29;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/TextureView;

    .line 810
    .local v0, "tv":Landroid/view/TextureView;
    if-nez v0, :cond_0

    return-void

    .line 811
    :cond_0
    iget-object v1, p0, Lid/desk/launcher/MainActivity$29;->val$id:Ljava/lang/String;

    iget-object v2, p0, Lid/desk/launcher/MainActivity$29;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2}, Lid/desk/launcher/MainActivity;->access$3700(Lid/desk/launcher/MainActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lid/desk/launcher/MainActivity$29;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$3000(Lid/desk/launcher/MainActivity;)V

    iget-object v1, p0, Lid/desk/launcher/MainActivity$29;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$3702(Lid/desk/launcher/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$29;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$2802(Lid/desk/launcher/MainActivity;Z)Z

    .line 812
    :cond_1
    invoke-virtual {v0}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/view/TextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 813
    :cond_2
    return-void
.end method
