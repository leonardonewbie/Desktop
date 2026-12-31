.class Lid/desk/launcher/Term$6;
.super Ljava/lang/Object;
.source "Term.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Term;->ocSetPort(Ljava/lang/String;)V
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

    .line 460
    iput-object p1, p0, Lid/desk/launcher/Term$6;->this$0:Lid/desk/launcher/Term;

    iput-object p2, p0, Lid/desk/launcher/Term$6;->val$port:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 463
    :try_start_0
    iget-object v0, p0, Lid/desk/launcher/Term$6;->this$0:Lid/desk/launcher/Term;

    iget-object v1, p0, Lid/desk/launcher/Term$6;->this$0:Lid/desk/launcher/Term;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "/bin/bash"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "-lc"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "export HOME=/root PATH=$PATH:/root/.opencode/bin; opencode service set port "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lid/desk/launcher/Term$6;->val$port:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Lid/desk/launcher/Term;->access$600(Lid/desk/launcher/Term;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/Term;->access$700(Lid/desk/launcher/Term;Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    .line 464
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 465
    .local v0, "p":Ljava/lang/Process;
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 466
    nop

    .end local v0    # "p":Ljava/lang/Process;
    goto :goto_0

    :catch_0
    move-exception v0

    .line 467
    :goto_0
    return-void
.end method
