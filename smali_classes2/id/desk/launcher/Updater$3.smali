.class Lid/desk/launcher/Updater$3;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/Updater;->dialog(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$apk:Ljava/lang/String;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 97
    iput-object p1, p0, Lid/desk/launcher/Updater$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lid/desk/launcher/Updater$3;->val$tag:Ljava/lang/String;

    iput-object p3, p0, Lid/desk/launcher/Updater$3;->val$apk:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    .param p1, "d"    # Landroid/content/DialogInterface;
    .param p2, "w"    # I

    .line 98
    iget-object v0, p0, Lid/desk/launcher/Updater$3;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lid/desk/launcher/Updater$3;->val$tag:Ljava/lang/String;

    iget-object v2, p0, Lid/desk/launcher/Updater$3;->val$apk:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lid/desk/launcher/Updater;->download(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
