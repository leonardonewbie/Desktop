.class Lid/desk/launcher/GameHud$6;
.super Landroid/view/View;
.source "GameHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/GameHud;->addCross()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$col:I

.field final synthetic val$st:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 0
    .param p1, "arg0"    # Landroid/content/Context;

    .line 259
    iput p2, p0, Lid/desk/launcher/GameHud$6;->val$col:I

    iput p3, p0, Lid/desk/launcher/GameHud$6;->val$st:I

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13
    .param p1, "c"    # Landroid/graphics/Canvas;

    .line 261
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 262
    .local v0, "p":Landroid/graphics/Paint;
    iget v1, p0, Lid/desk/launcher/GameHud$6;->val$col:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {v1}, Lid/desk/launcher/GameHud;->access$1100(F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->access$1100(F)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 263
    invoke-virtual {p0}, Lid/desk/launcher/GameHud$6;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v8, v2, v3

    .local v8, "x":F
    invoke-virtual {p0}, Lid/desk/launcher/GameHud$6;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v9, v2, v3

    .local v9, "y":F
    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->access$1100(F)I

    move-result v3

    int-to-float v3, v3

    sub-float v10, v2, v3

    .line 264
    .local v10, "r":F
    iget v2, p0, Lid/desk/launcher/GameHud$6;->val$st:I

    packed-switch v2, :pswitch_data_0

    .line 288
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 289
    invoke-virtual {p1, v8, v9, v10, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 290
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 291
    invoke-static {v1}, Lid/desk/launcher/GameHud;->access$1100(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v8, v9, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 270
    :pswitch_0
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 271
    const v2, 0x3eb33333    # 0.35f

    mul-float v11, v10, v2

    .local v11, "a":F
    move v12, v10

    .line 272
    .local v12, "b":F
    sub-float v3, v8, v12

    sub-float v5, v8, v11

    move-object v2, p1

    move v4, v9

    move v6, v9

    move-object v7, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 273
    add-float v3, v8, v11

    add-float v5, v8, v12

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 274
    sub-float v4, v9, v12

    sub-float v6, v9, v11

    move v3, v8

    move v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 275
    add-float v4, v9, v11

    add-float v6, v9, v12

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 276
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 277
    invoke-static {v1}, Lid/desk/launcher/GameHud;->access$1100(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v8, v9, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 278
    goto :goto_0

    .line 266
    .end local v11    # "a":F
    .end local v12    # "b":F
    :pswitch_1
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 267
    const/high16 v1, 0x40200000    # 2.5f

    invoke-static {v1}, Lid/desk/launcher/GameHud;->access$1100(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v8, v9, v1, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 268
    goto :goto_0

    .line 281
    :pswitch_2
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 282
    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v10

    .line 283
    .local v1, "a":F
    sub-float v3, v8, v1

    add-float v5, v8, v1

    move-object v2, p1

    move v4, v9

    move v6, v9

    move-object v7, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 284
    sub-float v4, v9, v1

    add-float v6, v9, v1

    move v3, v8

    move v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 285
    nop

    .line 294
    .end local v1    # "a":F
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
