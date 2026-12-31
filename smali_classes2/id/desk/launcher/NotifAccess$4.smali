.class Lid/desk/launcher/NotifAccess$4;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->postRaw(FFZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/NotifAccess;

.field final synthetic val$d:Z


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess;Z)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/NotifAccess;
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

    .line 257
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    iput-boolean p2, p0, Lid/desk/launcher/NotifAccess$4;->val$d:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 259
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/NotifAccess;->access$802(Lid/desk/launcher/NotifAccess;Z)Z

    .line 260
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/NotifAccess;->access$000(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess$CursorView;

    move-result-object v0

    .line 261
    .local v0, "v":Lid/desk/launcher/NotifAccess$CursorView;
    if-eqz v0, :cond_6

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$900(Lid/desk/launcher/NotifAccess;)Landroid/view/WindowManager;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 262
    :cond_0
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$1100(Lid/desk/launcher/NotifAccess;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v2}, Lid/desk/launcher/NotifAccess;->access$1000(Lid/desk/launcher/NotifAccess;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 263
    iget-boolean v1, p0, Lid/desk/launcher/NotifAccess$4;->val$d:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$1100(Lid/desk/launcher/NotifAccess;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v2}, Lid/desk/launcher/NotifAccess;->access$1000(Lid/desk/launcher/NotifAccess;)Ljava/lang/Runnable;

    move-result-object v2

    const-wide/16 v3, 0x5dc

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 264
    :cond_1
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 265
    .local v1, "dm":Landroid/util/DisplayMetrics;
    iget-object v2, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v2}, Lid/desk/launcher/NotifAccess;->access$900(Lid/desk/launcher/NotifAccess;)Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 266
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    .local v2, "W":F
    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v3, v3

    .local v3, "H":F
    iget-object v4, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v4}, Lid/desk/launcher/NotifAccess;->access$1200(Lid/desk/launcher/NotifAccess;)F

    move-result v4

    iget-object v5, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v5}, Lid/desk/launcher/NotifAccess;->access$1300(Lid/desk/launcher/NotifAccess;)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .local v4, "nx":F
    iget-object v5, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v5}, Lid/desk/launcher/NotifAccess;->access$1400(Lid/desk/launcher/NotifAccess;)F

    move-result v5

    iget-object v6, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v6}, Lid/desk/launcher/NotifAccess;->access$1500(Lid/desk/launcher/NotifAccess;)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 267
    .local v5, "ny":F
    iget-object v6, p0, Lid/desk/launcher/NotifAccess$4;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v6}, Lid/desk/launcher/NotifAccess;->access$900(Lid/desk/launcher/NotifAccess;)Landroid/view/WindowManager;

    move-result-object v6

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Display;->getRotation()I

    move-result v6

    .line 269
    .local v6, "rot":I
    const/4 v7, 0x1

    const/high16 v8, 0x3f800000    # 1.0f

    if-ne v6, v7, :cond_2

    mul-float v7, v5, v2

    .local v7, "sx":F
    sub-float v9, v8, v4

    mul-float/2addr v9, v3

    .local v9, "sy":F
    goto :goto_0

    .line 270
    .end local v7    # "sx":F
    .end local v9    # "sy":F
    :cond_2
    const/4 v7, 0x2

    if-ne v6, v7, :cond_3

    sub-float v7, v8, v4

    mul-float/2addr v7, v2

    .restart local v7    # "sx":F
    sub-float v9, v8, v5

    mul-float/2addr v9, v3

    .restart local v9    # "sy":F
    goto :goto_0

    .line 271
    .end local v7    # "sx":F
    .end local v9    # "sy":F
    :cond_3
    const/4 v7, 0x3

    if-ne v6, v7, :cond_4

    sub-float v7, v8, v5

    mul-float/2addr v7, v2

    .restart local v7    # "sx":F
    mul-float v9, v4, v3

    .restart local v9    # "sy":F
    goto :goto_0

    .line 272
    .end local v7    # "sx":F
    .end local v9    # "sy":F
    :cond_4
    mul-float v7, v4, v2

    .restart local v7    # "sx":F
    mul-float v9, v5, v3

    .line 273
    .restart local v9    # "sy":F
    :goto_0
    iput v7, v0, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iput v9, v0, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    .line 274
    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess$CursorView;->getAlpha()F

    move-result v10

    cmpg-float v10, v10, v8

    if-gez v10, :cond_5

    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess$CursorView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {v0, v8}, Lid/desk/launcher/NotifAccess$CursorView;->setAlpha(F)V

    .line 275
    :cond_5
    invoke-virtual {v0}, Lid/desk/launcher/NotifAccess$CursorView;->invalidate()V

    .line 276
    return-void

    .line 261
    .end local v1    # "dm":Landroid/util/DisplayMetrics;
    .end local v2    # "W":F
    .end local v3    # "H":F
    .end local v4    # "nx":F
    .end local v5    # "ny":F
    .end local v6    # "rot":I
    .end local v7    # "sx":F
    .end local v9    # "sy":F
    :cond_6
    :goto_1
    return-void
.end method
