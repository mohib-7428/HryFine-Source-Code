.class public Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;
.super Ljava/lang/Object;
.source "IronSourceInterstitialAd.java"

# interfaces
.implements Lcom/google/android/gms/ads/mediation/MediationInterstitialAd;


# static fields
.field static final availableInterstitialInstances:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final ironSourceInterstitialListener:Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAdListener;


# instance fields
.field private final instanceID:Ljava/lang/String;

.field private interstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

.field private final mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAd;",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->availableInterstitialInstances:Ljava/util/concurrent/ConcurrentHashMap;

    .line 44
    new-instance v0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAdListener;

    invoke-direct {v0}, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAdListener;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->ironSourceInterstitialListener:Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAdListener;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAd;",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;->getServerParameters()Landroid/os/Bundle;

    move-result-object p1

    .line 60
    const-string v0, "instanceId"

    const-string v1, "0"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-void
.end method

.method static getFromAvailableInstances(Ljava/lang/String;)Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;
    .locals 2

    .line 67
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->availableInterstitialInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method static getIronSourceInterstitialListener()Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAdListener;
    .locals 1

    .line 77
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->ironSourceInterstitialListener:Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAdListener;

    return-object v0
.end method

.method private isParamsValid(Landroid/content/Context;)Z
    .locals 4

    .line 116
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/google/ads/mediation/ironsource/IronSourceAdapterUtils;->validateIronSourceAdLoadParams(Landroid/content/Context;Ljava/lang/String;)Lcom/google/android/gms/ads/AdError;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 118
    invoke-direct {p0, p1}, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V

    return v0

    .line 123
    :cond_0
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    sget-object v1, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->availableInterstitialInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, v1}, Lcom/google/ads/mediation/ironsource/IronSourceAdapterUtils;->canLoadIronSourceAdInstance(Ljava/lang/String;Ljava/util/concurrent/ConcurrentHashMap;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 125
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 126
    const-string v1, "An IronSource interstitial ad is already loading for instance ID: %s"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 128
    new-instance v1, Lcom/google/android/gms/ads/AdError;

    const/16 v2, 0x67

    const-string v3, "com.google.ads.mediation.ironsource"

    invoke-direct {v1, v2, p1, v3}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 130
    invoke-direct {p0, v1}, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V

    return v0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private loadValidConfig(Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;)Z
    .locals 2

    .line 105
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->isParamsValid(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 109
    :cond_0
    sget-object p1, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->availableInterstitialInstances:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object p1, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 111
    const-string v1, "Loading IronSource interstitial ad with instance ID: %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 110
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1
.end method

.method private onAdFailedToLoad(Lcom/google/android/gms/ads/AdError;)V
    .locals 2

    .line 144
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceConstants;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    if-eqz v0, :cond_0

    .line 146
    invoke-interface {v0, p1}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    :cond_0
    return-void
.end method

.method static removeFromAvailableInstances(Ljava/lang/String;)V
    .locals 1

    .line 73
    sget-object v0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->availableInterstitialInstances:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method getInterstitialAdCallback()Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->interstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    return-object v0
.end method

.method public getMediationAdLoadCallback()Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAd;",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-object v0
.end method

.method public loadWaterfallAd(Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;)V
    .locals 1

    .line 95
    invoke-direct {p0, p1}, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->loadValidConfig(Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 99
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdConfiguration;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 100
    iget-object v0, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/ironsource/mediationsdk/IronSource;->loadISDemandOnlyInterstitial(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method setInterstitialAdCallback(Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->interstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    return-void
.end method

.method public showAd(Landroid/content/Context;)V
    .locals 0

    .line 139
    iget-object p1, p0, Lcom/google/ads/mediation/ironsource/IronSourceInterstitialAd;->instanceID:Ljava/lang/String;

    invoke-static {p1}, Lcom/ironsource/mediationsdk/IronSource;->showISDemandOnlyInterstitial(Ljava/lang/String;)V

    return-void
.end method
