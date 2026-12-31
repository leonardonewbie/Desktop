.class final Lid/desk/launcher/GameHud;
.super Ljava/lang/Object;
.source "GameHud.java"


# static fields
.field private static final ACCENT:I = -0xc4b2

.field private static final CARD:I = 0x14ffffff

.field private static final CROSS_COLORS:[I

.field private static final H:Landroid/os/Handler;

.field private static final MUTED:I = -0x655f4b

.field private static bDot:Landroid/widget/TextView;

.field private static bGap:Landroid/widget/TextView;

.field private static bOn:Landroid/widget/TextView;

.field private static bPlus:Landroid/widget/TextView;

.field private static bRing:Landroid/widget/TextView;

.field private static bubble:Landroid/widget/TextView;

.field private static colorBtns:[Landroid/widget/TextView;

.field private static cross:Landroid/view/View;

.field private static ctx:Landroid/content/Context;

.field private static panel:Landroid/widget/LinearLayout;

.field private static final tick:Ljava/lang/Runnable;

.field private static vBat:Landroid/widget/TextView;

.field private static vRam:Landroid/widget/TextView;

.field private static vTemp:Landroid/widget/TextView;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 30
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lid/desk/launcher/GameHud;->H:Landroid/os/Handler;

    .line 105
    const v0, -0xc42801

    const/4 v1, -0x1

    const v2, -0xc4b2

    const v3, -0xc60078

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    .line 236
    new-instance v0, Lid/desk/launcher/GameHud$5;

    invoke-direct {v0}, Lid/desk/launcher/GameHud$5;-><init>()V

    sput-object v0, Lid/desk/launcher/GameHud;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/widget/TextView;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->bubble:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$002(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0
    .param p0, "x0"    # Landroid/widget/TextView;

    .line 29
    sput-object p0, Lid/desk/launcher/GameHud;->bubble:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100()Landroid/content/Context;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$1000()Landroid/view/View;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$1002(Landroid/view/View;)Landroid/view/View;
    .locals 0
    .param p0, "x0"    # Landroid/view/View;

    .line 29
    sput-object p0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$102(Landroid/content/Context;)Landroid/content/Context;
    .locals 0
    .param p0, "x0"    # Landroid/content/Context;

    .line 29
    sput-object p0, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1100(F)I
    .locals 1
    .param p0, "x0"    # F

    .line 29
    invoke-static {p0}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v0

    return v0
.end method

.method static synthetic access$1200()V
    .locals 0

    .line 29
    invoke-static {}, Lid/desk/launcher/GameHud;->togglePanel()V

    return-void
.end method

.method static synthetic access$1300()V
    .locals 0

    .line 29
    invoke-static {}, Lid/desk/launcher/GameHud;->redraw()V

    return-void
.end method

.method static synthetic access$1400()Landroid/widget/TextView;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->vRam:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1500()Landroid/widget/TextView;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->vBat:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1600()Landroid/widget/TextView;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->vTemp:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$200()Landroid/view/WindowManager;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method static synthetic access$202(Landroid/view/WindowManager;)Landroid/view/WindowManager;
    .locals 0
    .param p0, "x0"    # Landroid/view/WindowManager;

    .line 29
    sput-object p0, Lid/desk/launcher/GameHud;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$300()V
    .locals 0

    .line 29
    invoke-static {}, Lid/desk/launcher/GameHud;->addBubble()V

    return-void
.end method

.method static synthetic access$400()Landroid/content/SharedPreferences;
    .locals 1

    .line 29
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500()V
    .locals 0

    .line 29
    invoke-static {}, Lid/desk/launcher/GameHud;->addCross()V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/Runnable;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->tick:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$700()Landroid/os/Handler;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->H:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$800()Landroid/widget/LinearLayout;
    .locals 1

    .line 29
    sget-object v0, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$802(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 0
    .param p0, "x0"    # Landroid/widget/LinearLayout;

    .line 29
    sput-object p0, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$900(Landroid/view/View;)V
    .locals 0
    .param p0, "x0"    # Landroid/view/View;

    .line 29
    invoke-static {p0}, Lid/desk/launcher/GameHud;->remove(Landroid/view/View;)V

    return-void
.end method

.method private static addBubble()V
    .locals 3

    .line 86
    const-string v0, "\ud83c\udfae"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/GameHud;->text(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    sput-object v0, Lid/desk/launcher/GameHud;->bubble:Landroid/widget/TextView;

    .line 87
    sget-object v0, Lid/desk/launcher/GameHud;->bubble:Landroid/widget/TextView;

    const/high16 v1, -0x67000000

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v1, v2}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 88
    const/4 v0, 0x0

    const/16 v1, 0x33

    const/4 v2, -0x2

    invoke-static {v2, v2, v0, v1}, Lid/desk/launcher/GameHud;->params(IIII)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 89
    .local v0, "p":Landroid/view/WindowManager$LayoutParams;
    const/high16 v1, 0x42b40000    # 90.0f

    invoke-static {v1}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 90
    sget-object v1, Lid/desk/launcher/GameHud;->bubble:Landroid/widget/TextView;

    new-instance v2, Lid/desk/launcher/GameHud$3;

    invoke-direct {v2, v0}, Lid/desk/launcher/GameHud$3;-><init>(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 101
    sget-object v1, Lid/desk/launcher/GameHud;->wm:Landroid/view/WindowManager;

    sget-object v2, Lid/desk/launcher/GameHud;->bubble:Landroid/widget/TextView;

    invoke-interface {v1, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    return-void
.end method

.method private static addCross()V
    .locals 7

    .line 256
    sget-object v0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    if-eqz v0, :cond_0

    return-void

    .line 257
    :cond_0
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "crossSize"

    const/16 v2, 0x18

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v0

    .line 258
    .local v0, "size":I
    invoke-static {}, Lid/desk/launcher/GameHud;->crossStyle()I

    move-result v1

    .local v1, "st":I
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    sget-object v3, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    const-string v4, "crossColor"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 259
    .local v2, "col":I
    new-instance v3, Lid/desk/launcher/GameHud$6;

    sget-object v4, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4, v2, v1}, Lid/desk/launcher/GameHud$6;-><init>(Landroid/content/Context;II)V

    sput-object v3, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    .line 296
    sget-object v3, Lid/desk/launcher/GameHud;->wm:Landroid/view/WindowManager;

    sget-object v4, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    const/16 v5, 0x310

    const/16 v6, 0x11

    invoke-static {v0, v0, v5, v6}, Lid/desk/launcher/GameHud;->params(IIII)Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    return-void
.end method

.method private static box(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2
    .param p0, "color"    # I
    .param p1, "radius"    # F

    .line 71
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 72
    .local v0, "g":Landroid/graphics/drawable/GradientDrawable;
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p1}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 73
    return-object v0
.end method

.method private static caption(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5
    .param p0, "s"    # Ljava/lang/String;

    .line 189
    const v0, -0x655f4b

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1, v0}, Lid/desk/launcher/GameHud;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .local v0, "t":Landroid/widget/TextView;
    const v2, 0x3e19999a    # 0.15f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v2

    invoke-static {v1}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v1, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private static column()Landroid/widget/LinearLayout;
    .locals 2

    .line 184
    invoke-static {}, Lid/desk/launcher/GameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .local v0, "l":Landroid/widget/LinearLayout;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private static crossStyle()I
    .locals 4

    .line 110
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "crossPlus"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "crossStyle"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private static dp(F)I
    .locals 1
    .param p0, "v"    # F

    .line 58
    sget-object v0, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method static hide()V
    .locals 2

    .line 50
    sget-object v0, Lid/desk/launcher/GameHud;->H:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/GameHud$2;

    invoke-direct {v1}, Lid/desk/launcher/GameHud$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 55
    return-void
.end method

.method private static label(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 2
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "size"    # F
    .param p2, "color"    # I

    .line 186
    new-instance v0, Landroid/widget/TextView;

    sget-object v1, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method static synthetic lambda$togglePanel$0(Landroid/view/View;)V
    .locals 0
    .param p0, "v"    # Landroid/view/View;

    .line 124
    invoke-static {}, Lid/desk/launcher/GameHud;->togglePanel()V

    return-void
.end method

.method static synthetic lambda$togglePanel$1(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 132
    const/16 v0, 0x32

    invoke-static {v0}, Lid/desk/launcher/GameHud;->light(I)V

    return-void
.end method

.method static synthetic lambda$togglePanel$10(ILandroid/view/View;)V
    .locals 3
    .param p0, "ci"    # I
    .param p1, "v"    # Landroid/view/View;

    .line 158
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    aget v1, v1, p0

    const-string v2, "crossColor"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lid/desk/launcher/GameHud;->redraw()V

    invoke-static {}, Lid/desk/launcher/GameHud;->paint()V

    return-void
.end method

.method static synthetic lambda$togglePanel$2(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 132
    const/16 v0, 0x46

    invoke-static {v0}, Lid/desk/launcher/GameHud;->light(I)V

    return-void
.end method

.method static synthetic lambda$togglePanel$3(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 132
    const/16 v0, 0x64

    invoke-static {v0}, Lid/desk/launcher/GameHud;->light(I)V

    return-void
.end method

.method static synthetic lambda$togglePanel$4(Landroid/view/View;)V
    .locals 3
    .param p0, "v"    # Landroid/view/View;

    .line 135
    invoke-static {}, Lid/desk/launcher/GameHud;->togglePanel()V

    .line 136
    sget-object v0, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 137
    return-void
.end method

.method static synthetic lambda$togglePanel$5(Landroid/view/View;)V
    .locals 3
    .param p0, "v"    # Landroid/view/View;

    .line 141
    sget-object v0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 142
    .local v0, "on":Z
    :goto_0
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cross"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 143
    if-eqz v0, :cond_1

    invoke-static {}, Lid/desk/launcher/GameHud;->addCross()V

    goto :goto_1

    :cond_1
    sget-object v1, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    invoke-static {v1}, Lid/desk/launcher/GameHud;->remove(Landroid/view/View;)V

    const/4 v1, 0x0

    sput-object v1, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    .line 144
    :goto_1
    invoke-static {}, Lid/desk/launcher/GameHud;->paint()V

    .line 145
    return-void
.end method

.method static synthetic lambda$togglePanel$6(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 147
    const/4 v0, 0x0

    invoke-static {v0}, Lid/desk/launcher/GameHud;->setStyle(I)V

    return-void
.end method

.method static synthetic lambda$togglePanel$7(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 148
    const/4 v0, 0x1

    invoke-static {v0}, Lid/desk/launcher/GameHud;->setStyle(I)V

    return-void
.end method

.method static synthetic lambda$togglePanel$8(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 150
    const/4 v0, 0x2

    invoke-static {v0}, Lid/desk/launcher/GameHud;->setStyle(I)V

    return-void
.end method

.method static synthetic lambda$togglePanel$9(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 151
    const/4 v0, 0x3

    invoke-static {v0}, Lid/desk/launcher/GameHud;->setStyle(I)V

    return-void
.end method

.method private static light(I)V
    .locals 3
    .param p0, "pct"    # I

    .line 302
    sget-object v0, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 303
    sget-object v0, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness"

    invoke-static {p0}, Lid/desk/launcher/Brightness;->toRaw(I)I

    move-result v2

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 304
    :cond_0
    return-void
.end method

.method private static paint()V
    .locals 9

    .line 216
    sget-object v0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 217
    .local v0, "on":Z
    :goto_0
    sget-object v3, Lid/desk/launcher/GameHud;->bOn:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v4, "\u25cf  Aktif"

    goto :goto_1

    :cond_1
    const-string v4, "\u25cb  Mati"

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    sget-object v3, Lid/desk/launcher/GameHud;->bOn:Landroid/widget/TextView;

    const v4, -0xc4b2

    const v5, 0x14ffffff

    if-eqz v0, :cond_2

    move v6, v4

    goto :goto_2

    :cond_2
    move v6, v5

    :goto_2
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v6, v7}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 219
    invoke-static {}, Lid/desk/launcher/GameHud;->crossStyle()I

    move-result v3

    .line 220
    .local v3, "st":I
    sget-object v6, Lid/desk/launcher/GameHud;->bRing:Landroid/widget/TextView;

    if-nez v3, :cond_3

    move v8, v4

    goto :goto_3

    :cond_3
    move v8, v5

    :goto_3
    invoke-static {v8, v7}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    sget-object v6, Lid/desk/launcher/GameHud;->bPlus:Landroid/widget/TextView;

    if-ne v3, v2, :cond_4

    move v2, v4

    goto :goto_4

    :cond_4
    move v2, v5

    :goto_4
    invoke-static {v2, v7}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    sget-object v2, Lid/desk/launcher/GameHud;->bDot:Landroid/widget/TextView;

    const/4 v6, 0x2

    if-ne v3, v6, :cond_5

    move v6, v4

    goto :goto_5

    :cond_5
    move v6, v5

    :goto_5
    invoke-static {v6, v7}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 223
    sget-object v2, Lid/desk/launcher/GameHud;->bGap:Landroid/widget/TextView;

    const/4 v6, 0x3

    if-ne v3, v6, :cond_6

    goto :goto_6

    :cond_6
    move v4, v5

    :goto_6
    invoke-static {v4, v7}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 224
    sget-object v2, Lid/desk/launcher/GameHud;->colorBtns:[Landroid/widget/TextView;

    if-eqz v2, :cond_8

    .line 225
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    sget-object v4, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    aget v1, v4, v1

    const-string v4, "crossColor"

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 226
    .local v1, "cur":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_7
    sget-object v4, Lid/desk/launcher/GameHud;->colorBtns:[Landroid/widget/TextView;

    array-length v4, v4

    if-ge v2, v4, :cond_8

    .line 227
    sget-object v4, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    aget v4, v4, v2

    invoke-static {v4, v7}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    .line 228
    .local v4, "g":Landroid/graphics/drawable/GradientDrawable;
    sget-object v5, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    aget v5, v5, v2

    if-ne v5, v1, :cond_7

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 229
    :cond_7
    sget-object v5, Lid/desk/launcher/GameHud;->colorBtns:[Landroid/widget/TextView;

    aget-object v5, v5, v2

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    .end local v4    # "g":Landroid/graphics/drawable/GradientDrawable;
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 232
    .end local v1    # "cur":I
    .end local v2    # "i":I
    :cond_8
    return-void
.end method

.method private static params(IIII)Landroid/view/WindowManager$LayoutParams;
    .locals 7
    .param p0, "w"    # I
    .param p1, "h"    # I
    .param p2, "flags"    # I
    .param p3, "gravity"    # I

    .line 62
    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    or-int/lit8 v4, p2, 0x8

    const/4 v5, -0x3

    const/16 v3, 0x7f0

    move-object v0, v6

    move v1, p0

    move v2, p1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 65
    .local v0, "p":Landroid/view/WindowManager$LayoutParams;
    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 66
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 67
    :cond_0
    return-object v0
.end method

.method private static pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 3
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "click"    # Landroid/view/View$OnClickListener;

    .line 192
    const/high16 v0, 0x41500000    # 13.0f

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Lid/desk/launcher/GameHud;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .local v0, "t":Landroid/widget/TextView;
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0x14ffffff

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 57
    sget-object v0, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    const-string v1, "gamemode"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static redraw()V
    .locals 1

    .line 234
    sget-object v0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    invoke-static {v0}, Lid/desk/launcher/GameHud;->remove(Landroid/view/View;)V

    const/4 v0, 0x0

    sput-object v0, Lid/desk/launcher/GameHud;->cross:Landroid/view/View;

    invoke-static {}, Lid/desk/launcher/GameHud;->addCross()V

    :cond_0
    return-void
.end method

.method private static remove(Landroid/view/View;)V
    .locals 1
    .param p0, "v"    # Landroid/view/View;

    .line 59
    if-eqz p0, :cond_0

    :try_start_0
    sget-object v0, Lid/desk/launcher/GameHud;->wm:Landroid/view/WindowManager;

    invoke-interface {v0, p0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method private static row()Landroid/widget/LinearLayout;
    .locals 2

    .line 183
    new-instance v0, Landroid/widget/LinearLayout;

    sget-object v1, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static varargs segment([Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .locals 6
    .param p0, "items"    # [Landroid/widget/TextView;

    .line 195
    invoke-static {}, Lid/desk/launcher/GameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 196
    .local v0, "l":Landroid/widget/LinearLayout;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 197
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42200000    # 40.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 198
    .local v2, "p":Landroid/widget/LinearLayout$LayoutParams;
    if-nez v1, :cond_0

    move v3, v5

    goto :goto_1

    :cond_0
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v3

    :goto_1
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v4

    invoke-virtual {v2, v3, v5, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 199
    aget-object v3, p0, v1

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    .end local v2    # "p":Landroid/widget/LinearLayout$LayoutParams;
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 201
    .end local v1    # "i":I
    :cond_1
    return-object v0
.end method

.method private static setStyle(I)V
    .locals 3
    .param p0, "s"    # I

    .line 233
    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "crossStyle"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "crossPlus"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lid/desk/launcher/GameHud;->redraw()V

    invoke-static {}, Lid/desk/launcher/GameHud;->paint()V

    return-void
.end method

.method static show()V
    .locals 2

    .line 38
    sget-object v0, Lid/desk/launcher/GameHud;->H:Landroid/os/Handler;

    new-instance v1, Lid/desk/launcher/GameHud$1;

    invoke-direct {v1}, Lid/desk/launcher/GameHud$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 47
    return-void
.end method

.method private static stat(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6
    .param p0, "parent"    # Landroid/widget/LinearLayout;
    .param p1, "name"    # Ljava/lang/String;

    .line 204
    invoke-static {}, Lid/desk/launcher/GameHud;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .local v0, "c":Landroid/widget/LinearLayout;
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, 0x14ffffff

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Lid/desk/launcher/GameHud;->box(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v2}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v3

    invoke-static {v2}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 205
    const/high16 v2, 0x41880000    # 17.0f

    const/4 v3, -0x1

    const-string v5, "-"

    invoke-static {v5, v2, v3}, Lid/desk/launcher/GameHud;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .local v2, "v":Landroid/widget/TextView;
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 206
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v3, 0x41100000    # 9.0f

    const v5, -0x655f4b

    invoke-static {p1, v3, v5}, Lid/desk/launcher/GameHud;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-ge v3, v5, :cond_0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setGravity(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 208
    .end local v3    # "i":I
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 209
    .local v1, "p":Landroid/widget/LinearLayout$LayoutParams;
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v4

    :goto_1
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 210
    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    return-object v2
.end method

.method private static text(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "click"    # Landroid/view/View$OnClickListener;

    .line 77
    new-instance v0, Landroid/widget/TextView;

    sget-object v1, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 78
    .local v0, "t":Landroid/widget/TextView;
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 79
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v1}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v4

    invoke-static {v1}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v1

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 80
    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    :cond_0
    return-object v0
.end method

.method private static togglePanel()V
    .locals 16

    .line 113
    sget-object v0, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    sget-object v0, Lid/desk/launcher/GameHud;->H:Landroid/os/Handler;

    sget-object v1, Lid/desk/launcher/GameHud;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lid/desk/launcher/GameHud;->remove(Landroid/view/View;)V

    const/4 v0, 0x0

    sput-object v0, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    return-void

    .line 114
    :cond_0
    invoke-static {}, Lid/desk/launcher/GameHud;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    sput-object v0, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    .line 115
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0xae4e1d2

    const v3, -0xaf2f1ea

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 116
    .local v0, "bg":Landroid/graphics/drawable/GradientDrawable;
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v1}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v2

    const v3, 0x66ff3b4e

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 117
    sget-object v2, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 118
    sget-object v2, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v5}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v5

    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v7}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 120
    const-string v2, "\ud83c\udfae  GAME PANEL"

    const/high16 v4, 0x41700000    # 15.0f

    const/4 v5, -0x1

    invoke-static {v2, v4, v5}, Lid/desk/launcher/GameHud;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 121
    .local v2, "title":Landroid/widget/TextView;
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v4, 0x3df5c28f    # 0.12f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 122
    invoke-static {}, Lid/desk/launcher/GameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 123
    .local v4, "head":Landroid/widget/LinearLayout;
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42080000    # 34.0f

    invoke-static {v7}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-direct {v6, v8, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance v1, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda0;-><init>()V

    const-string v6, "\u2715"

    invoke-static {v6, v1}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-static {v7}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v9

    const/high16 v10, 0x42000000    # 32.0f

    invoke-static {v10}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v10

    invoke-direct {v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    sget-object v1, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    invoke-static {}, Lid/desk/launcher/GameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .local v1, "cols":Landroid/widget/LinearLayout;
    invoke-static {}, Lid/desk/launcher/GameHud;->column()Landroid/widget/LinearLayout;

    move-result-object v6

    .local v6, "left":Landroid/widget/LinearLayout;
    invoke-static {}, Lid/desk/launcher/GameHud;->column()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 128
    .local v9, "right":Landroid/widget/LinearLayout;
    invoke-static {}, Lid/desk/launcher/GameHud;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 129
    .local v10, "stats":Landroid/widget/LinearLayout;
    const-string v11, "BATERAI"

    invoke-static {v10, v11}, Lid/desk/launcher/GameHud;->stat(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->vBat:Landroid/widget/TextView;

    const-string v11, "SUHU"

    invoke-static {v10, v11}, Lid/desk/launcher/GameHud;->stat(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->vTemp:Landroid/widget/TextView;

    const-string v11, "RAM BEBAS"

    invoke-static {v10, v11}, Lid/desk/launcher/GameHud;->stat(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->vRam:Landroid/widget/TextView;

    .line 130
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    const-string v11, "KECERAHAN"

    invoke-static {v11}, Lid/desk/launcher/GameHud;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    const/4 v11, 0x3

    new-array v11, v11, [Landroid/widget/TextView;

    new-instance v12, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda3;

    invoke-direct {v12}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda3;-><init>()V

    const-string v13, "50%"

    invoke-static {v13, v12}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    aput-object v12, v11, v8

    new-instance v12, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda4;

    invoke-direct {v12}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda4;-><init>()V

    const-string v13, "70%"

    invoke-static {v13, v12}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    const/4 v13, 0x1

    aput-object v12, v11, v13

    new-instance v12, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda5;

    invoke-direct {v12}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda5;-><init>()V

    const-string v14, "100%"

    invoke-static {v14, v12}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    const/4 v14, 0x2

    aput-object v12, v11, v14

    invoke-static {v11}, Lid/desk/launcher/GameHud;->segment([Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    const-string v11, "PINTASAN"

    invoke-static {v11}, Lid/desk/launcher/GameHud;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    new-array v11, v13, [Landroid/widget/TextView;

    new-instance v12, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda6;

    invoke-direct {v12}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda6;-><init>()V

    const-string v15, "\u2699  Setelan HP"

    invoke-static {v15, v12}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    aput-object v12, v11, v8

    invoke-static {v11}, Lid/desk/launcher/GameHud;->segment([Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    const-string v11, "CROSSHAIR"

    invoke-static {v11}, Lid/desk/launcher/GameHud;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v11, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda7;

    invoke-direct {v11}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda7;-><init>()V

    const-string v12, ""

    invoke-static {v12, v11}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->bOn:Landroid/widget/TextView;

    .line 146
    new-array v11, v13, [Landroid/widget/TextView;

    sget-object v15, Lid/desk/launcher/GameHud;->bOn:Landroid/widget/TextView;

    aput-object v15, v11, v8

    invoke-static {v11}, Lid/desk/launcher/GameHud;->segment([Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 147
    new-instance v11, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda8;

    invoke-direct {v11}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda8;-><init>()V

    const-string v15, "\u25ef  Lingkaran"

    invoke-static {v15, v11}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->bRing:Landroid/widget/TextView;

    .line 148
    new-instance v11, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda9;

    invoke-direct {v11}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda9;-><init>()V

    const-string v15, "\u2295  Plus"

    invoke-static {v15, v11}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->bPlus:Landroid/widget/TextView;

    .line 149
    new-array v11, v14, [Landroid/widget/TextView;

    sget-object v15, Lid/desk/launcher/GameHud;->bRing:Landroid/widget/TextView;

    aput-object v15, v11, v8

    sget-object v15, Lid/desk/launcher/GameHud;->bPlus:Landroid/widget/TextView;

    aput-object v15, v11, v13

    invoke-static {v11}, Lid/desk/launcher/GameHud;->segment([Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    new-instance v11, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda10;

    invoke-direct {v11}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda10;-><init>()V

    const-string v15, "\u25cf  Titik"

    invoke-static {v15, v11}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->bDot:Landroid/widget/TextView;

    .line 151
    new-instance v11, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda1;

    invoke-direct {v11}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda1;-><init>()V

    const-string v15, "\u229e  Silang"

    invoke-static {v15, v11}, Lid/desk/launcher/GameHud;->pill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    sput-object v11, Lid/desk/launcher/GameHud;->bGap:Landroid/widget/TextView;

    .line 152
    new-array v11, v14, [Landroid/widget/TextView;

    sget-object v14, Lid/desk/launcher/GameHud;->bDot:Landroid/widget/TextView;

    aput-object v14, v11, v8

    sget-object v14, Lid/desk/launcher/GameHud;->bGap:Landroid/widget/TextView;

    aput-object v14, v11, v13

    invoke-static {v11}, Lid/desk/launcher/GameHud;->segment([Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    const-string v11, "WARNA"

    invoke-static {v11}, Lid/desk/launcher/GameHud;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    sget-object v11, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    array-length v11, v11

    new-array v11, v11, [Landroid/widget/TextView;

    sput-object v11, Lid/desk/launcher/GameHud;->colorBtns:[Landroid/widget/TextView;

    .line 155
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_0
    sget-object v13, Lid/desk/launcher/GameHud;->CROSS_COLORS:[I

    array-length v13, v13

    if-ge v11, v13, :cond_1

    .line 156
    move v13, v11

    .line 157
    .local v13, "ci":I
    const/high16 v14, 0x41500000    # 13.0f

    invoke-static {v12, v14, v5}, Lid/desk/launcher/GameHud;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v14

    .line 158
    .local v14, "cb":Landroid/widget/TextView;
    new-instance v15, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda2;

    invoke-direct {v15, v13}, Lid/desk/launcher/GameHud$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    sget-object v15, Lid/desk/launcher/GameHud;->colorBtns:[Landroid/widget/TextView;

    aput-object v14, v15, v11

    .line 155
    .end local v13    # "ci":I
    .end local v14    # "cb":Landroid/widget/TextView;
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 161
    .end local v11    # "i":I
    :cond_1
    sget-object v11, Lid/desk/launcher/GameHud;->colorBtns:[Landroid/widget/TextView;

    invoke-static {v11}, Lid/desk/launcher/GameHud;->segment([Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    const-string v11, "UKURAN"

    invoke-static {v11}, Lid/desk/launcher/GameHud;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    new-instance v11, Landroid/widget/SeekBar;

    sget-object v12, Lid/desk/launcher/GameHud;->ctx:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 164
    .local v11, "bar":Landroid/widget/SeekBar;
    const/16 v12, 0x48

    invoke-virtual {v11, v12}, Landroid/widget/SeekBar;->setMax(I)V

    invoke-static {}, Lid/desk/launcher/GameHud;->prefs()Landroid/content/SharedPreferences;

    move-result-object v12

    const-string v13, "crossSize"

    const/16 v14, 0x18

    invoke-interface {v12, v13, v14}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v12

    add-int/lit8 v12, v12, -0x8

    invoke-virtual {v11, v12}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 165
    const v12, -0xc4b2

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    invoke-static {v12}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 166
    new-instance v12, Lid/desk/launcher/GameHud$4;

    invoke-direct {v12}, Lid/desk/launcher/GameHud$4;-><init>()V

    invoke-virtual {v11, v12}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 171
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v7}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v7

    invoke-direct {v12, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x437a0000    # 250.0f

    invoke-static {v7}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v7

    const/4 v12, -0x2

    invoke-direct {v5, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x43660000    # 230.0f

    invoke-static {v7}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v7

    invoke-direct {v5, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 175
    .local v5, "rp":Landroid/widget/LinearLayout$LayoutParams;
    invoke-static {v3}, Lid/desk/launcher/GameHud;->dp(F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 176
    invoke-virtual {v1, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    sget-object v3, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 178
    invoke-static {}, Lid/desk/launcher/GameHud;->paint()V

    .line 179
    sget-object v3, Lid/desk/launcher/GameHud;->wm:Landroid/view/WindowManager;

    sget-object v7, Lid/desk/launcher/GameHud;->panel:Landroid/widget/LinearLayout;

    const/16 v13, 0x11

    invoke-static {v12, v12, v8, v13}, Lid/desk/launcher/GameHud;->params(IIII)Landroid/view/WindowManager$LayoutParams;

    move-result-object v8

    invoke-interface {v3, v7, v8}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    sget-object v3, Lid/desk/launcher/GameHud;->tick:Ljava/lang/Runnable;

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 181
    return-void
.end method
