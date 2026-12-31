.class Lid/desk/launcher/MainActivity$30$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$30;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$30;

.field final synthetic val$loc:Ljava/util/Locale;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$30;Ljava/util/Locale;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$30;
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

    .line 837
    iput-object p1, p0, Lid/desk/launcher/MainActivity$30$1;->this$1:Lid/desk/launcher/MainActivity$30;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$30$1;->val$loc:Ljava/util/Locale;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInit(I)V
    .locals 5
    .param p1, "status"    # I

    .line 839
    iget-object v0, p0, Lid/desk/launcher/MainActivity$30$1;->this$1:Lid/desk/launcher/MainActivity$30;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-static {v0, v2}, Lid/desk/launcher/MainActivity;->access$3902(Lid/desk/launcher/MainActivity;Z)Z

    .line 840
    iget-object v0, p0, Lid/desk/launcher/MainActivity$30$1;->this$1:Lid/desk/launcher/MainActivity$30;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$3900(Lid/desk/launcher/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 841
    :cond_1
    iget-object v0, p0, Lid/desk/launcher/MainActivity$30$1;->this$1:Lid/desk/launcher/MainActivity$30;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$3800(Lid/desk/launcher/MainActivity;)Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    iget-object v2, p0, Lid/desk/launcher/MainActivity$30$1;->val$loc:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 842
    iget-object v0, p0, Lid/desk/launcher/MainActivity$30$1;->this$1:Lid/desk/launcher/MainActivity$30;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$3800(Lid/desk/launcher/MainActivity;)Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    iget-object v2, p0, Lid/desk/launcher/MainActivity$30$1;->this$1:Lid/desk/launcher/MainActivity$30;

    iget-object v2, v2, Lid/desk/launcher/MainActivity$30;->val$text:Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "ba"

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    .line 843
    return-void
.end method
