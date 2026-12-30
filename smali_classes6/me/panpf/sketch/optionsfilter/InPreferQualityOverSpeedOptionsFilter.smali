.class public Lme/panpf/sketch/optionsfilter/InPreferQualityOverSpeedOptionsFilter;
.super Ljava/lang/Object;
.source "InPreferQualityOverSpeedOptionsFilter.java"

# interfaces
.implements Lme/panpf/sketch/optionsfilter/OptionsFilter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Lme/panpf/sketch/request/DownloadOptions;)V
    .locals 1

    .line 29
    instance-of v0, p1, Lme/panpf/sketch/request/LoadOptions;

    if-eqz v0, :cond_0

    .line 30
    check-cast p1, Lme/panpf/sketch/request/LoadOptions;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lme/panpf/sketch/request/LoadOptions;->setInPreferQualityOverSpeed(Z)Lme/panpf/sketch/request/LoadOptions;

    :cond_0
    return-void
.end method
