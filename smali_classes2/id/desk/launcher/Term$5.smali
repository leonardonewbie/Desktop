.class Lid/desk/launcher/Term$5;
.super Ljava/lang/Object;
.source "Term.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Term;->ocServe(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Term;

.field final synthetic val$port:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/Term;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Term;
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

    .line 390
    iput-object p1, p0, Lid/desk/launcher/Term$5;->this$0:Lid/desk/launcher/Term;

    iput-object p2, p0, Lid/desk/launcher/Term$5;->val$port:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 393
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lid/desk/launcher/Term$5;->this$0:Lid/desk/launcher/Term;

    iget-object v2, p0, Lid/desk/launcher/Term$5;->val$port:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2}, Lid/desk/launcher/Term;->access$502(Lid/desk/launcher/Term;I)I

    .line 394
    iget-object v1, p0, Lid/desk/launcher/Term$5;->this$0:Lid/desk/launcher/Term;

    iget-object v2, p0, Lid/desk/launcher/Term$5;->this$0:Lid/desk/launcher/Term;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "/bin/bash"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "-lc"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "export HOME=/root PATH=$PATH:/root/.opencode/bin; exec opencode serve --hostname 127.0.0.1 --port "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lid/desk/launcher/Term$5;->val$port:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " >>/tmp/oc.log 2>&1"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v3, v5

    invoke-static {v2, v3}, Lid/desk/launcher/Term;->access$600(Lid/desk/launcher/Term;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lid/desk/launcher/Term;->access$700(Lid/desk/launcher/Term;Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v1

    .line 395
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 396
    .local v1, "p":Ljava/lang/Process;
    iget-object v2, p0, Lid/desk/launcher/Term$5;->this$0:Lid/desk/launcher/Term;

    invoke-static {v2, v1}, Lid/desk/launcher/Term;->access$802(Lid/desk/launcher/Term;Ljava/lang/Process;)Ljava/lang/Process;

    .line 397
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 399
    nop

    .end local v1    # "p":Ljava/lang/Process;
    goto :goto_0

    :catchall_0
    move-exception v1

    iget-object v2, p0, Lid/desk/launcher/Term$5;->this$0:Lid/desk/launcher/Term;

    invoke-static {v2, v0}, Lid/desk/launcher/Term;->access$802(Lid/desk/launcher/Term;Ljava/lang/Process;)Ljava/lang/Process;

    throw v1

    .line 398
    :catch_0
    move-exception v1

    .line 399
    nop

    :goto_0
    iget-object v1, p0, Lid/desk/launcher/Term$5;->this$0:Lid/desk/launcher/Term;

    invoke-static {v1, v0}, Lid/desk/launcher/Term;->access$802(Lid/desk/launcher/Term;Ljava/lang/Process;)Ljava/lang/Process;

    .line 400
    return-void
.end method
