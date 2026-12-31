.class Lid/desk/launcher/NotifAccess$CursorView;
.super Landroid/view/View;
.source "NotifAccess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/NotifAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CursorView"
.end annotation


# instance fields
.field cx:F

.field cy:F

.field private final fill:Landroid/graphics/Paint;

.field k:F

.field private final line:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "c"    # Landroid/content/Context;

    .line 110
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 106
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->fill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->line:Landroid/graphics/Paint;

    .line 107
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    .line 108
    const/high16 v0, -0x3cb80000    # -200.0f

    iput v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iput v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->k:F

    .line 111
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->fill:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->fill:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 112
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->line:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->line:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->line:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 114
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    const v1, 0x40933333    # 4.6f

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    const v1, 0x40f33333    # 7.6f

    const v3, 0x419ccccd    # 19.6f

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 115
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    const v1, 0x41233333    # 10.2f

    const v3, 0x41933333    # 18.4f

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    const v1, 0x40e66666    # 7.2f

    const v3, 0x413e6666    # 11.9f

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 116
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3
    .param p1, "c"    # Landroid/graphics/Canvas;

    .line 118
    invoke-virtual {p0}, Lid/desk/launcher/NotifAccess$CursorView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iget v1, p0, Lid/desk/launcher/NotifAccess$CursorView;->k:F

    mul-float/2addr v0, v1

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v1

    .line 119
    .local v0, "d":F
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget v1, p0, Lid/desk/launcher/NotifAccess$CursorView;->cx:F

    iget v2, p0, Lid/desk/launcher/NotifAccess$CursorView;->cy:F

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 120
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$CursorView;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$CursorView;->path:Landroid/graphics/Path;

    iget-object v2, p0, Lid/desk/launcher/NotifAccess$CursorView;->line:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 121
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 122
    return-void
.end method
