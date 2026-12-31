.class Lid/desk/launcher/ScreenRec$2;
.super Ljava/lang/Object;
.source "ScreenRec.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/ScreenRec;->shakeStart(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private hits:I

.field private last:J

.field final synthetic this$0:Lid/desk/launcher/ScreenRec;

.field final synthetic val$thr:F


# direct methods
.method constructor <init>(Lid/desk/launcher/ScreenRec;F)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/ScreenRec;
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

    .line 170
    iput-object p1, p0, Lid/desk/launcher/ScreenRec$2;->this$0:Lid/desk/launcher/ScreenRec;

    iput p2, p0, Lid/desk/launcher/ScreenRec$2;->val$thr:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .param p1, "s"    # Landroid/hardware/Sensor;
    .param p2, "a"    # I

    .line 184
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 12
    .param p1, "e"    # Landroid/hardware/SensorEvent;

    .line 174
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .local v0, "x":F
    iget-object v2, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    .local v2, "y":F
    iget-object v4, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    .line 175
    .local v4, "z":F
    mul-float v5, v0, v0

    mul-float v6, v2, v2

    add-float/2addr v5, v6

    mul-float v6, v4, v4

    add-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v5, v5

    const v6, 0x411ce80a

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 176
    .local v5, "g":F
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 177
    .local v6, "now":J
    iget v8, p0, Lid/desk/launcher/ScreenRec$2;->val$thr:F

    cmpl-float v8, v5, v8

    if-lez v8, :cond_1

    .line 178
    iget-wide v8, p0, Lid/desk/launcher/ScreenRec$2;->last:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x384

    cmp-long v8, v8, v10

    if-lez v8, :cond_0

    iput v1, p0, Lid/desk/launcher/ScreenRec$2;->hits:I

    .line 179
    :cond_0
    iget v8, p0, Lid/desk/launcher/ScreenRec$2;->hits:I

    add-int/2addr v8, v3

    iput v8, p0, Lid/desk/launcher/ScreenRec$2;->hits:I

    .line 180
    iput-wide v6, p0, Lid/desk/launcher/ScreenRec$2;->last:J

    .line 181
    iget v3, p0, Lid/desk/launcher/ScreenRec$2;->hits:I

    const/4 v8, 0x3

    if-lt v3, v8, :cond_1

    iput v1, p0, Lid/desk/launcher/ScreenRec$2;->hits:I

    iget-object v1, p0, Lid/desk/launcher/ScreenRec$2;->this$0:Lid/desk/launcher/ScreenRec;

    invoke-virtual {v1}, Lid/desk/launcher/ScreenRec;->stopSelf()V

    .line 183
    :cond_1
    return-void
.end method
