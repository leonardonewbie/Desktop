.class Lid/desk/launcher/Term$2;
.super Ljava/lang/Object;
.source "Term.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Term;->install()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Term;


# direct methods
.method constructor <init>(Lid/desk/launcher/Term;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Term;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 131
    iput-object p1, p0, Lid/desk/launcher/Term$2;->this$0:Lid/desk/launcher/Term;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 133
    const-string v0, ""

    .line 134
    .local v0, "error":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lid/desk/launcher/Term$2;->this$0:Lid/desk/launcher/Term;

    invoke-static {v1}, Lid/desk/launcher/Term;->access$100(Lid/desk/launcher/Term;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_0
    move-object v0, v2

    .line 135
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    iget-object v1, p0, Lid/desk/launcher/Term$2;->this$0:Lid/desk/launcher/Term;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lid/desk/launcher/Term;->access$202(Lid/desk/launcher/Term;Z)Z

    .line 136
    iget-object v1, p0, Lid/desk/launcher/Term$2;->this$0:Lid/desk/launcher/Term;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window.termInstalled&&termInstalled("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lid/desk/launcher/Term;->access$300(Lid/desk/launcher/Term;Ljava/lang/String;)V

    .line 137
    return-void
.end method
