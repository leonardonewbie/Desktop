.class Lid/desk/launcher/NotifAccess$6;
.super Ljava/lang/Object;
.source "NotifAccess.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/NotifAccess;->retry(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/NotifAccess;

.field final synthetic val$clicks:I

.field final synthetic val$n:I


# direct methods
.method constructor <init>(Lid/desk/launcher/NotifAccess;II)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/NotifAccess;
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

    .line 532
    iput-object p1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    iput p2, p0, Lid/desk/launcher/NotifAccess$6;->val$n:I

    iput p3, p0, Lid/desk/launcher/NotifAccess$6;->val$clicks:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 534
    iget-object v0, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    iget v1, p0, Lid/desk/launcher/NotifAccess$6;->val$n:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt v1, v2, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-static {v0, v1}, Lid/desk/launcher/NotifAccess;->access$1600(Lid/desk/launcher/NotifAccess;Z)Z

    move-result v0

    .line 535
    .local v0, "hit":Z
    if-eqz v0, :cond_2

    .line 537
    iget v1, p0, Lid/desk/launcher/NotifAccess$6;->val$clicks:I

    if-ge v1, v4, :cond_1

    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    iget v2, p0, Lid/desk/launcher/NotifAccess$6;->val$n:I

    iget v3, p0, Lid/desk/launcher/NotifAccess$6;->val$clicks:I

    add-int/2addr v3, v4

    invoke-static {v1, v2, v3}, Lid/desk/launcher/NotifAccess;->access$1700(Lid/desk/launcher/NotifAccess;II)V

    return-void

    .line 538
    :cond_1
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    const-string v2, "Aplikasi lain ditutup (aplikasi yang digembok tetap ada)"

    invoke-static {v1, v2}, Lid/desk/launcher/NotifAccess;->access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V

    .line 539
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$1100(Lid/desk/launcher/NotifAccess;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lid/desk/launcher/NotifAccess$6$1;

    invoke-direct {v2, p0}, Lid/desk/launcher/NotifAccess$6$1;-><init>(Lid/desk/launcher/NotifAccess$6;)V

    const-wide/16 v3, 0x2bc

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 542
    :cond_2
    iget v1, p0, Lid/desk/launcher/NotifAccess$6;->val$clicks:I

    if-lez v1, :cond_3

    .line 544
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    const-string v2, "Aplikasi lain ditutup"

    invoke-static {v1, v2}, Lid/desk/launcher/NotifAccess;->access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V

    .line 545
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$1100(Lid/desk/launcher/NotifAccess;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lid/desk/launcher/NotifAccess$6$2;

    invoke-direct {v2, p0}, Lid/desk/launcher/NotifAccess$6$2;-><init>(Lid/desk/launcher/NotifAccess$6;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 548
    :cond_3
    iget v1, p0, Lid/desk/launcher/NotifAccess$6;->val$n:I

    const/4 v2, 0x7

    if-ge v1, v2, :cond_4

    .line 549
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    iget v2, p0, Lid/desk/launcher/NotifAccess$6;->val$n:I

    add-int/2addr v2, v4

    invoke-static {v1, v2, v3}, Lid/desk/launcher/NotifAccess;->access$1700(Lid/desk/launcher/NotifAccess;II)V

    goto :goto_1

    .line 551
    :cond_4
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lid/desk/launcher/NotifAccess;->performGlobalAction(I)Z

    .line 552
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    const-string v2, "Tombol tutup semua tidak ditemukan (mungkin Recents sudah kosong)"

    invoke-static {v1, v2}, Lid/desk/launcher/NotifAccess;->access$1800(Lid/desk/launcher/NotifAccess;Ljava/lang/String;)V

    .line 553
    iget-object v1, p0, Lid/desk/launcher/NotifAccess$6;->this$0:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/NotifAccess;->access$1900(Lid/desk/launcher/NotifAccess;)V

    .line 555
    :goto_1
    return-void
.end method
