.class public Lme/panpf/sketch/optionsfilter/OptionsFilterManager;
.super Ljava/lang/Object;
.source "OptionsFilterManager.java"


# instance fields
.field private extrasFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lme/panpf/sketch/optionsfilter/OptionsFilter;",
            ">;"
        }
    .end annotation
.end field

.field private inPreferQualityOverSpeedOptionsFilter:Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;

.field private lowQualityOptionsFilter:Lme/panpf/sketch/optionsfilter/LowQualityOptionsFilter;

.field private mobileDataPauseDownloadController:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

.field private pauseDownloadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;

.field private pauseLoadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseLoadOptionsFilter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public add(ILme/panpf/sketch/optionsfilter/OptionsFilter;)Lme/panpf/sketch/optionsfilter/OptionsFilterManager;
    .locals 1

    if-eqz p2, :cond_1

    .line 78
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    if-nez v0, :cond_0

    .line 79
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    .line 81
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_1
    return-object p0
.end method

.method public add(Lme/panpf/sketch/optionsfilter/OptionsFilter;)Lme/panpf/sketch/optionsfilter/OptionsFilterManager;
    .locals 1

    if-eqz p1, :cond_1

    .line 59
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    if-nez v0, :cond_0

    .line 60
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    .line 62
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object p0
.end method

.method public filter(Lme/panpf/sketch/request/DownloadOptions;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 108
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->pauseLoadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseLoadOptionsFilter;

    if-eqz v0, :cond_1

    .line 109
    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/PauseLoadOptionsFilter;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 111
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->pauseDownloadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;

    if-eqz v0, :cond_2

    .line 112
    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 114
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->lowQualityOptionsFilter:Lme/panpf/sketch/optionsfilter/LowQualityOptionsFilter;

    if-eqz v0, :cond_3

    .line 115
    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/LowQualityOptionsFilter;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 117
    :cond_3
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->inPreferQualityOverSpeedOptionsFilter:Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;

    if-eqz v0, :cond_4

    .line 118
    invoke-virtual {v0, p1}, Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    .line 121
    :cond_4
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    if-eqz v0, :cond_5

    .line 122
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lme/panpf/sketch/optionsfilter/OptionsFilter;

    .line 123
    invoke-interface {v1, p1}, Lme/panpf/sketch/optionsfilter/OptionsFilter;->filter(Lme/panpf/sketch/request/DownloadOptions;)V

    goto :goto_0

    :cond_5
    return-void
.end method

.method public isInPreferQualityOverSpeedEnabled()Z
    .locals 1

    .line 189
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->inPreferQualityOverSpeedOptionsFilter:Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isLowQualityImageEnabled()Z
    .locals 1

    .line 169
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->lowQualityOptionsFilter:Lme/panpf/sketch/optionsfilter/LowQualityOptionsFilter;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isMobileDataPauseDownloadEnabled()Z
    .locals 1

    .line 208
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->mobileDataPauseDownloadController:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPauseDownloadEnabled()Z
    .locals 1

    .line 133
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->pauseDownloadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPauseLoadEnabled()Z
    .locals 1

    .line 151
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->pauseLoadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseLoadOptionsFilter;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public remove(Lme/panpf/sketch/optionsfilter/OptionsFilter;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 94
    iget-object v0, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->extrasFilters:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setInPreferQualityOverSpeedEnabled(Z)V
    .locals 1

    .line 198
    invoke-virtual {p0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isInPreferQualityOverSpeedEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_1

    if-eqz p1, :cond_0

    .line 199
    new-instance p1, Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;

    invoke-direct {p1}, Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;-><init>()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->inPreferQualityOverSpeedOptionsFilter:Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;

    :cond_1
    return-void
.end method

.method public setLowQualityImageEnabled(Z)V
    .locals 1

    .line 178
    invoke-virtual {p0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isLowQualityImageEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_1

    if-eqz p1, :cond_0

    .line 179
    new-instance p1, Lme/panpf/sketch/optionsfilter/LowQualityOptionsFilter;

    invoke-direct {p1}, Lme/panpf/sketch/optionsfilter/LowQualityOptionsFilter;-><init>()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->lowQualityOptionsFilter:Lme/panpf/sketch/optionsfilter/LowQualityOptionsFilter;

    :cond_1
    return-void
.end method

.method public setMobileDataPauseDownloadEnabled(Lme/panpf/sketch/Configuration;Z)V
    .locals 1

    .line 217
    invoke-virtual {p0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isMobileDataPauseDownloadEnabled()Z

    move-result v0

    if-eq v0, p2, :cond_2

    if-eqz p2, :cond_1

    .line 219
    iget-object p2, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->mobileDataPauseDownloadController:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

    if-nez p2, :cond_0

    .line 220
    new-instance p2, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

    invoke-direct {p2, p1}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;-><init>(Lme/panpf/sketch/Configuration;)V

    iput-object p2, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->mobileDataPauseDownloadController:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

    .line 222
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->mobileDataPauseDownloadController:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->setOpened(Z)V

    goto :goto_0

    .line 224
    :cond_1
    iget-object p1, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->mobileDataPauseDownloadController:Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;

    if-eqz p1, :cond_2

    const/4 p2, 0x0

    .line 225
    invoke-virtual {p1, p2}, Lme/panpf/sketch/optionsfilter/MobileDataPauseDownloadController;->setOpened(Z)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setPauseDownloadEnabled(Z)V
    .locals 1

    .line 142
    invoke-virtual {p0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseDownloadEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_1

    if-eqz p1, :cond_0

    .line 143
    new-instance p1, Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;

    invoke-direct {p1}, Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;-><init>()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->pauseDownloadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseDownloadOptionsFilter;

    :cond_1
    return-void
.end method

.method public setPauseLoadEnabled(Z)V
    .locals 1

    .line 160
    invoke-virtual {p0}, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->isPauseLoadEnabled()Z

    move-result v0

    if-eq v0, p1, :cond_1

    if-eqz p1, :cond_0

    .line 161
    new-instance p1, Lme/panpf/sketch/optionsfilter/PauseLoadOptionsFilter;

    invoke-direct {p1}, Lme/panpf/sketch/optionsfilter/PauseLoadOptionsFilter;-><init>()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lme/panpf/sketch/optionsfilter/OptionsFilterManager;->pauseLoadOptionsFilter:Lme/panpf/sketch/optionsfilter/PauseLoadOptionsFilter;

    :cond_1
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 234
    const-string v0, "OptionsFilterManager"

    return-object v0
.end method
