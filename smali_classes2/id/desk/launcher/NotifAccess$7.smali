.class Lid/desk/launcher/NotifAccess$7;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->dataStep(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/NotifAccess;

.field final synthetic val$n:I

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess;ZI)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/NotifAccess;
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

    .line 647
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    iput-boolean p2, p0, Lid/desk/launcher/NotifAccess$7;->val$on:Z

    iput p3, p0, Lid/desk/launcher/NotifAccess$7;->val$n:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 649
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess;->getRootInActiveWindow()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 650
    .local v0, "root":Landroid/view/accessibility/AccessibilityNodeInfo;
    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-nez v0, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    iget-object v4, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    new-array v5, v2, [Ljava/lang/String;

    const-string v6, "Data seluler"

    aput-object v6, v5, v1

    const-string v6, "Mobile data"

    aput-object v6, v5, v3

    const/4 v6, 0x2

    const-string v7, "Data mobile"

    aput-object v7, v5, v6

    invoke-static {v4, v0, v5}, Lid/desk/launcher/NotifAccess;->access$2000(Lid/desk/launcher/NotifAccess;Landroid/view/accessibility/AccessibilityNodeInfo;[Ljava/lang/String;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4

    .line 651
    .local v4, "label":Landroid/view/accessibility/AccessibilityNodeInfo;
    :goto_0
    if-eqz v4, :cond_3

    .line 652
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5}, Landroid/graphics/Rect;-><init>()V

    .local v5, "lr":Landroid/graphics/Rect;
    invoke-virtual {v4, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 653
    const/4 v6, 0x0

    .local v6, "sw":Landroid/view/accessibility/AccessibilityNodeInfo;
    move-object v7, v4

    .line 654
    .local v7, "up":Landroid/view/accessibility/AccessibilityNodeInfo;
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v2, :cond_1

    if-eqz v7, :cond_1

    if-nez v6, :cond_1

    iget-object v9, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v9, v7, v5, v1}, Lid/desk/launcher/NotifAccess;->access$2100(Lid/desk/launcher/NotifAccess;Landroid/view/accessibility/AccessibilityNodeInfo;Landroid/graphics/Rect;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v6

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    goto :goto_1

    .line 655
    .end local v8    # "i":I
    :cond_1
    if-eqz v6, :cond_3

    .line 656
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v1

    iget-boolean v2, p0, Lid/desk/launcher/NotifAccess$7;->val$on:Z

    if-eq v1, v2, :cond_2

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v1, v6}, Lid/desk/launcher/NotifAccess;->click(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v1, v6}, Lid/desk/launcher/NotifAccess;->tapNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    .line 657
    :cond_2
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$1100(Lid/desk/launcher/NotifAccess;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lid/desk/launcher/NotifAccess$7$1;

    invoke-direct {v2, p0}, Lid/desk/launcher/NotifAccess$7$1;-><init>(Lid/desk/launcher/NotifAccess$7;)V

    const-wide/16 v8, 0x384

    invoke-virtual {v1, v2, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 658
    return-void

    .line 661
    .end local v5    # "lr":Landroid/graphics/Rect;
    .end local v6    # "sw":Landroid/view/accessibility/AccessibilityNodeInfo;
    .end local v7    # "up":Landroid/view/accessibility/AccessibilityNodeInfo;
    :cond_3
    iget v1, p0, Lid/desk/launcher/NotifAccess$7;->val$n:I

    const/4 v2, 0x4

    if-ge v1, v2, :cond_4

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$7;->this$0:Lid/desk/launcher/NotifAccess;

    iget v2, p0, Lid/desk/launcher/NotifAccess$7;->val$n:I

    add-int/2addr v2, v3

    iget-boolean v3, p0, Lid/desk/launcher/NotifAccess$7;->val$on:Z

    invoke-static {v1, v2, v3}, Lid/desk/launcher/NotifAccess;->access$2200(Lid/desk/launcher/NotifAccess;IZ)V

    .line 662
    :cond_4
    return-void
.end method
