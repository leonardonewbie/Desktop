.class Lid/desk/launcher/Updater$4$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Updater$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/Updater$4;

.field final synthetic val$p:I


# direct methods
.method constructor <init>(Lid/desk/launcher/Updater$4;I)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/Updater$4;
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

    .line 139
    iput-object p1, p0, Lid/desk/launcher/Updater$4$1;->this$0:Lid/desk/launcher/Updater$4;

    iput p2, p0, Lid/desk/launcher/Updater$4$1;->val$p:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 139
    iget-object v0, p0, Lid/desk/launcher/Updater$4$1;->this$0:Lid/desk/launcher/Updater$4;

    iget-object v0, v0, Lid/desk/launcher/Updater$4;->val$pd:Landroid/app/ProgressDialog;

    iget v1, p0, Lid/desk/launcher/Updater$4$1;->val$p:I

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V

    return-void
.end method
