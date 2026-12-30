.class public final Lcom/google/ads/mediation/line/LineInterstitialAd;
.super Ljava/lang/Object;
.source "LineInterstitialAd.kt"

# interfaces
.implements Lcom/google/android/gms/ads/mediation/MediationInterstitialAd;
.implements Lcom/five_corp/ad/FiveAdLoadListener;
.implements Lcom/five_corp/ad/FiveAdInterstitialEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ads/mediation/line/LineInterstitialAd$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u0000 \'2\u00020\u00012\u00020\u00022\u00020\u0003:\u0001\'BG\u0008\u0002\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u000b0\n\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r\u00a2\u0006\u0002\u0010\u000eJ\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u000e\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0010\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0010H\u0016J\u0010\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001bH\u0016J\u0018\u0010\u001c\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u001eH\u0016J\u0010\u0010\u001f\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0010H\u0016J\u0010\u0010 \u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0010H\u0016J\u0010\u0010!\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0010H\u0016J\u0010\u0010\"\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0010H\u0016J\u0010\u0010#\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0010H\u0016J\u0018\u0010$\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u00102\u0006\u0010\u001d\u001a\u00020\u001eH\u0016J\u0010\u0010%\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0010H\u0016J\u0010\u0010&\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006("
    }
    d2 = {
        "Lcom/google/ads/mediation/line/LineInterstitialAd;",
        "Lcom/google/android/gms/ads/mediation/MediationInterstitialAd;",
        "Lcom/five_corp/ad/FiveAdLoadListener;",
        "Lcom/five_corp/ad/FiveAdInterstitialEventListener;",
        "appId",
        "",
        "slotId",
        "bidResponse",
        "watermark",
        "mediationAdLoadCallback",
        "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;",
        "Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;",
        "networkExtras",
        "Landroid/os/Bundle;",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Landroid/os/Bundle;)V",
        "interstitialAd",
        "Lcom/five_corp/ad/FiveAdInterstitial;",
        "mediationInterstitialAdCallback",
        "loadAd",
        "",
        "context",
        "Landroid/content/Context;",
        "loadRtbAd",
        "onClick",
        "fiveAdInterstitial",
        "onFiveAdLoad",
        "ad",
        "Lcom/five_corp/ad/FiveAdInterface;",
        "onFiveAdLoadError",
        "errorCode",
        "Lcom/five_corp/ad/FiveAdErrorCode;",
        "onFullScreenClose",
        "onFullScreenOpen",
        "onImpression",
        "onPause",
        "onPlay",
        "onViewError",
        "onViewThrough",
        "showAd",
        "Companion",
        "line_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/google/ads/mediation/line/LineInterstitialAd$Companion;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final appId:Ljava/lang/String;

.field private final bidResponse:Ljava/lang/String;

.field private interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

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

.field private mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

.field private final networkExtras:Landroid/os/Bundle;

.field private final slotId:Ljava/lang/String;

.field private final watermark:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/ads/mediation/line/LineInterstitialAd$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/ads/mediation/line/LineInterstitialAd$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/google/ads/mediation/line/LineInterstitialAd;->Companion:Lcom/google/ads/mediation/line/LineInterstitialAd$Companion;

    .line 169
    const-class v0, Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-static {v0}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAd;",
            "Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->appId:Ljava/lang/String;

    .line 42
    iput-object p2, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->slotId:Ljava/lang/String;

    .line 43
    iput-object p3, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->bidResponse:Ljava/lang/String;

    .line 44
    iput-object p4, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->watermark:Ljava/lang/String;

    .line 45
    iput-object p5, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    .line 47
    iput-object p6, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->networkExtras:Landroid/os/Bundle;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Landroid/os/Bundle;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/google/ads/mediation/line/LineInterstitialAd;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Landroid/os/Bundle;)V

    return-void
.end method

.method public static final synthetic access$getInterstitialAd$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Lcom/five_corp/ad/FiveAdInterstitial;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

    return-object p0
.end method

.method public static final synthetic access$getMediationAdLoadCallback$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-object p0
.end method

.method public static final synthetic access$getNetworkExtras$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Landroid/os/Bundle;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->networkExtras:Landroid/os/Bundle;

    return-object p0
.end method

.method public static final synthetic access$setInterstitialAd$p(Lcom/google/ads/mediation/line/LineInterstitialAd;Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

    return-void
.end method

.method public static final synthetic access$setMediationInterstitialAdCallback$p(Lcom/google/ads/mediation/line/LineInterstitialAd;Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    return-void
.end method


# virtual methods
.method public final loadAd(Landroid/content/Context;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->slotId:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 64
    :cond_0
    sget-object v0, Lcom/google/ads/mediation/line/LineInitializer;->INSTANCE:Lcom/google/ads/mediation/line/LineInitializer;

    iget-object v1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->appId:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcom/google/ads/mediation/line/LineInitializer;->initialize(Landroid/content/Context;Ljava/lang/String;)V

    .line 65
    sget-object v0, Lcom/google/ads/mediation/line/LineSdkFactory;->INSTANCE:Lcom/google/ads/mediation/line/LineSdkFactory;

    invoke-virtual {v0}, Lcom/google/ads/mediation/line/LineSdkFactory;->getDelegate$line_release()Lcom/google/ads/mediation/line/SdkFactory;

    move-result-object v0

    iget-object v1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->slotId:Ljava/lang/String;

    invoke-interface {v0, p1, v1}, Lcom/google/ads/mediation/line/SdkFactory;->createFiveAdInterstitial(Landroid/content/Context;Ljava/lang/String;)Lcom/five_corp/ad/FiveAdInterstitial;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

    const/4 v0, 0x0

    .line 66
    const-string v1, "interstitialAd"

    if-nez p1, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_1
    move-object v2, p0

    check-cast v2, Lcom/five_corp/ad/FiveAdLoadListener;

    invoke-virtual {p1, v2}, Lcom/five_corp/ad/FiveAdInterstitial;->setLoadListener(Lcom/five_corp/ad/FiveAdLoadListener;)V

    .line 67
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->networkExtras:Landroid/os/Bundle;

    if-eqz p1, :cond_3

    .line 68
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

    if-nez p1, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_2
    iget-object v2, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->networkExtras:Landroid/os/Bundle;

    const-string v3, "enableAdSound"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/five_corp/ad/FiveAdInterstitial;->enableSound(Z)V

    .line 70
    :cond_3
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

    if-nez p1, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move-object v0, p1

    :goto_0
    invoke-virtual {v0}, Lcom/five_corp/ad/FiveAdInterstitial;->loadAdAsync()V

    return-void

    .line 56
    :cond_5
    :goto_1
    new-instance p1, Lcom/google/android/gms/ads/AdError;

    .line 58
    const-string v0, "Missing or invalid Slot ID configured for this ad source instance in the AdMob or Ad Manager UI."

    .line 59
    const-string v1, "com.google.ads.mediation.line"

    const/16 v2, 0x66

    .line 56
    invoke-direct {p1, v2, v0, v1}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    invoke-interface {v0, p1}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    return-void
.end method

.method public final loadRtbAd(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    sget-object v0, Lcom/google/ads/mediation/line/LineInitializer;->INSTANCE:Lcom/google/ads/mediation/line/LineInitializer;

    iget-object v1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->appId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/ads/mediation/line/LineInitializer;->getFiveAdConfig(Ljava/lang/String;)Lcom/five_corp/ad/FiveAdConfig;

    move-result-object v0

    .line 75
    invoke-static {p1, v0}, Lcom/five_corp/ad/AdLoader;->forConfig(Landroid/content/Context;Lcom/five_corp/ad/FiveAdConfig;)Lcom/five_corp/ad/AdLoader;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 76
    :cond_0
    new-instance v0, Lcom/five_corp/ad/BidData;

    iget-object v1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->bidResponse:Ljava/lang/String;

    iget-object v2, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->watermark:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/five_corp/ad/BidData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    new-instance v1, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;

    invoke-direct {v1, p0}, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;-><init>(Lcom/google/ads/mediation/line/LineInterstitialAd;)V

    check-cast v1, Lcom/five_corp/ad/AdLoader$LoadInterstitialAdCallback;

    .line 77
    invoke-virtual {p1, v0, v1}, Lcom/five_corp/ad/AdLoader;->loadInterstitialAd(Lcom/five_corp/ad/BidData;Lcom/five_corp/ad/AdLoader$LoadInterstitialAdCallback;)V

    return-void
.end method

.method public onClick(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 1

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    sget-object p1, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    const-string v0, "Line interstitial ad did record a click."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    if-eqz p1, :cond_0

    .line 133
    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;->reportAdClicked()V

    .line 134
    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;->onAdLeftApplication()V

    :cond_0
    return-void
.end method

.method public onFiveAdLoad(Lcom/five_corp/ad/FiveAdInterface;)V
    .locals 3

    const-string v0, "ad"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    sget-object v0, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    invoke-interface {p1}, Lcom/five_corp/ad/FiveAdInterface;->getSlotId()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Finished loading Line Interstitial Ad for slotId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    invoke-interface {p1, p0}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onSuccess(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    iput-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    .line 105
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

    if-nez p1, :cond_0

    const-string p1, "interstitialAd"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    move-object v0, p0

    check-cast v0, Lcom/five_corp/ad/FiveAdInterstitialEventListener;

    invoke-virtual {p1, v0}, Lcom/five_corp/ad/FiveAdInterstitial;->setEventListener(Lcom/five_corp/ad/FiveAdInterstitialEventListener;)V

    return-void
.end method

.method public onFiveAdLoadError(Lcom/five_corp/ad/FiveAdInterface;Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 2

    const-string v0, "ad"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "errorCode"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    new-instance p1, Lcom/google/android/gms/ads/AdError;

    .line 111
    iget v0, p2, Lcom/five_corp/ad/FiveAdErrorCode;->value:I

    .line 112
    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-virtual {p2}, Lcom/five_corp/ad/FiveAdErrorCode;->name()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const/4 v1, 0x1

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    const-string v1, "FiveAd SDK returned a load error with code %s."

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "format(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    const-string v1, "com.five_corp.ad"

    .line 110
    invoke-direct {p1, v0, p2, v1}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 115
    sget-object p2, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object p2, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    invoke-interface {p2, p1}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    return-void
.end method

.method public onFullScreenClose(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 1

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    sget-object p1, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    const-string v0, "Line interstitial ad closed"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;->onAdClosed()V

    :cond_0
    return-void
.end method

.method public onFullScreenOpen(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 1

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    sget-object p1, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    const-string v0, "Line interstitial video ad opened"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;->onAdOpened()V

    :cond_0
    return-void
.end method

.method public onImpression(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 1

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    sget-object p1, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    const-string v0, "Line interstitial ad recorded an impression."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;->reportAdImpression()V

    :cond_0
    return-void
.end method

.method public onPause(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 1

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    sget-object p1, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    const-string v0, "Line interstitial video ad paused"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPlay(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 1

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    sget-object p1, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    const-string v0, "Line interstitial video ad played"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onViewError(Lcom/five_corp/ad/FiveAdInterstitial;Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 2

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "errorCode"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    new-instance p1, Lcom/google/android/gms/ads/AdError;

    .line 122
    iget v0, p2, Lcom/five_corp/ad/FiveAdErrorCode;->value:I

    .line 123
    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    invoke-virtual {p2}, Lcom/five_corp/ad/FiveAdErrorCode;->name()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const/4 v1, 0x1

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    const-string v1, "FiveAd SDK could not show ad with error with code %s."

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "format(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    const-string v1, "com.five_corp.ad"

    .line 121
    invoke-direct {p1, v0, p2, v1}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 126
    sget-object p2, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    iget-object p2, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->mediationInterstitialAdCallback:Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    if-eqz p2, :cond_0

    invoke-interface {p2, p1}, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;->onAdFailedToShow(Lcom/google/android/gms/ads/AdError;)V

    :cond_0
    return-void
.end method

.method public onViewThrough(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 1

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 159
    sget-object p1, Lcom/google/ads/mediation/line/LineInterstitialAd;->TAG:Ljava/lang/String;

    const-string v0, "Line interstitial video ad viewed"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public showAd(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd;->interstitialAd:Lcom/five_corp/ad/FiveAdInterstitial;

    if-nez p1, :cond_0

    const-string p1, "interstitialAd"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p1}, Lcom/five_corp/ad/FiveAdInterstitial;->showAd()V

    return-void
.end method
