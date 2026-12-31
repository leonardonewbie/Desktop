.class Lid/desk/launcher/GameHud$3;
.super Ljava/lang/Object;
.source "GameHud.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/GameHud;->addBubble()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field moved:Z

.field ox:I

.field oy:I

.field sx:F

.field sy:F

.field final synthetic val$p:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method constructor <init>(Landroid/view/WindowManager$LayoutParams;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lid/desk/launcher/GameHud$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7
    .param p1, "v"    # Landroid/view/View;
    .param p2, "e"    # Landroid/view/MotionEvent;

    .line 93
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lid/desk/launcher/GameHud$3;->sx:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lid/desk/launcher/GameHud$3;->sy:F

    iget-object v0, p0, Lid/desk/launcher/GameHud$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p0, Lid/desk/launcher/GameHud$3;->ox:I

    iget-object v0, p0, Lid/desk/launcher/GameHud$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iput v0, p0, Lid/desk/launcher/GameHud$3;->oy:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lid/desk/launcher/GameHud$3;->moved:Z

    goto :goto_1

    .line 94
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 95
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v2, p0, Lid/desk/launcher/GameHud$3;->sx:F

    sub-float/2addr v0, v2

    .local v0, "dx":F
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iget v3, p0, Lid/desk/launcher/GameHud$3;->sy:F

    sub-float/2addr v2, v3

    .line 96
    .local v2, "dy":F
    iget-boolean v3, p0, Lid/desk/launcher/GameHud$3;->moved:Z

    if-nez v3, :cond_1

    float-to-double v3, v0

    float-to-double v5, v2

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Lid/desk/launcher/GameHud;->access$1100(F)I

    move-result v5

    int-to-double v5, v5

    cmpl-double v3, v3, v5

    if-lez v3, :cond_3

    :cond_1
    iput-boolean v1, p0, Lid/desk/launcher/GameHud$3;->moved:Z

    iget-object v3, p0, Lid/desk/launcher/GameHud$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v4, p0, Lid/desk/launcher/GameHud$3;->ox:I

    float-to-int v5, v0

    add-int/2addr v4, v5

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v3, p0, Lid/desk/launcher/GameHud$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v4, p0, Lid/desk/launcher/GameHud$3;->oy:I

    float-to-int v5, v2

    add-int/2addr v4, v5

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {}, Lid/desk/launcher/GameHud;->access$200()Landroid/view/WindowManager;

    move-result-object v3

    invoke-static {}, Lid/desk/launcher/GameHud;->access$000()Landroid/widget/TextView;

    move-result-object v4

    iget-object v5, p0, Lid/desk/launcher/GameHud$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v3, v4, v5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 97
    .end local v0    # "dx":F
    .end local v2    # "dy":F
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_3

    iget-boolean v0, p0, Lid/desk/launcher/GameHud$3;->moved:Z

    if-nez v0, :cond_3

    invoke-static {}, Lid/desk/launcher/GameHud;->access$1200()V

    goto :goto_1

    :cond_3
    :goto_0
    nop

    .line 98
    :goto_1
    return v1
.end method
