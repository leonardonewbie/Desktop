.class Lid/desk/launcher/NotifAccess$5;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->cursorEvent(Landroid/view/accessibility/AccessibilityEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/NotifAccess;

.field final synthetic val$fx:F

.field final synthetic val$fy:F

.field final synthetic val$tx:F

.field final synthetic val$ty:F

.field final synthetic val$v:Lid/desk/launcher/NotifAccess$CursorView;


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess;Lid/desk/launcher/NotifAccess$CursorView;FFFF)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/NotifAccess;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 323
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$5;->this$0:Lid/desk/launcher/NotifAccess;

    iput-object p2, p0, Lid/desk/launcher/NotifAccess$5;->val$v:Lid/desk/launcher/NotifAccess$CursorView;

    iput p3, p0, Lid/desk/launcher/NotifAccess$5;->val$fx:F

    iput p4, p0, Lid/desk/launcher/NotifAccess$5;->val$tx:F

    iput p5, p0, Lid/desk/launcher/NotifAccess$5;->val$fy:F

    iput p6, p0, Lid/desk/launcher/NotifAccess$5;->val$ty:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5
    .param p1, "a"    # Landroid/animation/ValueAnimator;

    .line 325
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 326
    .local v0, "f":F
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$5;->val$v:Lid/desk/launcher/NotifAccess$CursorView;

    iget v2, p0, Lid/desk/launcher/NotifAccess$5;->val$fx:F

    iget v3, p0, Lid/desk/launcher/NotifAccess$5;->val$tx:F

    iget v4, p0, Lid/desk/launcher/NotifAccess$5;->val$fx:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iput v2, v1, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$5;->val$v:Lid/desk/launcher/NotifAccess$CursorView;

    iget v2, p0, Lid/desk/launcher/NotifAccess$5;->val$fy:F

    iget v3, p0, Lid/desk/launcher/NotifAccess$5;->val$ty:F

    iget v4, p0, Lid/desk/launcher/NotifAccess$5;->val$fy:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    iput v2, v1, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$5;->val$v:Lid/desk/launcher/NotifAccess$CursorView;

    invoke-virtual {v1}, Lid/desk/launcher/NotifAccess$CursorView;->invalidate()V

    .line 327
    return-void
.end method
