.class Lid/desk/launcher/ScreenRec$1;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenRec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/ScreenRec;->begin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/ScreenRec;


# direct methods
.method constructor <init>(Lid/desk/launcher/ScreenRec;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/ScreenRec;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lid/desk/launcher/ScreenRec$1;->this$0:Lid/desk/launcher/ScreenRec;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 0

    .line 100
    return-void
.end method
