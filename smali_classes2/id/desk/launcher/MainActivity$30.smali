.class Lid/desk/launcher/MainActivity$30;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->speak(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$lang:Ljava/lang/String;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 832
    iput-object p1, p0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$30;->val$lang:Ljava/lang/String;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$30;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 834
    iget-object v0, p0, Lid/desk/launcher/MainActivity$30;->val$lang:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/desk/launcher/MainActivity$30;->val$lang:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lid/desk/launcher/MainActivity$30;->val$lang:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    new-instance v0, Ljava/util/Locale;

    const-string v1, "id"

    const-string v2, "ID"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    .local v0, "loc":Ljava/util/Locale;
    :goto_1
    :try_start_0
    iget-object v1, p0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$3800(Lid/desk/launcher/MainActivity;)Landroid/speech/tts/TextToSpeech;

    move-result-object v1

    if-nez v1, :cond_2

    .line 837
    iget-object v1, p0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v2, Landroid/speech/tts/TextToSpeech;

    iget-object v3, p0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v4, Lid/desk/launcher/MainActivity$30$1;

    invoke-direct {v4, p0, v0}, Lid/desk/launcher/MainActivity$30$1;-><init>(Lid/desk/launcher/MainActivity$30;Ljava/util/Locale;)V

    invoke-direct {v2, v3, v4}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$3802(Lid/desk/launcher/MainActivity;Landroid/speech/tts/TextToSpeech;)Landroid/speech/tts/TextToSpeech;

    goto :goto_2

    .line 845
    :cond_2
    iget-object v1, p0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$3900(Lid/desk/launcher/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 846
    iget-object v1, p0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$3800(Lid/desk/launcher/MainActivity;)Landroid/speech/tts/TextToSpeech;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 847
    iget-object v1, p0, Lid/desk/launcher/MainActivity$30;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$3800(Lid/desk/launcher/MainActivity;)Landroid/speech/tts/TextToSpeech;

    move-result-object v1

    iget-object v2, p0, Lid/desk/launcher/MainActivity$30;->val$text:Ljava/lang/String;

    const-string v3, "ba"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 849
    :catch_0
    move-exception v1

    :cond_3
    :goto_2
    nop

    .line 850
    return-void
.end method
