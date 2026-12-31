.class Lid/desk/launcher/SignatureGuard$1$1;
.super Ljava/lang/Object;
.source "SignatureGuard.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/SignatureGuard$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/SignatureGuard$1;


# direct methods
.method constructor <init>(Lid/desk/launcher/SignatureGuard$1;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/SignatureGuard$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lid/desk/launcher/SignatureGuard$1$1;->this$0:Lid/desk/launcher/SignatureGuard$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 127
    iget-object v0, p0, Lid/desk/launcher/SignatureGuard$1$1;->this$0:Lid/desk/launcher/SignatureGuard$1;

    iget-object v0, v0, Lid/desk/launcher/SignatureGuard$1;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finishAffinity()V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method
