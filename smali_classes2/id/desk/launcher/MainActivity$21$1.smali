.class Lid/desk/launcher/MainActivity$21$1;
.super Landroid/webkit/WebView;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$21;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$21;Landroid/content/Context;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$21;
    .param p2, "arg0"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 470
    iput-object p1, p0, Lid/desk/launcher/MainActivity$21$1;->this$1:Lid/desk/launcher/MainActivity$21;

    invoke-direct {p0, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7
    .param p1, "e"    # Landroid/view/MotionEvent;

    .line 473
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity$21$1;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 474
    .local v0, "c":Landroid/graphics/Rect;
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-gez v2, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    :cond_0
    return v1

    .line 476
    :cond_1
    invoke-virtual {p0}, Lid/desk/launcher/MainActivity$21$1;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v2, v3

    .line 477
    .local v2, "g":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    cmpg-float v3, v3, v2

    const/4 v4, 0x1

    if-ltz v3, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p0}, Lid/desk/launcher/MainActivity$21$1;->getWidth()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v2

    cmpl-float v3, v3, v5

    if-ltz v3, :cond_2

    goto :goto_0

    :cond_2
    move v3, v1

    goto :goto_1

    :cond_3
    :goto_0
    move v3, v4

    .line 478
    .local v3, "cx":Z
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    cmpg-float v5, v5, v2

    if-ltz v5, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {p0}, Lid/desk/launcher/MainActivity$21$1;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v2

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_4

    goto :goto_2

    :cond_4
    move v4, v1

    .line 479
    .local v4, "cy":Z
    :cond_5
    :goto_2
    if-eqz v3, :cond_6

    if-eqz v4, :cond_6

    return v1

    .line 480
    :cond_6
    invoke-super {p0, p1}, Landroid/webkit/WebView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    return v1
.end method
