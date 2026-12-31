.class Lid/desk/launcher/NotifAccess$8;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->forceStep(IILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/NotifAccess;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$n:I

.field final synthetic val$phase:I


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess;ILjava/lang/String;I)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/NotifAccess;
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

    .line 698
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    iput p2, p0, Lid/desk/launcher/NotifAccess$8;->val$phase:I

    iput-object p3, p0, Lid/desk/launcher/NotifAccess$8;->val$label:Ljava/lang/String;

    iput p4, p0, Lid/desk/launcher/NotifAccess$8;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 700
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 701
    .local v0, "root":Landroid/view/accessibility/AccessibilityNodeInfo;
    iget v1, p0, Lid/desk/launcher/NotifAccess$8;->val$phase:I

    const/4 v2, 0x1

    if-nez v1, :cond_2

    .line 702
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {}, Lid/desk/launcher/NotifAccess;->access$2300()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v0, v3}, Lid/desk/launcher/NotifAccess;->access$2400(Lid/desk/launcher/NotifAccess;Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 703
    .local v1, "btn":Landroid/view/accessibility/AccessibilityNodeInfo;
    :goto_0
    if-eqz v1, :cond_5

    .line 704
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lid/desk/launcher/NotifAccess$8;->val$label:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " sudah berhenti"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lid/desk/launcher/NotifAccess;->access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v2}, Lid/desk/launcher/NotifAccess;->access$2500(Lid/desk/launcher/NotifAccess;)V

    return-void

    .line 705
    :cond_1
    iget-object v3, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v3, v1}, Lid/desk/launcher/NotifAccess;->click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    const/4 v4, 0x0

    iget-object v5, p0, Lid/desk/launcher/NotifAccess$8;->val$label:Ljava/lang/String;

    invoke-static {v3, v2, v4, v5}, Lid/desk/launcher/NotifAccess;->access$2600(Lid/desk/launcher/NotifAccess;IILjava/lang/String;)V

    return-void

    .line 707
    .end local v1    # "btn":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_2
    if-eqz v0, :cond_5

    .line 708
    const-string v1, "android:id/button1"

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->findAccessibilityNodeInfosByViewId(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 709
    .local v1, "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    const-string v3, " dihentikan"

    if-eqz v1, :cond_4

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .local v5, "b":Landroid/view/accessibility/AccessibilityNodeInfo;
    iget-object v6, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v6, v5}, Lid/desk/launcher/NotifAccess;->click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lid/desk/launcher/NotifAccess$8;->val$label:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lid/desk/launcher/NotifAccess;->access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v2}, Lid/desk/launcher/NotifAccess;->access$2500(Lid/desk/launcher/NotifAccess;)V

    return-void

    .end local v5    # "b":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_3
    goto :goto_1

    .line 710
    :cond_4
    iget-object v4, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {}, Lid/desk/launcher/NotifAccess;->access$2700()[Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v0, v5}, Lid/desk/launcher/NotifAccess;->access$2400(Lid/desk/launcher/NotifAccess;Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 711
    .local v4, "ok":Landroid/view/accessibility/AccessibilityNodeInfo;
    if-eqz v4, :cond_6

    iget-object v5, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v5, v4}, Lid/desk/launcher/NotifAccess;->click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v5

    if-eqz v5, :cond_6

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lid/desk/launcher/NotifAccess$8;->val$label:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lid/desk/launcher/NotifAccess;->access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v2}, Lid/desk/launcher/NotifAccess;->access$2500(Lid/desk/launcher/NotifAccess;)V

    return-void

    .line 707
    .end local v1    # "l":Ljava/util/List;, "Ljava/util/List<Landroid/view/accessibility/AccessibilityNodeInfo;>;"
    .end local v4    # "ok":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_5
    nop

    .line 713
    :cond_6
    iget v1, p0, Lid/desk/launcher/NotifAccess$8;->val$n:I

    const/4 v3, 0x6

    if-ge v1, v3, :cond_7

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    iget v3, p0, Lid/desk/launcher/NotifAccess$8;->val$phase:I

    iget v4, p0, Lid/desk/launcher/NotifAccess$8;->val$n:I

    add-int/2addr v4, v2

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$8;->val$label:Ljava/lang/String;

    invoke-static {v1, v3, v4, v2}, Lid/desk/launcher/NotifAccess;->access$2600(Lid/desk/launcher/NotifAccess;IILjava/lang/String;)V

    goto :goto_2

    .line 714
    :cond_7
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    const-string v2, "Tombol Paksa berhenti tidak ditemukan"

    invoke-static {v1, v2}, Lid/desk/launcher/NotifAccess;->access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$8;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$2500(Lid/desk/launcher/NotifAccess;)V

    .line 715
    :goto_2
    return-void
.end method
