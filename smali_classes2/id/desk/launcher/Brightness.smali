.class final Lid/desk/launcher/Brightness;
.super Ljava/lang/Object;
.source "Brightness.java"


# static fields
.field private static final A:D = 0.17883277

.field private static final B:D = 0.28466892

.field private static final C:D = 0.55991073

.field private static final R:D = 0.5


# direct methods
.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static res(Ljava/lang/String;I)I
    .locals 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "def"    # I

    .line 10
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 11
    .local v0, "r":Landroid/content/res/Resources;
    const-string v1, "integer"

    const-string v2, "android"

    invoke-virtual {v0, p0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 12
    .local v1, "id":I
    if-nez v1, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    :goto_0
    return v2
.end method

.method static toPercent(I)I
    .locals 13
    .param p0, "raw"    # I

    .line 23
    const-string v0, "config_screenBrightnessSettingMinimum"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lid/desk/launcher/Brightness;->res(Ljava/lang/String;I)I

    move-result v0

    .local v0, "min":I
    const-string v2, "config_screenBrightnessSettingMaximum"

    const/16 v3, 0xff

    invoke-static {v2, v3}, Lid/desk/launcher/Brightness;->res(Ljava/lang/String;I)I

    move-result v2

    .line 24
    .local v2, "max":I
    sub-int v3, p0, v0

    int-to-double v3, v3

    sub-int v5, v2, v0

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-double v5, v1

    div-double/2addr v3, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    const-wide/high16 v9, 0x4028000000000000L    # 12.0

    mul-double/2addr v3, v9

    .line 25
    .local v3, "x":D
    cmpg-double v1, v3, v5

    if-gtz v1, :cond_0

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v9, v11

    goto :goto_0

    :cond_0
    const-wide v9, 0x3fd23803fd659be6L    # 0.28466892

    sub-double v9, v3, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->log(D)D

    move-result-wide v9

    const-wide v11, 0x3fc6e3fe014d320dL    # 0.17883277

    mul-double/2addr v9, v11

    const-wide v11, 0x3fe1eac9e840f18dL    # 0.55991073

    add-double/2addr v9, v11

    .line 26
    .local v9, "n":D
    :goto_0
    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v1, v5

    return v1
.end method

.method static toRaw(I)I
    .locals 14
    .param p0, "pct"    # I

    .line 16
    const-string v0, "config_screenBrightnessSettingMinimum"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lid/desk/launcher/Brightness;->res(Ljava/lang/String;I)I

    move-result v0

    .local v0, "min":I
    const-string v1, "config_screenBrightnessSettingMaximum"

    const/16 v2, 0xff

    invoke-static {v1, v2}, Lid/desk/launcher/Brightness;->res(Ljava/lang/String;I)I

    move-result v1

    .line 17
    .local v1, "max":I
    int-to-double v2, p0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    .line 18
    .local v2, "n":D
    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpg-double v6, v2, v4

    if-gtz v6, :cond_0

    div-double v6, v2, v4

    div-double v4, v2, v4

    mul-double/2addr v6, v4

    goto :goto_0

    :cond_0
    const-wide v4, 0x3fe1eac9e840f18dL    # 0.55991073

    sub-double v4, v2, v4

    const-wide v6, 0x3fc6e3fe014d320dL    # 0.17883277

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    const-wide v6, 0x3fd23803fd659be6L    # 0.28466892

    add-double/2addr v6, v4

    :goto_0
    move-wide v4, v6

    .line 19
    .local v4, "x":D
    int-to-double v6, v0

    sub-int v8, v1, v0

    int-to-double v8, v8

    const-wide/high16 v10, 0x4028000000000000L    # 12.0

    div-double v10, v4, v10

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v10

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v6, v6

    return v6
.end method
