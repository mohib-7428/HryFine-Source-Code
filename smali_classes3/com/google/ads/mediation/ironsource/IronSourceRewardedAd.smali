.class public Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;
.super Ljava/lang/Object;
.source "IronSourceRewardedAd.java"

# interfaces
.implements Lcom/google/android/gms/ads/mediation/MediationRewardedAd;


# static fields
.field static final availableInstances:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final ironSourceRewardedListener:Lcom/google/ads/mediation/ironsource/IronSourceRewardedAdListener;


# instance fields
.field private final instanceID:Ljava/lang/String;

.field private final mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationRewardedAd;",
            "Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mediationRewardedAdCallback:Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->availableInstances:Ljava/util/concurrent/ConcurrentHashMap;

    .line 44
    new-instance v0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAdListener;

    invoke-direct {v0}, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAdListener;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->ironSourceRewardedListener:Lcom/google/ads/mediation/ironsource/IronSourceRewardedAdListener;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationRewardedAd;",
            "Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;->getServerParameters()Landroid/os/Bundle;

    move-result-object p1

    .line 60
    const-string v0, "instanceId"

    const-string v1, "0"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-void
.end method

.method static getFromAvailableInstances(Ljava/lang/String;)Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;
    .locals 2

    .line 67
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->availableInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static getIronSourceRewardedListener()Lcom/google/ads/mediation/ironsource/IronSourceRewardedAdListener;
    .locals 1

    .line 77
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->ironSourceRewardedListener:Lcom/google/ads/mediation/ironsource/IronSourceRewardedAdListener;

    return-object v0
.end method

.method private isParamsValid(Landroid/content/Context;)Z
    .locals 4

    .line 114
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/google/ads/mediation/ironsource/IronSourceAdapterUtils;->validateIronSourceAdLoadParams(Landroid/content/Context;Ljava/lang/String;)Lcom/google/android/gms/ads/AdError;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 116
    invoke-direct {p0, p1}, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V

    return v0

    .line 121
    :cond_0
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    sget-object v1, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->availableInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, v1}, Lcom/google/ads/mediation/ironsource/IronSourceAdapterUtils;->canLoadIronSourceAdInstance(Ljava/lang/String;Ljava/util/concurrent/ConcurrentHashMap;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 122
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 123
    const-string v1, "An IronSource Rewarded ad is already loading for instance ID: %s"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 125
    new-instance v1, Lcom/google/android/gms/ads/AdError;

    const/16 v2, 0x67

    const-string v3, "com.google.ads.mediation.ironsource"

    invoke-direct {v1, v2, p1, v3}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 127
    invoke-direct {p0, v1}, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private loadValidConfig(Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;)Z
    .locals 2

    .line 94
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->isParamsValid(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 98
    :cond_0
    sget-object p1, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->availableInstances:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object p1, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Loading IronSource rewarded ad with instance ID: %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1
.end method

.method private onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V
    .locals 2

    .line 143
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    invoke-interface {v0, p1}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    return-void
.end method

.method static removeFromAvailableInstances(Ljava/lang/String;)V
    .locals 1

    .line 73
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->availableInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getMediationAdLoadCallback()Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationRewardedAd;",
            "Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-object v0
.end method

.method getRewardedAdCallback()Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->mediationRewardedAdCallback:Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;

    return-object v0
.end method

.method public loadWaterfallAd(Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;)V
    .locals 1

    .line 104
    invoke-direct {p0, p1}, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->loadValidConfig(Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationRewardedAdConfiguration;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 109
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/ironsource/mediationsdk/IronSource;->loadISDemandOnlyRewardedVideo(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method setRewardedAdCallback(Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->mediationRewardedAdCallback:Lcom/google/android/gms/ads/mediation/MediationRewardedAdCallback;

    return-void
.end method

.method public showAd(Landroid/content/Context;)V
    .locals 2

    .line 136
    sget-object p1, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 137
    const-string v1, "Showing IronSource rewarded ad for instance ID: %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 136
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceRewardedAd;->instanceID:Ljava/lang/String;

    invoke-static {p1}, Lcom/ironsource/mediationsdk/IronSource;->showISDemandOnlyRewardedVideo(Ljava/lang/String;)V

    return-void
.end method
