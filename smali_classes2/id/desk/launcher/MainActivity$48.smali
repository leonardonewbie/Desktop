.class Lid/desk/launcher/MainActivity$48;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->askPerms([Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$code:I

.field final synthetic val$p:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;[Ljava/lang/String;I)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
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

    .line 1312
    iput-object p1, p0, Lid/desk/launcher/MainActivity$48;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$48;->val$p:[Ljava/lang/String;

    iput p3, p0, Lid/desk/launcher/MainActivity$48;->val$code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1312
    iget-object v0, p0, Lid/desk/launcher/MainActivity$48;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$48;->val$p:[Ljava/lang/String;

    iget v2, p0, Lid/desk/launcher/MainActivity$48;->val$code:I

    invoke-virtual {v0, v1, v2}, Lid/desk/launcher/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method
