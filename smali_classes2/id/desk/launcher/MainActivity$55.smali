.class Lid/desk/launcher/MainActivity$55;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/speech/RecognitionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->srStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$me:Landroid/speech/SpeechRecognizer;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Landroid/speech/SpeechRecognizer;)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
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

    .line 1401
    iput-object p1, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$55;->val$me:Landroid/speech/SpeechRecognizer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBeginningOfSpeech()V
    .locals 3

    .line 1403
    iget-object v0, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    const-string v1, "begin"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onBufferReceived([B)V
    .locals 0
    .param p1, "b"    # [B

    .line 1405
    return-void
.end method

.method public onEndOfSpeech()V
    .locals 3

    .line 1406
    iget-object v0, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    const-string v1, "end"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onError(I)V
    .locals 4
    .param p1, "err"    # I

    .line 1421
    const/16 v0, 0xc

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v0, :cond_1

    const/16 v0, 0xd

    if-eq p1, v0, :cond_1

    if-eq p1, v2, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 1422
    .local v0, "langOrNet":Z
    :goto_1
    iget-object v3, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3}, Lid/desk/launcher/MainActivity;->access$4500(Lid/desk/launcher/MainActivity;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3}, Lid/desk/launcher/MainActivity;->access$4600(Lid/desk/launcher/MainActivity;)Z

    move-result v3

    if-nez v3, :cond_2

    if-eqz v0, :cond_2

    .line 1423
    iget-object v3, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v3, v2}, Lid/desk/launcher/MainActivity;->access$4602(Lid/desk/launcher/MainActivity;Z)Z

    iget-object v2, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v2, v1}, Lid/desk/launcher/MainActivity;->access$4502(Lid/desk/launcher/MainActivity;Z)Z

    .line 1424
    iget-object v1, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$100(Lid/desk/launcher/MainActivity;)Landroid/webkit/WebView;

    move-result-object v1

    new-instance v2, Lid/desk/launcher/MainActivity$55$1;

    invoke-direct {v2, p0}, Lid/desk/launcher/MainActivity$55$1;-><init>(Lid/desk/launcher/MainActivity$55;)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 1425
    return-void

    .line 1427
    :cond_2
    iget-object v1, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    const-string v2, "error"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1428
    iget-object v1, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v2, p0, Lid/desk/launcher/MainActivity$55;->val$me:Landroid/speech/SpeechRecognizer;

    invoke-static {v1, v2}, Lid/desk/launcher/MainActivity;->access$5000(Lid/desk/launcher/MainActivity;Landroid/speech/SpeechRecognizer;)V

    .line 1429
    return-void
.end method

.method public onEvent(ILandroid/os/Bundle;)V
    .locals 0
    .param p1, "t"    # I
    .param p2, "b"    # Landroid/os/Bundle;

    .line 1407
    return-void
.end method

.method public onPartialResults(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "b"    # Landroid/os/Bundle;

    .line 1409
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1410
    .local v0, "l":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "partial"

    invoke-static {v1, v3, v2}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1411
    :cond_0
    return-void
.end method

.method public onReadyForSpeech(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "p"    # Landroid/os/Bundle;

    .line 1402
    iget-object v0, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v1, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v1}, Lid/desk/launcher/MainActivity;->access$4500(Lid/desk/launcher/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "offline"

    goto :goto_0

    :cond_0
    const-string v1, "online"

    :goto_0
    const-string v2, "ready"

    invoke-static {v0, v2, v1}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResults(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "b"    # Landroid/os/Bundle;

    .line 1413
    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1414
    .local v0, "l":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1415
    .local v1, "arr":Lorg/json/JSONArray;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .local v3, "x":Ljava/lang/String;
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 1416
    .end local v3    # "x":Ljava/lang/String;
    :cond_0
    iget-object v2, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    const-string v3, "final"

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lid/desk/launcher/MainActivity;->access$4300(Lid/desk/launcher/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1417
    iget-object v2, p0, Lid/desk/launcher/MainActivity$55;->this$0:Lid/desk/launcher/MainActivity;

    iget-object v3, p0, Lid/desk/launcher/MainActivity$55;->val$me:Landroid/speech/SpeechRecognizer;

    invoke-static {v2, v3}, Lid/desk/launcher/MainActivity;->access$5000(Lid/desk/launcher/MainActivity;Landroid/speech/SpeechRecognizer;)V

    .line 1418
    return-void
.end method

.method public onRmsChanged(F)V
    .locals 0
    .param p1, "v"    # F

    .line 1404
    return-void
.end method
