.class Lid/desk/launcher/CacheCleaner$1;
.super Ljava/lang/Object;
.source "CacheCleaner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/desk/launcher/CacheCleaner;->start(Ljava/lang/String;Ljava/util/List;ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$delayMs:I

.field final synthetic val$m:Ljava/lang/String;

.field final synthetic val$pkgs:Ljava/util/List;

.field final synthetic val$s:Lid/desk/launcher/NotifAccess;

.field final synthetic val$system:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Lid/desk/launcher/NotifAccess;Ljava/util/List;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lid/desk/launcher/CacheCleaner$1;->val$m:Ljava/lang/String;

    iput-object p2, p0, Lid/desk/launcher/CacheCleaner$1;->val$s:Lid/desk/launcher/NotifAccess;

    iput-object p3, p0, Lid/desk/launcher/CacheCleaner$1;->val$pkgs:Ljava/util/List;

    iput-boolean p4, p0, Lid/desk/launcher/CacheCleaner$1;->val$system:Z

    iput p5, p0, Lid/desk/launcher/CacheCleaner$1;->val$delayMs:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 45
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->access$000()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 46
    :cond_0
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->access$100()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lid/desk/launcher/CacheCleaner$1;->val$m:Ljava/lang/String;

    invoke-static {v0}, Lid/desk/launcher/CacheCleaner;->access$202(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lid/desk/launcher/CacheCleaner;->access$400()J

    move-result-wide v0

    invoke-static {v0, v1}, Lid/desk/launcher/CacheCleaner;->access$302(J)J

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lid/desk/launcher/CacheCleaner;->access$502(J)J

    .line 47
    iget-object v0, p0, Lid/desk/launcher/CacheCleaner$1;->val$s:Lid/desk/launcher/NotifAccess;

    invoke-static {v0}, Lid/desk/launcher/SecurityScan;->protect(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    .line 48
    .local v0, "keep":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, p0, Lid/desk/launcher/CacheCleaner$1;->val$m:Ljava/lang/String;

    const-string v2, "uninstall"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 49
    iget-object v1, p0, Lid/desk/launcher/CacheCleaner$1;->val$pkgs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .local v4, "p":Ljava/lang/String;
    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-static {}, Lid/desk/launcher/CacheCleaner;->access$100()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 50
    .end local v4    # "p":Ljava/lang/String;
    :cond_2
    iget-object v1, p0, Lid/desk/launcher/CacheCleaner$1;->val$s:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v1}, Lid/desk/launcher/NotifAccess;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ApplicationInfo;

    .line 51
    .local v4, "a":Landroid/content/pm/ApplicationInfo;
    iget-object v5, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v6, p0, Lid/desk/launcher/CacheCleaner$1;->val$s:Lid/desk/launcher/NotifAccess;

    invoke-virtual {v6}, Lid/desk/launcher/NotifAccess;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    .line 52
    :cond_3
    iget v5, v4, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v5, v2

    if-eqz v5, :cond_4

    move v5, v2

    goto :goto_2

    :cond_4
    move v5, v3

    .line 53
    .local v5, "sys":Z
    :goto_2
    iget-object v6, p0, Lid/desk/launcher/CacheCleaner$1;->val$m:Ljava/lang/String;

    const-string v7, "stop"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    if-nez v5, :cond_5

    iget-object v6, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    iget v6, v4, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v7, 0x200000

    and-int/2addr v6, v7

    if-eqz v6, :cond_6

    :cond_5
    goto :goto_1

    .line 54
    :cond_6
    iget-boolean v6, p0, Lid/desk/launcher/CacheCleaner$1;->val$system:Z

    if-nez v6, :cond_7

    if-eqz v5, :cond_7

    goto :goto_1

    .line 55
    :cond_7
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->access$100()Ljava/util/List;

    move-result-object v6

    iget-object v7, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    .end local v4    # "a":Landroid/content/pm/ApplicationInfo;
    .end local v5    # "sys":Z
    goto :goto_1

    .line 57
    :cond_8
    iget-object v1, p0, Lid/desk/launcher/CacheCleaner$1;->val$s:Lid/desk/launcher/NotifAccess;

    invoke-static {v1}, Lid/desk/launcher/CacheCleaner;->access$602(Lid/desk/launcher/NotifAccess;)Lid/desk/launcher/NotifAccess;

    const/16 v1, 0x7d0

    iget v4, p0, Lid/desk/launcher/CacheCleaner$1;->val$delayMs:I

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v4, 0xfa

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1}, Lid/desk/launcher/CacheCleaner;->access$702(I)I

    .line 58
    invoke-static {v3}, Lid/desk/launcher/CacheCleaner;->access$1002(I)I

    move-result v1

    invoke-static {v1}, Lid/desk/launcher/CacheCleaner;->access$902(I)I

    move-result v1

    invoke-static {v1}, Lid/desk/launcher/CacheCleaner;->access$802(I)I

    invoke-static {v2}, Lid/desk/launcher/CacheCleaner;->access$002(Z)Z

    .line 59
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->access$1100()V

    .line 60
    invoke-static {}, Lid/desk/launcher/CacheCleaner;->access$1200()V

    .line 61
    return-void
.end method
