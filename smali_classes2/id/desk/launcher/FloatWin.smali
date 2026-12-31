.class final Lid/desk/launcher/FloatWin;
.super Ljava/lang/Object;
.source "FloatWin.java"


# static fields
.field private static final FREEFORM:I = 0x5


# direct methods
.method constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static freeformReady(Landroid/content/Context;)Z
    .locals 3
    .param p0, "c"    # Landroid/content/Context;

    .line 27
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.freeform_window_management"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 28
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enable_freeform_support"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v2, 0x1

    .line 27
    :cond_1
    return v2
.end method

.method static open(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "in"    # Landroid/content/Intent;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "mode"    # Ljava/lang/String;

    .line 55
    invoke-static {p0, p2, p3}, Lid/desk/launcher/FloatWin;->options(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 56
    .local v0, "b":Landroid/os/Bundle;
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 57
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 58
    invoke-static {p0, p2}, Lid/desk/launcher/FloatWin;->remember(Landroid/content/Context;Ljava/lang/String;)V

    .line 59
    return-void
.end method

.method static open(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "mode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 49
    .local v0, "in":Landroid/content/Intent;
    if-eqz v0, :cond_0

    .line 50
    invoke-static {p0, v0, p1, p2}, Lid/desk/launcher/FloatWin;->open(Landroid/content/Context;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    return-void

    .line 49
    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Aplikasi tidak bisa dibuka"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static options(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;
    .locals 17
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "mode"    # Ljava/lang/String;

    .line 68
    move-object/from16 v0, p2

    invoke-static/range {p0 .. p0}, Lid/desk/launcher/FloatWin;->slots(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 69
    .local v1, "s":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v2, p1

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 70
    .local v3, "slot":I
    if-gez v3, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    .line 72
    :cond_0
    new-instance v4, Landroid/util/DisplayMetrics;

    invoke-direct {v4}, Landroid/util/DisplayMetrics;-><init>()V

    .line 73
    .local v4, "m":Landroid/util/DisplayMetrics;
    const-string v5, "window"

    move-object/from16 v6, p0

    invoke-virtual {v6, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager;

    invoke-interface {v5}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 74
    iget v5, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    .local v5, "w":I
    iget v7, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 75
    .local v7, "h":I
    div-int/lit8 v8, v7, 0x14

    .local v8, "top":I
    div-int/lit8 v9, v7, 0x8

    sub-int v9, v7, v9

    .line 77
    .local v9, "bottom":I
    const-string v10, "max"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x5

    if-eqz v10, :cond_1

    new-instance v10, Landroid/graphics/Rect;

    invoke-direct {v10, v11, v8, v5, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .local v10, "r":Landroid/graphics/Rect;
    goto :goto_0

    .line 78
    .end local v10    # "r":Landroid/graphics/Rect;
    :cond_1
    const-string v10, "left"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    new-instance v10, Landroid/graphics/Rect;

    div-int/lit8 v13, v5, 0x2

    invoke-direct {v10, v11, v8, v13, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .restart local v10    # "r":Landroid/graphics/Rect;
    goto :goto_0

    .line 79
    .end local v10    # "r":Landroid/graphics/Rect;
    :cond_2
    const-string v10, "right"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    new-instance v10, Landroid/graphics/Rect;

    div-int/lit8 v11, v5, 0x2

    invoke-direct {v10, v11, v8, v5, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .restart local v10    # "r":Landroid/graphics/Rect;
    goto :goto_0

    .line 80
    .end local v10    # "r":Landroid/graphics/Rect;
    :cond_3
    const-string v10, "small"

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    new-instance v10, Landroid/graphics/Rect;

    div-int/lit8 v11, v5, 0x3

    div-int/lit8 v13, v7, 0x5

    div-int/lit8 v14, v5, 0x3

    mul-int/lit8 v15, v5, 0x3

    div-int/lit8 v15, v15, 0xa

    add-int/2addr v14, v15

    div-int/lit8 v15, v7, 0x5

    mul-int/lit8 v16, v7, 0x3

    div-int/lit8 v16, v16, 0x5

    add-int v15, v15, v16

    invoke-direct {v10, v11, v13, v14, v15}, Landroid/graphics/Rect;-><init>(IIII)V

    .restart local v10    # "r":Landroid/graphics/Rect;
    goto :goto_0

    .line 82
    .end local v10    # "r":Landroid/graphics/Rect;
    :cond_4
    mul-int/lit8 v10, v5, 0x2

    div-int/2addr v10, v12

    .local v10, "ww":I
    sub-int v11, v5, v10

    rem-int/lit8 v13, v3, 0x5

    mul-int/2addr v11, v13

    div-int/lit8 v11, v11, 0x4

    .local v11, "x":I
    rem-int/lit8 v13, v3, 0x2

    mul-int/2addr v13, v7

    div-int/lit8 v13, v13, 0xe

    add-int/2addr v13, v8

    .line 83
    .local v13, "y":I
    new-instance v14, Landroid/graphics/Rect;

    add-int v15, v11, v10

    mul-int/lit8 v16, v7, 0x7

    div-int/lit8 v16, v16, 0xa

    add-int v12, v13, v16

    invoke-direct {v14, v11, v13, v15, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v12, v14

    move-object v10, v12

    .line 86
    .end local v11    # "x":I
    .end local v13    # "y":I
    .local v10, "r":Landroid/graphics/Rect;
    :goto_0
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v11

    .line 87
    .local v11, "o":Landroid/app/ActivityOptions;
    invoke-virtual {v11, v10}, Landroid/app/ActivityOptions;->setLaunchBounds(Landroid/graphics/Rect;)Landroid/app/ActivityOptions;

    .line 88
    invoke-virtual {v11}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v12

    .line 89
    .local v12, "b":Landroid/os/Bundle;
    const-string v13, "android.activity.windowingMode"

    const/4 v14, 0x5

    invoke-virtual {v12, v13, v14}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 90
    return-object v12
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    .param p0, "c"    # Landroid/content/Context;

    .line 23
    const-string v0, "float"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static remember(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;

    .line 62
    invoke-static {p0}, Lid/desk/launcher/FloatWin;->slots(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 63
    .local v0, "s":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v0}, Lid/desk/launcher/FloatWin;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 64
    :cond_0
    return-void
.end method

.method private static save(Landroid/content/Context;Ljava/util/List;)V
    .locals 5
    .param p0, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 41
    .local p1, "s":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 42
    .local v0, "b":Ljava/lang/StringBuilder;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .local v2, "x":Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 43
    .end local v2    # "x":Ljava/lang/String;
    :cond_0
    invoke-static {p0}, Lid/desk/launcher/FloatWin;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "slots"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    return-void
.end method

.method static slots(Landroid/content/Context;)Ljava/util/List;
    .locals 6
    .param p0, "c"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 34
    .local v0, "out":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {p0}, Lid/desk/launcher/FloatWin;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "slots"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 35
    .local v4, "x":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    .end local v4    # "x":Ljava/lang/String;
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 37
    :cond_1
    return-object v0
.end method
