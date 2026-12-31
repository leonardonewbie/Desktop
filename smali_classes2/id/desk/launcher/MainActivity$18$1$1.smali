.class Lid/desk/launcher/MainActivity$18$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$18$1;->onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lid/desk/launcher/MainActivity$18$1;

.field final synthetic val$vh:I

.field final synthetic val$vw:I


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$18$1;II)V
    .locals 0
    .param p1, "this$2"    # Lid/desk/launcher/MainActivity$18$1;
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

    .line 372
    iput-object p1, p0, Lid/desk/launcher/MainActivity$18$1$1;->this$2:Lid/desk/launcher/MainActivity$18$1;

    iput p2, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vw:I

    iput p3, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vh:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 374
    iget-object v0, p0, Lid/desk/launcher/MainActivity$18$1$1;->this$2:Lid/desk/launcher/MainActivity$18$1;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .local v0, "pw":I
    iget-object v1, p0, Lid/desk/launcher/MainActivity$18$1$1;->this$2:Lid/desk/launcher/MainActivity$18$1;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v1, v1, Lid/desk/launcher/MainActivity$18;->val$ov:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    .line 375
    .local v1, "ph":I
    iget v2, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vw:I

    if-lez v2, :cond_1

    iget v2, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vh:I

    if-lez v2, :cond_1

    if-lez v0, :cond_1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 376
    :cond_0
    int-to-float v2, v0

    iget v3, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vw:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    int-to-float v3, v1

    iget v4, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vh:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 377
    .local v2, "k":F
    iget-object v3, p0, Lid/desk/launcher/MainActivity$18$1$1;->this$2:Lid/desk/launcher/MainActivity$18$1;

    iget-object v3, v3, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v3, v3, Lid/desk/launcher/MainActivity$18;->val$lp:Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vw:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 378
    iget-object v3, p0, Lid/desk/launcher/MainActivity$18$1$1;->this$2:Lid/desk/launcher/MainActivity$18$1;

    iget-object v3, v3, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v3, v3, Lid/desk/launcher/MainActivity$18;->val$lp:Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lid/desk/launcher/MainActivity$18$1$1;->val$vh:I

    int-to-float v4, v4

    mul-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 379
    iget-object v3, p0, Lid/desk/launcher/MainActivity$18$1$1;->this$2:Lid/desk/launcher/MainActivity$18$1;

    iget-object v3, v3, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v3, v3, Lid/desk/launcher/MainActivity$18;->val$tv:Landroid/view/TextureView;

    iget-object v4, p0, Lid/desk/launcher/MainActivity$18$1$1;->this$2:Lid/desk/launcher/MainActivity$18$1;

    iget-object v4, v4, Lid/desk/launcher/MainActivity$18$1;->this$1:Lid/desk/launcher/MainActivity$18;

    iget-object v4, v4, Lid/desk/launcher/MainActivity$18;->val$lp:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v3, v4}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 380
    return-void

    .line 375
    .end local v2    # "k":F
    :cond_1
    :goto_0
    return-void
.end method
