.class final Lid/desk/launcher/AssetCrypto;
.super Ljava/lang/Object;
.source "AssetCrypto.java"


# static fields
.field private static final GCM_TAG_BITS:I = 0x80

.field private static final IV_LEN:I = 0xc

.field private static final SALT:Ljava/lang/String; = "DesktopLauncher.AssetKey.v1"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static decryptAsset(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 10
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "encName"    # Ljava/lang/String;

    .line 48
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->currentCertSha256(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 49
    .local v1, "certHash":Ljava/lang/String;
    if-nez v1, :cond_0

    return-object v0

    .line 50
    :cond_0
    invoke-static {v1}, Lid/desk/launcher/AssetCrypto;->deriveKey(Ljava/lang/String;)[B

    move-result-object v2

    .line 51
    .local v2, "key":[B
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lid/desk/launcher/AssetCrypto;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    .line 52
    .local v3, "blob":[B
    array-length v4, v3

    const/16 v5, 0x1c

    if-ge v4, v5, :cond_1

    return-object v0

    .line 53
    :cond_1
    const/16 v4, 0xc

    new-array v5, v4, [B

    .line 54
    .local v5, "iv":[B
    const/4 v6, 0x0

    invoke-static {v3, v6, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    array-length v7, v3

    sub-int/2addr v7, v4

    new-array v7, v7, [B

    .line 56
    .local v7, "ct":[B
    array-length v8, v7

    invoke-static {v3, v4, v7, v6, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 57
    const-string v4, "AES/GCM/NoPadding"

    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v4

    .line 58
    .local v4, "c":Ljavax/crypto/Cipher;
    new-instance v6, Ljavax/crypto/spec/SecretKeySpec;

    const-string v8, "AES"

    invoke-direct {v6, v2, v8}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v8, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v9, 0x80

    invoke-direct {v8, v9, v5}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v9, 0x2

    invoke-virtual {v4, v9, v6, v8}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 59
    invoke-virtual {v4, v7}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 60
    .end local v1    # "certHash":Ljava/lang/String;
    .end local v2    # "key":[B
    .end local v3    # "blob":[B
    .end local v4    # "c":Ljavax/crypto/Cipher;
    .end local v5    # "iv":[B
    .end local v7    # "ct":[B
    :catch_0
    move-exception v1

    .line 61
    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method static deriveKey(Ljava/lang/String;)[B
    .locals 4
    .param p0, "sha256Hex"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    const-string v0, ":"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 35
    .local v0, "norm":Ljava/lang/String;
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 36
    .local v1, "d":Ljava/security/MessageDigest;
    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->update([B)V

    .line 37
    const-string v3, "DesktopLauncher.AssetKey.v1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update([B)V

    .line 38
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    return-object v2
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .param p0, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 67
    .local v0, "out":Ljava/io/ByteArrayOutputStream;
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 69
    .local v1, "buf":[B
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    move v3, v2

    .local v3, "n":I
    if-lez v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 71
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    return-object v2
.end method
