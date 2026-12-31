.class Lid/desk/launcher/MainActivity$22;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity;->webWinFileDrop(Ljava/lang/String;Lorg/json/JSONArray;FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/desk/launcher/MainActivity;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$paths:Lorg/json/JSONArray;

.field final synthetic val$x:F

.field final synthetic val$y:F


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity;Ljava/lang/String;Lorg/json/JSONArray;FF)V
    .locals 0
    .param p1, "this$0"    # Lid/desk/launcher/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 593
    iput-object p1, p0, Lid/desk/launcher/MainActivity$22;->this$0:Lid/desk/launcher/MainActivity;

    iput-object p2, p0, Lid/desk/launcher/MainActivity$22;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lid/desk/launcher/MainActivity$22;->val$paths:Lorg/json/JSONArray;

    iput p4, p0, Lid/desk/launcher/MainActivity$22;->val$x:F

    iput p5, p0, Lid/desk/launcher/MainActivity$22;->val$y:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 16

    .line 595
    move-object/from16 v1, p0

    iget-object v0, v1, Lid/desk/launcher/MainActivity$22;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v0}, Lid/desk/launcher/MainActivity;->access$2500(Lid/desk/launcher/MainActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v2, v1, Lid/desk/launcher/MainActivity$22;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/webkit/WebView;

    .line 596
    .local v2, "v":Landroid/webkit/WebView;
    if-nez v2, :cond_0

    return-void

    .line 598
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 599
    .local v0, "files":Lorg/json/JSONArray;
    const-wide/16 v4, 0x0

    .line 600
    .local v4, "total":J
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    iget-object v7, v1, Lid/desk/launcher/MainActivity$22;->val$paths:Lorg/json/JSONArray;

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_7

    const/16 v7, 0x8

    if-ge v6, v7, :cond_7

    .line 601
    new-instance v7, Ljava/io/File;

    iget-object v8, v1, Lid/desk/launcher/MainActivity$22;->val$paths:Lorg/json/JSONArray;

    invoke-virtual {v8, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 602
    .local v7, "f":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->canRead()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/32 v10, 0x800000

    cmp-long v8, v8, v10

    if-gtz v8, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v8, v4

    cmp-long v8, v8, v10

    if-lez v8, :cond_1

    goto/16 :goto_5

    .line 603
    :cond_1
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v4, v8

    .line 604
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    long-to-int v8, v8

    new-array v8, v8, [B

    .line 605
    .local v8, "b":[B
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 606
    .local v9, "in":Ljava/io/FileInputStream;
    const/4 v10, 0x0

    .line 607
    .local v10, "off":I
    :goto_1
    array-length v11, v8

    if-ge v10, v11, :cond_2

    array-length v11, v8

    sub-int/2addr v11, v10

    invoke-virtual {v9, v8, v10, v11}, Ljava/io/FileInputStream;->read([BII)I

    move-result v11

    move v12, v11

    .local v12, "n":I
    if-lez v11, :cond_2

    add-int/2addr v10, v12

    goto :goto_1

    .line 608
    .end local v12    # "n":I
    :cond_2
    invoke-virtual {v9}, Ljava/io/FileInputStream;->close()V

    .line 609
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lid/desk/launcher/FileShare;->mimeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 610
    .local v11, "mime":Ljava/lang/String;
    const-string v12, "text/"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_4

    const-string v12, "json"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    const-string v12, "xml"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    const-string v12, "javascript"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_3

    goto :goto_2

    :cond_3
    const/4 v12, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v12, 0x1

    .line 611
    .local v12, "text":Z
    :goto_3
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 612
    .local v13, "o":Lorg/json/JSONObject;
    const-string v14, "name"

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 613
    const-string v14, "mime"

    invoke-virtual {v13, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 614
    if-eqz v12, :cond_5

    const-string v14, "text"

    new-instance v15, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v15, v8, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v13, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_4

    .line 615
    :cond_5
    const-string v3, "b64"

    const/4 v14, 0x2

    invoke-static {v8, v14}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 616
    :goto_4
    invoke-virtual {v0, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 600
    .end local v7    # "f":Ljava/io/File;
    .end local v8    # "b":[B
    .end local v9    # "in":Ljava/io/FileInputStream;
    .end local v10    # "off":I
    .end local v11    # "mime":Ljava/lang/String;
    .end local v12    # "text":Z
    .end local v13    # "o":Lorg/json/JSONObject;
    :cond_6
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 618
    .end local v6    # "i":I
    :cond_7
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_8

    .line 619
    iget-object v3, v1, Lid/desk/launcher/MainActivity$22;->this$0:Lid/desk/launcher/MainActivity;

    const-string v6, "Berkas terlalu besar atau tidak bisa dibaca"

    const/4 v7, 0x0

    invoke-static {v3, v6, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 620
    return-void

    .line 622
    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "(function(){var F="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ",x="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v6, v1, Lid/desk/launcher/MainActivity$22;->val$x:F

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ",y="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v6, v1, Lid/desk/launcher/MainActivity$22;->val$y:F

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ";var dt=new DataTransfer();F.forEach(function(f){try{var b=f.text!=null?f.text:Uint8Array.from(atob(f.b64),function(c){return c.charCodeAt(0)});dt.items.add(new File([b],f.name,{type:f.mime||\'\'}));}catch(e){}});var t=document.elementFromPoint(x,y)||document.body;try{t.dispatchEvent(new DragEvent(\'drop\',{bubbles:true,cancelable:true,dataTransfer:dt,clientX:x,clientY:y}));}catch(e){}var inp=t.closest&&t.closest(\'input[type=file]\');if(!inp){var l=document.querySelectorAll(\'input[type=file]\');if(l.length===1)inp=l[0];}if(inp){try{inp.files=dt.files;inp.dispatchEvent(new Event(\'change\',{bubbles:true}));}catch(e){}}})();"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 632
    .local v3, "code":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 635
    .end local v0    # "files":Lorg/json/JSONArray;
    .end local v3    # "code":Ljava/lang/String;
    .end local v4    # "total":J
    goto :goto_6

    .line 633
    :catch_0
    move-exception v0

    .line 634
    .local v0, "e":Ljava/lang/Exception;
    iget-object v3, v1, Lid/desk/launcher/MainActivity$22;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Gagal: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 636
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_6
    return-void
.end method
