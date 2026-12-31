.class Lid/desk/launcher/Term$3;
.super Ljava/lang/Object;
.source "Term.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Term;->extract(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Term;

.field final synthetic val$log:Ljava/lang/StringBuilder;

.field final synthetic val$p:Ljava/lang/Process;


# direct methods
.method constructor <init>(Lid/desk/launcher/Term;Ljava/lang/Process;Ljava/lang/StringBuilder;)V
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

    .line 228
    iput-object p1, p0, Lid/desk/launcher/Term$3;->this$0:Lid/desk/launcher/Term;

    iput-object p2, p0, Lid/desk/launcher/Term$3;->val$p:Ljava/lang/Process;

    iput-object p3, p0, Lid/desk/launcher/Term$3;->val$log:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 231
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lid/desk/launcher/Term$3;->val$p:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 232
    .local v0, "r":Ljava/io/BufferedReader;
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    .local v2, "s":Ljava/lang/String;
    if-eqz v1, :cond_1

    iget-object v1, p0, Lid/desk/launcher/Term$3;->val$log:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/16 v3, 0x12c

    if-ge v1, v3, :cond_0

    iget-object v1, p0, Lid/desk/launcher/Term$3;->val$log:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .end local v0    # "r":Ljava/io/BufferedReader;
    .end local v2    # "s":Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 233
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 234
    return-void
.end method
