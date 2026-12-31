.class Lid/desk/launcher/Term$4;
.super Ljava/lang/Object;
.source "Term.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Term;->start(III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Term;

.field final synthetic val$id:I

.field final synthetic val$p:Ljava/lang/Process;


# direct methods
.method constructor <init>(Lid/desk/launcher/Term;Ljava/lang/Process;I)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Term;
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

    .line 292
    iput-object p1, p0, Lid/desk/launcher/Term$4;->this$0:Lid/desk/launcher/Term;

    iput-object p2, p0, Lid/desk/launcher/Term$4;->val$p:Ljava/lang/Process;

    iput p3, p0, Lid/desk/launcher/Term$4;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 294
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    .line 296
    .local v0, "sent":Ljava/util/concurrent/Semaphore;
    :try_start_0
    iget-object v1, p0, Lid/desk/launcher/Term$4;->val$p:Ljava/lang/Process;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 297
    .local v1, "in":Ljava/io/InputStream;
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 298
    .local v2, "b":[B
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    move v4, v3

    .local v4, "n":I
    if-lez v3, :cond_0

    .line 299
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x1

    invoke-virtual {v0, v5, v6, v3}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    .line 300
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "window.termData&&termData("

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v5, p0, Lid/desk/launcher/Term$4;->val$id:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ",\'"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v2, v5, v4, v6}, Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\')"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 301
    .local v3, "code":Ljava/lang/String;
    iget-object v5, p0, Lid/desk/launcher/Term$4;->this$0:Lid/desk/launcher/Term;

    invoke-static {v5}, Lid/desk/launcher/Term;->access$000(Lid/desk/launcher/Term;)Landroid/webkit/WebView;

    move-result-object v5

    new-instance v6, Lid/desk/launcher/Term$4$1;

    invoke-direct {v6, p0, v3, v0}, Lid/desk/launcher/Term$4$1;-><init>(Lid/desk/launcher/Term$4;Ljava/lang/String;Ljava/util/concurrent/Semaphore;)V

    invoke-virtual {v5, v6}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 308
    nop

    .end local v3    # "code":Ljava/lang/String;
    goto :goto_0

    .line 298
    .end local v1    # "in":Ljava/io/InputStream;
    .end local v2    # "b":[B
    .end local v4    # "n":I
    :cond_0
    goto :goto_1

    .line 309
    :catch_0
    move-exception v1

    :goto_1
    nop

    .line 310
    iget-object v1, p0, Lid/desk/launcher/Term$4;->this$0:Lid/desk/launcher/Term;

    monitor-enter v1

    :try_start_1
    iget-object v2, p0, Lid/desk/launcher/Term$4;->this$0:Lid/desk/launcher/Term;

    invoke-static {v2}, Lid/desk/launcher/Term;->access$400(Lid/desk/launcher/Term;)Ljava/util/Map;

    move-result-object v2

    iget v3, p0, Lid/desk/launcher/Term$4;->val$id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lid/desk/launcher/Term$4;->val$p:Ljava/lang/Process;

    if-ne v2, v3, :cond_1

    iget-object v2, p0, Lid/desk/launcher/Term$4;->this$0:Lid/desk/launcher/Term;

    invoke-static {v2}, Lid/desk/launcher/Term;->access$400(Lid/desk/launcher/Term;)Ljava/util/Map;

    move-result-object v2

    iget v3, p0, Lid/desk/launcher/Term$4;->val$id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 311
    iget-object v1, p0, Lid/desk/launcher/Term$4;->this$0:Lid/desk/launcher/Term;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window.termExit&&termExit("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lid/desk/launcher/Term$4;->val$id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lid/desk/launcher/Term;->access$300(Lid/desk/launcher/Term;Ljava/lang/String;)V

    .line 312
    return-void

    .line 310
    :catchall_0
    move-exception v2

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2
.end method
