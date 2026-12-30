.class public Lme/panpf/sketch/request/DownloadOptions;
.super Ljava/lang/Object;
.source "DownloadOptions.java"


# instance fields
.field private cacheInDiskDisabled:Z

.field private requestLevel:Lme/panpf/sketch/request/RequestLevel;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-virtual {p0}, Lme/panpf/sketch/request/DownloadOptions;->reset()V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/request/DownloadOptions;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-virtual {p0, p1}, Lme/panpf/sketch/request/DownloadOptions;->copy(Lme/panpf/sketch/request/DownloadOptions;)V

    return-void
.end method


# virtual methods
.method public copy(Lme/panpf/sketch/request/DownloadOptions;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 112
    :cond_0
    iget-boolean v0, p1, Lme/panpf/sketch/request/DownloadOptions;->cacheInDiskDisabled:Z

    iput-boolean v0, p0, Lme/panpf/sketch/request/DownloadOptions;->cacheInDiskDisabled:Z

    .line 113
    iget-object p1, p1, Lme/panpf/sketch/request/DownloadOptions;->requestLevel:Lme/panpf/sketch/request/RequestLevel;

    iput-object p1, p0, Lme/panpf/sketch/request/DownloadOptions;->requestLevel:Lme/panpf/sketch/request/RequestLevel;

    return-void
.end method

.method public getRequestLevel()Lme/panpf/sketch/request/RequestLevel;
    .locals 1

    .line 62
    iget-object v0, p0, Lme/panpf/sketch/request/DownloadOptions;->requestLevel:Lme/panpf/sketch/request/RequestLevel;

    return-object v0
.end method

.method public isCacheInDiskDisabled()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lme/panpf/sketch/request/DownloadOptions;->cacheInDiskDisabled:Z

    return v0
.end method

.method public makeKey()Ljava/lang/String;
    .locals 1

    .line 124
    const-string v0, ""

    return-object v0
.end method

.method public makeStateImageKey()Ljava/lang/String;
    .locals 1

    .line 134
    const-string v0, ""

    return-object v0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 100
    iput-boolean v0, p0, Lme/panpf/sketch/request/DownloadOptions;->cacheInDiskDisabled:Z

    const/4 v0, 0x0

    .line 101
    iput-object v0, p0, Lme/panpf/sketch/request/DownloadOptions;->requestLevel:Lme/panpf/sketch/request/RequestLevel;

    return-void
.end method

.method public setCacheInDiskDisabled(Z)Lme/panpf/sketch/request/DownloadOptions;
    .locals 0

    .line 92
    iput-boolean p1, p0, Lme/panpf/sketch/request/DownloadOptions;->cacheInDiskDisabled:Z

    return-object p0
.end method

.method public setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DownloadOptions;
    .locals 0

    .line 73
    iput-object p1, p0, Lme/panpf/sketch/request/DownloadOptions;->requestLevel:Lme/panpf/sketch/request/RequestLevel;

    return-object p0
.end method
