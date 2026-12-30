.class public Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;
.super Ljava/lang/Object;
.source "IronSourceBannerAd.java"

# interfaces
.implements Lcom/google/android/gms/ads/mediation/MediationBannerAd;


# static fields
.field static final availableBannerInstances:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final ironSourceBannerListener:Lcom/google/ads/mediation/ironsource/IronSourceBannerAdListener;


# instance fields
.field private final adLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationBannerAd;",
            "Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;",
            ">;"
        }
    .end annotation
.end field

.field private bannerAdCallback:Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;

.field private bannerSizeIronSource:Lcom/ironsource/mediationsdk/ISBannerSize;

.field private ironSourceAdView:Landroid/widget/FrameLayout;

.field private ironSourceBannerLayout:Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->availableBannerInstances:Ljava/util/concurrent/ConcurrentHashMap;

    .line 50
    new-instance v0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAdListener;

    invoke-direct {v0}, Lcom/google/ads/mediation/ironsource/IronSourceBannerAdListener;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceBannerListener:Lcom/google/ads/mediation/ironsource/IronSourceBannerAdListener;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationBannerAd;",
            "Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;",
            ">;)V"
        }
    .end annotation

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->adLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-void
.end method

.method static clearAllAvailableInstancesExceptOne(Ljava/lang/String;)V
    .locals 5

    .line 108
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->availableBannerInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 109
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 110
    sget-object v2, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    const-string v3, "IronSource Banner Destroy ad with instance ID: %s"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    .line 112
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 110
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    invoke-static {v1}, Lcom/ironsource/mediationsdk/IronSource;->destroyISDemandOnlyBanner(Ljava/lang/String;)V

    .line 114
    invoke-static {v1}, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->removeFromAvailableInstances(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static getFromAvailableInstances(Ljava/lang/String;)Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;
    .locals 2

    .line 94
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->availableBannerInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 95
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private isParamsValid(Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;Lcom/google/ads/mediation/ironsource/MediationUtilsWrapper;)Z
    .locals 5

    .line 143
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;->getServerParameters()Landroid/os/Bundle;

    move-result-object v0

    .line 144
    const-string v1, "instanceId"

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 145
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 148
    invoke-static {v1, v0}, Lcom/google/ads/mediation/ironsource/IronSourceAdapterUtils;->validateIronSourceAdLoadParams(Landroid/content/Context;Ljava/lang/String;)Lcom/google/android/gms/ads/AdError;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 150
    invoke-direct {p0, v2}, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V

    return v3

    .line 155
    :cond_0
    sget-object v2, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->availableBannerInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0, v2}, Lcom/google/ads/mediation/ironsource/IronSourceAdapterUtils;->canLoadIronSourceAdInstance(Ljava/lang/String;Ljava/util/concurrent/ConcurrentHashMap;)Z

    move-result v2

    const-string v4, "com.google.ads.mediation.ironsource"

    if-nez v2, :cond_1

    .line 156
    new-instance p1, Lcom/google/android/gms/ads/AdError;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "An IronSource banner is already loaded for instance ID: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x67

    invoke-direct {p1, v0, p2, v4}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-direct {p0, p1}, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V

    return v3

    .line 165
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;->getAdSize()Lcom/google/android/gms/ads/AdSize;

    move-result-object p1

    .line 167
    invoke-static {v1, p1, p2}, Lcom/google/ads/mediation/ironsource/IronSourceAdapterUtils;->getISBannerSizeFromGoogleAdSize(Landroid/content/Context;Lcom/google/android/gms/ads/AdSize;Lcom/google/ads/mediation/ironsource/MediationUtilsWrapper;)Lcom/ironsource/mediationsdk/ISBannerSize;

    move-result-object p2

    iput-object p2, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->bannerSizeIronSource:Lcom/ironsource/mediationsdk/ISBannerSize;

    if-nez p2, :cond_2

    .line 169
    new-instance p2, Lcom/google/android/gms/ads/AdError;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "There is no matching IronSource banner ad size for Google ad size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x69

    invoke-direct {p2, v0, p1, v4}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 174
    invoke-direct {p0, p2}, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V

    return v3

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method private onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V
    .locals 2

    .line 189
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->adLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    if-eqz v0, :cond_0

    .line 191
    invoke-interface {v0, p1}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    :cond_0
    return-void
.end method

.method static removeFromAvailableInstances(Ljava/lang/String;)V
    .locals 1

    .line 100
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->availableBannerInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method getAdLoadCallback()Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationBannerAd;",
            "Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;",
            ">;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->adLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-object v0
.end method

.method getBannerAdCallback()Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->bannerAdCallback:Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;

    return-object v0
.end method

.method getIronSourceAdView()Landroid/widget/FrameLayout;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceAdView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method getIronSourceBannerLayout()Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceBannerLayout:Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceAdView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public loadAd(Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;Lcom/google/ads/mediation/ironsource/MediationUtilsWrapper;)V
    .locals 3

    .line 122
    invoke-direct {p0, p1, p2}, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->isParamsValid(Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;Lcom/google/ads/mediation/ironsource/MediationUtilsWrapper;)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 126
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;->getServerParameters()Landroid/os/Bundle;

    move-result-object p2

    .line 127
    const-string v0, "instanceId"

    const-string v1, "0"

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 128
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationBannerAdConfiguration;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 130
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    .line 131
    sget-object v1, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->availableBannerInstances:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p2, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceAdView:Landroid/widget/FrameLayout;

    .line 133
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->bannerSizeIronSource:Lcom/ironsource/mediationsdk/ISBannerSize;

    invoke-static {v0, p1}, Lcom/ironsource/mediationsdk/IronSource;->createBannerForDemandOnly(Landroid/app/Activity;Lcom/ironsource/mediationsdk/ISBannerSize;)Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceBannerLayout:Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;

    .line 134
    sget-object v1, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceBannerListener:Lcom/google/ads/mediation/ironsource/IronSourceBannerAdListener;

    invoke-virtual {p1, v1}, Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;->setBannerDemandOnlyListener(Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerListener;)V

    .line 135
    sget-object p1, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    const-string v1, "Loading IronSource banner ad with instance ID: %s"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->ironSourceBannerLayout:Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;

    invoke-static {v0, p1, p2}, Lcom/ironsource/mediationsdk/IronSource;->loadISDemandOnlyBanner(Landroid/app/Activity;Lcom/ironsource/mediationsdk/demandOnly/ISDemandOnlyBannerLayout;Ljava/lang/String;)V

    return-void
.end method

.method setBannerAdCallback(Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceBannerAd;->bannerAdCallback:Lcom/google/android/gms/ads/mediation/MediationBannerAdCallback;

    return-void
.end method
