.class Lid/desk/launcher/DeskApp$2;
.super Ljava/lang/Object;
.source "DeskApp.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/DeskApp;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/DeskApp;

.field final synthetic val$old:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method constructor <init>(Lid/desk/launcher/DeskApp;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/DeskApp;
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

    .line 28
    iput-object p1, p0, Lid/desk/launcher/DeskApp$2;->this$0:Lid/desk/launcher/DeskApp;

    iput-object p2, p0, Lid/desk/launcher/DeskApp$2;->val$old:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 2
    .param p1, "t"    # Ljava/lang/Thread;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 30
    iget-object v0, p0, Lid/desk/launcher/DeskApp$2;->this$0:Lid/desk/launcher/DeskApp;

    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lid/desk/launcher/DeskApp;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 31
    iget-object v0, p0, Lid/desk/launcher/DeskApp$2;->val$old:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/desk/launcher/DeskApp$2;->val$old:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 32
    :cond_0
    return-void
.end method
