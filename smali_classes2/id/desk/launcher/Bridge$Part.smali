.class Lid/desk/launcher/Bridge$Part;
.super Ljava/io/FilterInputStream;
.source "Bridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/desk/launcher/Bridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Part"
.end annotation


# instance fields
.field private left:J


# direct methods
.method constructor <init>(Ljava/io/InputStream;J)V
    .locals 0
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "n"    # J

    .line 2462
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    iput-wide p2, p0, Lid/desk/launcher/Bridge$Part;->left:J

    return-void
.end method


# virtual methods
.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2464
    iget-wide v0, p0, Lid/desk/launcher/Bridge$Part;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 2465
    :cond_0
    invoke-super {p0}, Ljava/io/FilterInputStream;->read()I

    move-result v0

    .line 2466
    .local v0, "b":I
    if-ltz v0, :cond_1

    iget-wide v1, p0, Lid/desk/launcher/Bridge$Part;->left:J

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lid/desk/launcher/Bridge$Part;->left:J

    .line 2467
    :cond_1
    return v0
.end method

.method public read([BII)I
    .locals 5
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "n"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2470
    iget-wide v0, p0, Lid/desk/launcher/Bridge$Part;->left:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 2471
    :cond_0
    int-to-long v0, p3

    iget-wide v2, p0, Lid/desk/launcher/Bridge$Part;->left:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    invoke-super {p0, p1, p2, v0}, Ljava/io/FilterInputStream;->read([BII)I

    move-result v0

    .line 2472
    .local v0, "c":I
    if-lez v0, :cond_1

    iget-wide v1, p0, Lid/desk/launcher/Bridge$Part;->left:J

    int-to-long v3, v0

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lid/desk/launcher/Bridge$Part;->left:J

    .line 2473
    :cond_1
    return v0
.end method
