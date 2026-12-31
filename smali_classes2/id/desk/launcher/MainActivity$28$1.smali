.class Lid/desk/launcher/MainActivity$28$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/hardware/Camera$PictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/MainActivity$28;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/desk/launcher/MainActivity$28;


# direct methods
.method constructor <init>(Lid/desk/launcher/MainActivity$28;)V
    .locals 0
    .param p1, "this$1"    # Lid/desk/launcher/MainActivity$28;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 768
    iput-object p1, p0, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPictureTaken([BLandroid/hardware/Camera;)V
    .locals 16
    .param p1, "data"    # [B
    .param p2, "c"    # Landroid/hardware/Camera;

    .line 770
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 772
    .local v2, "out":Ljava/lang/String;
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v4, "DesktopLauncher"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v0

    .line 773
    .local v3, "dir":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v4, "folder"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v2    # "out":Ljava/lang/String;
    .end local p1    # "data":[B
    .end local p2    # "c":Landroid/hardware/Camera;
    throw v0

    .line 774
    .restart local v2    # "out":Ljava/lang/String;
    .restart local p1    # "data":[B
    .restart local p2    # "c":Landroid/hardware/Camera;
    :cond_1
    :goto_0
    new-instance v0, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "IMG_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyyMMdd_HHmmss"

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".jpg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v0

    .line 775
    .local v4, "f":Ljava/io/File;
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object v5, v0

    .line 776
    .local v5, "fo":Ljava/io/FileOutputStream;
    move-object/from16 v6, p1

    :try_start_1
    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 778
    const/4 v8, 0x1

    :try_start_3
    new-instance v0, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v0}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    .line 779
    .local v0, "ci":Landroid/hardware/Camera$CameraInfo;
    iget-object v9, v1, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v9, v9, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    invoke-static {v9}, Lid/desk/launcher/MainActivity;->access$3600(Lid/desk/launcher/MainActivity;)I

    move-result v9

    invoke-static {v9, v0}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    .line 780
    iget-object v9, v1, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v9, v9, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    invoke-virtual {v9}, Lid/desk/launcher/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v9

    invoke-interface {v9}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/Display;->getRotation()I

    move-result v9

    .line 781
    .local v9, "rot":I
    const/16 v10, 0xb4

    const/16 v11, 0x10e

    const/16 v12, 0x5a

    if-nez v9, :cond_2

    const/4 v13, 0x0

    goto :goto_1

    :cond_2
    if-ne v9, v8, :cond_3

    move v13, v12

    goto :goto_1

    :cond_3
    const/4 v13, 0x2

    if-ne v9, v13, :cond_4

    move v13, v10

    goto :goto_1

    :cond_4
    move v13, v11

    .line 782
    .local v13, "deg":I
    :goto_1
    iget v14, v0, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-ne v14, v8, :cond_5

    iget v14, v0, Landroid/hardware/Camera$CameraInfo;->orientation:I

    add-int/2addr v14, v13

    rem-int/lit16 v14, v14, 0x168

    goto :goto_2

    :cond_5
    iget v14, v0, Landroid/hardware/Camera$CameraInfo;->orientation:I

    sub-int/2addr v14, v13

    add-int/lit16 v14, v14, 0x168

    rem-int/lit16 v14, v14, 0x168

    .line 783
    .local v14, "jpg":I
    :goto_2
    new-instance v15, Landroid/media/ExifInterface;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v15, v7}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    move-object v7, v15

    .line 784
    .local v7, "ex":Landroid/media/ExifInterface;
    const-string v15, "Orientation"

    if-ne v14, v12, :cond_6

    const/4 v10, 0x6

    goto :goto_3

    :cond_6
    if-ne v14, v10, :cond_7

    const/4 v10, 0x3

    goto :goto_3

    :cond_7
    if-ne v14, v11, :cond_8

    const/16 v10, 0x8

    goto :goto_3

    :cond_8
    move v10, v8

    :goto_3
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v15, v10}, Landroid/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 785
    invoke-virtual {v7}, Landroid/media/ExifInterface;->saveAttributes()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .end local v0    # "ci":Landroid/hardware/Camera$CameraInfo;
    .end local v7    # "ex":Landroid/media/ExifInterface;
    .end local v9    # "rot":I
    .end local v13    # "deg":I
    .end local v14    # "jpg":I
    goto :goto_4

    .line 786
    :catch_0
    move-exception v0

    :goto_4
    nop

    .line 787
    :try_start_4
    iget-object v0, v1, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v0, v0, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    new-array v7, v8, [Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v7, v10

    new-array v8, v8, [Ljava/lang/String;

    const-string v9, "image/jpeg"

    aput-object v9, v8, v10

    const/4 v9, 0x0

    invoke-static {v0, v7, v8, v9}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 788
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .end local v3    # "dir":Ljava/io/File;
    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "fo":Ljava/io/FileOutputStream;
    goto :goto_5

    .line 789
    :catch_1
    move-exception v0

    goto :goto_5

    .line 776
    .restart local v3    # "dir":Ljava/io/File;
    .restart local v4    # "f":Ljava/io/File;
    .restart local v5    # "fo":Ljava/io/FileOutputStream;
    :catchall_0
    move-exception v0

    move-object v7, v0

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .end local v2    # "out":Ljava/lang/String;
    .end local p1    # "data":[B
    .end local p2    # "c":Landroid/hardware/Camera;
    throw v7
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 789
    .end local v3    # "dir":Ljava/io/File;
    .end local v4    # "f":Ljava/io/File;
    .end local v5    # "fo":Ljava/io/FileOutputStream;
    .restart local v2    # "out":Ljava/lang/String;
    .restart local p1    # "data":[B
    .restart local p2    # "c":Landroid/hardware/Camera;
    :catch_2
    move-exception v0

    move-object/from16 v6, p1

    :goto_5
    nop

    .line 790
    move-object v0, v2

    .line 791
    .local v0, "path":Ljava/lang/String;
    iget-object v3, v1, Lid/desk/launcher/MainActivity$28$1;->this$1:Lid/desk/launcher/MainActivity$28;

    iget-object v3, v3, Lid/desk/launcher/MainActivity$28;->this$0:Lid/desk/launcher/MainActivity;

    new-instance v4, Lid/desk/launcher/MainActivity$28$1$1;

    move-object/from16 v5, p2

    invoke-direct {v4, v1, v5, v0}, Lid/desk/launcher/MainActivity$28$1$1;-><init>(Lid/desk/launcher/MainActivity$28$1;Landroid/hardware/Camera;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lid/desk/launcher/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 799
    return-void
.end method
