.class final Lid/desk/launcher/SignatureGuard;
.super Ljava/lang/Object;
.source "SignatureGuard.java"


# static fields
.field static final BUILD_SHA256:Ljava/lang/String; = "C8D9C369F05F06FEDAC7E5A324CEF6C429C720A8EA56297965A9B32C76A21CC6"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static archiveCertSha256(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "c"    # Landroid/content/Context;
    .param p1, "apkPath"    # Ljava/lang/String;

    .line 79
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 80
    .local v1, "pm":Landroid/content/pm/PackageManager;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_0

    const/high16 v2, 0x8000000

    goto :goto_0

    :cond_0
    const/16 v2, 0x40

    .line 81
    .local v2, "flags":I
    :goto_0
    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 82
    .local v3, "pi":Landroid/content/pm/PackageInfo;
    if-nez v3, :cond_1

    move-object v4, v0

    goto :goto_1

    :cond_1
    invoke-static {v3}, Lid/desk/launcher/SignatureGuard;->extract(Landroid/content/pm/PackageInfo;)[Landroid/content/pm/Signature;

    move-result-object v4

    .line 83
    .local v4, "s":[Landroid/content/pm/Signature;
    :goto_1
    if-eqz v4, :cond_2

    array-length v5, v4

    if-lez v5, :cond_2

    const/4 v5, 0x0

    aget-object v5, v4, v5

    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v5

    invoke-static {v5}, Lid/desk/launcher/SignatureGuard;->sha256([B)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-object v0

    .line 84
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .end local v2    # "flags":I
    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    .end local v4    # "s":[Landroid/content/pm/Signature;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method private static block(Landroid/app/Activity;)V
    .locals 1
    .param p0, "a"    # Landroid/app/Activity;

    .line 119
    new-instance v0, Lid/desk/launcher/SignatureGuard$1;

    invoke-direct {v0, p0}, Lid/desk/launcher/SignatureGuard$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 131
    return-void
.end method

.method static currentCertSha256(Landroid/content/Context;)Ljava/lang/String;
    .locals 6
    .param p0, "c"    # Landroid/content/Context;

    .line 90
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 91
    .local v1, "pm":Landroid/content/pm/PackageManager;
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_0

    const/high16 v2, 0x8000000

    goto :goto_0

    :cond_0
    const/16 v2, 0x40

    .line 92
    .local v2, "flags":I
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 93
    .local v3, "pi":Landroid/content/pm/PackageInfo;
    invoke-static {v3}, Lid/desk/launcher/SignatureGuard;->extract(Landroid/content/pm/PackageInfo;)[Landroid/content/pm/Signature;

    move-result-object v4

    .line 94
    .local v4, "s":[Landroid/content/pm/Signature;
    if-eqz v4, :cond_1

    array-length v5, v4

    if-lez v5, :cond_1

    const/4 v5, 0x0

    aget-object v5, v4, v5

    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v5

    invoke-static {v5}, Lid/desk/launcher/SignatureGuard;->sha256([B)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v0

    .line 95
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    .end local v2    # "flags":I
    .end local v3    # "pi":Landroid/content/pm/PackageInfo;
    .end local v4    # "s":[Landroid/content/pm/Signature;
    :catch_0
    move-exception v1

    .local v1, "e":Ljava/lang/Exception;
    return-object v0
.end method

.method static diag(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "apkPath"    # Ljava/lang/String;

    .line 68
    invoke-static {p0, p1}, Lid/desk/launcher/SignatureGuard;->archiveCertSha256(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "dl":Ljava/lang/String;
    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->currentCertSha256(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 69
    .local v1, "cur":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[tertanam "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lid/desk/launcher/SignatureGuard;->unset()Z

    move-result v3

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    const-string v3, "kosong"

    goto :goto_0

    :cond_0
    const-string v3, "C8D9C369F05F06FEDAC7E5A324CEF6C429C720A8EA56297965A9B32C76A21CC6"

    invoke-virtual {v3, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", terpasang "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez v1, :cond_1

    const-string v3, "?"

    goto :goto_1

    :cond_1
    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", unduhan "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 70
    if-nez v0, :cond_2

    const-string v3, "tidak terbaca"

    goto :goto_2

    :cond_2
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 69
    return-object v2
.end method

.method static enforce(Landroid/app/Activity;)V
    .locals 1
    .param p0, "a"    # Landroid/app/Activity;

    .line 46
    invoke-static {}, Lid/desk/launcher/SignatureGuard;->unset()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->currentCertSha256(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/SignatureGuard;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 47
    :cond_0
    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->block(Landroid/app/Activity;)V

    .line 48
    return-void

    .line 46
    :cond_1
    :goto_0
    return-void
.end method

.method static enforceSilent(Landroid/content/Context;)V
    .locals 2
    .param p0, "c"    # Landroid/content/Context;

    .line 52
    invoke-static {}, Lid/desk/launcher/SignatureGuard;->unset()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->currentCertSha256(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lid/desk/launcher/SignatureGuard;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    const-string v0, "SignatureGuard"

    const-string v1, "sertifikat tidak cocok, keluar"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 55
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 56
    return-void

    .line 52
    :cond_1
    :goto_0
    return-void
.end method

.method private static extract(Landroid/content/pm/PackageInfo;)[Landroid/content/pm/Signature;
    .locals 5
    .param p0, "pi"    # Landroid/content/pm/PackageInfo;

    .line 99
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_3

    .line 100
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 101
    .local v0, "si":Landroid/content/pm/SigningInfo;
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 102
    :cond_0
    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v1

    return-object v1

    .line 103
    :cond_1
    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    move-result-object v2

    .line 104
    .local v2, "h":[Landroid/content/pm/Signature;
    if-eqz v2, :cond_2

    array-length v3, v2

    if-lez v3, :cond_2

    const/4 v1, 0x1

    new-array v3, v1, [Landroid/content/pm/Signature;

    array-length v4, v2

    sub-int/2addr v4, v1

    aget-object v1, v2, v4

    const/4 v4, 0x0

    aput-object v1, v3, v4

    move-object v1, v3

    :cond_2
    return-object v1

    .line 106
    .end local v0    # "si":Landroid/content/pm/SigningInfo;
    .end local v2    # "h":[Landroid/content/pm/Signature;
    :cond_3
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    return-object v0
.end method

.method private static matches(Ljava/lang/String;)Z
    .locals 2
    .param p0, "actual"    # Ljava/lang/String;

    .line 74
    if-eqz p0, :cond_0

    invoke-static {p0}, Lid/desk/launcher/SignatureGuard;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "C8D9C369F05F06FEDAC7E5A324CEF6C429C720A8EA56297965A9B32C76A21CC6"

    invoke-static {v1}, Lid/desk/launcher/SignatureGuard;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static matchesCurrent(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 2
    .param p0, "a"    # Landroid/app/Activity;
    .param p1, "apkPath"    # Ljava/lang/String;

    .line 60
    invoke-static {}, Lid/desk/launcher/SignatureGuard;->unset()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 61
    :cond_0
    invoke-static {p0, p1}, Lid/desk/launcher/SignatureGuard;->archiveCertSha256(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 62
    .local v0, "dl":Ljava/lang/String;
    if-nez v0, :cond_1

    return v1

    .line 63
    :cond_1
    invoke-static {v0}, Lid/desk/launcher/SignatureGuard;->matches(Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "s"    # Ljava/lang/String;

    .line 116
    const-string v0, ":"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static sha256([B)Ljava/lang/String;
    .locals 7
    .param p0, "b"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 111
    .local v0, "d":[B
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 112
    .local v1, "sb":Ljava/lang/StringBuilder;
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-byte v4, v0, v3

    .local v4, "x":B
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%02x"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .end local v4    # "x":B
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private static unset()Z
    .locals 2

    .line 42
    const-string v0, "C8D9C369F05F06FEDAC7E5A324CEF6C429C720A8EA56297965A9B32C76A21CC6"

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
