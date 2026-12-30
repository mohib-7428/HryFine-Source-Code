.class public Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;
.super Ljava/lang/Object;
.source "PauseDownloadOptionsFilter.java"

# interfaces
.implements Lme/panpf/sketch/optionsfilter/OptionsFilter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Lme/panpf/sketch/request/DownloadOptions;)V
    .locals 1

    .line 31
    instance-of v0, p1, Lme/panpf/sketch/request/LoadOptions;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lme/panpf/sketch/request/DownloadOptions;->getRequestLevel()Lme/panpf/sketch/request/RequestLevel;

    move-result-object v0

    if-nez v0, :cond_0

    .line 32
    sget-object v0, Lme/panpf/sketch/request/RequestLevel;->LOCAL:Lme/panpf/sketch/request/RequestLevel;

    invoke-virtual {p1, v0}, Lme/panpf/sketch/request/DownloadOptions;->setRequestLevel(Lme/panpf/sketch/request/RequestLevel;)Lme/panpf/sketch/request/DownloadOptions;

    :cond_0
    return-void
.end method
