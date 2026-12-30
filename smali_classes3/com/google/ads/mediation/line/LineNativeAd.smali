.class public final Lcom/google/ads/mediation/line/LineNativeAd;
.super Lcom/google/android/gms/ads/mediation/NativeAdMapper;
.source "LineNativeAd.kt"

# interfaces
.implements Lcom/five_corp/ad/FiveAdLoadListener;
.implements Lcom/five_corp/ad/FiveAdNativeEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ads/mediation/line/LineNativeAd$Companion;,
        Lcom/google/ads/mediation/line/LineNativeAd$LineNativeImage;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLineNativeAd.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LineNativeAd.kt\ncom/google/ads/mediation/line/LineNativeAd\n+ 2 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n*L\n1#1,334:1\n310#2,11:335\n*S KotlinDebug\n*F\n+ 1 LineNativeAd.kt\ncom/google/ads/mediation/line/LineNativeAd\n*L\n163#1:335,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000v\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0004\u0018\u0000 82\u00020\u00012\u00020\u00022\u00020\u0003:\u000289B]\u0008\u0002\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0008\u0012\u0006\u0010\n\u001a\u00020\u0008\u0012\u0006\u0010\u000b\u001a\u00020\u0008\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r\u0012\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00100\u000f\u0012\u0006\u0010\u0011\u001a\u00020\u0012\u00a2\u0006\u0002\u0010\u0013J\u0018\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001aH\u0002J\u0018\u0010\u001c\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001aH\u0002J\u0006\u0010\u001d\u001a\u00020\u001eJ\u000e\u0010\u001f\u001a\u00020\u0018H\u0082@\u00a2\u0006\u0002\u0010 J\u0006\u0010!\u001a\u00020\u001eJ\u000e\u0010\"\u001a\u00020\u001eH\u0082@\u00a2\u0006\u0002\u0010 J\u0010\u0010#\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0016H\u0016J\u0010\u0010%\u001a\u00020\u001e2\u0006\u0010&\u001a\u00020\'H\u0016J\u0018\u0010(\u001a\u00020\u001e2\u0006\u0010&\u001a\u00020\'2\u0006\u0010)\u001a\u00020*H\u0016J\u0010\u0010+\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0016H\u0016J\u0010\u0010,\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0016H\u0016J\u0010\u0010-\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0016H\u0016J\u0010\u0010.\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0016H\u0016J\u0018\u0010/\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u00162\u0006\u00100\u001a\u00020*H\u0016J\u0010\u00101\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0016H\u0016J8\u00102\u001a\u00020\u001e2\u0006\u00103\u001a\u0002042\u0012\u00105\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u000204062\u0012\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020406H\u0016R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00100\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006:"
    }
    d2 = {
        "Lcom/google/ads/mediation/line/LineNativeAd;",
        "Lcom/google/android/gms/ads/mediation/NativeAdMapper;",
        "Lcom/five_corp/ad/FiveAdLoadListener;",
        "Lcom/five_corp/ad/FiveAdNativeEventListener;",
        "weakContext",
        "Ljava/lang/ref/WeakReference;",
        "Landroid/content/Context;",
        "appId",
        "",
        "slotId",
        "bidResponse",
        "watermark",
        "nativeAdOptions",
        "Lcom/google/android/gms/ads/nativead/NativeAdOptions;",
        "mediationNativeAdLoadCallback",
        "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;",
        "Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;",
        "adapterScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "(Ljava/lang/ref/WeakReference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/nativead/NativeAdOptions;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Lkotlinx/coroutines/CoroutineScope;)V",
        "mediationNativeAdCallback",
        "nativeAd",
        "Lcom/five_corp/ad/FiveAdNative;",
        "isVersionGreaterThanOrEqualTo",
        "",
        "version1",
        "Lcom/google/android/gms/ads/VersionInfo;",
        "version2",
        "isVersionLowerThan",
        "loadAd",
        "",
        "loadImages",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadRtbAd",
        "mapNativeAd",
        "onClick",
        "fiveAdNative",
        "onFiveAdLoad",
        "ad",
        "Lcom/five_corp/ad/FiveAdInterface;",
        "onFiveAdLoadError",
        "errorCode",
        "Lcom/five_corp/ad/FiveAdErrorCode;",
        "onImpression",
        "onPause",
        "onPlay",
        "onRemove",
        "onViewError",
        "fiveAdErrorCode",
        "onViewThrough",
        "trackViews",
        "containerView",
        "Landroid/view/View;",
        "clickableAssetViews",
        "",
        "nonClickableAssetViews",
        "Companion",
        "LineNativeImage",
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
.field public static final Companion:Lcom/google/ads/mediation/line/LineNativeAd$Companion;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final adapterScope:Lkotlinx/coroutines/CoroutineScope;

.field private final appId:Ljava/lang/String;

.field private final bidResponse:Ljava/lang/String;

.field private mediationNativeAdCallback:Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;

.field private final mediationNativeAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/NativeAdMapper;",
            "Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;",
            ">;"
        }
    .end annotation
.end field

.field private nativeAd:Lcom/five_corp/ad/FiveAdNative;

.field private final nativeAdOptions:Lcom/google/android/gms/ads/nativead/NativeAdOptions;

.field private final slotId:Ljava/lang/String;

.field private final watermark:Ljava/lang/String;

.field private final weakContext:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/google/ads/mediation/line/LineNativeAd$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/ads/mediation/line/LineNativeAd$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/google/ads/mediation/line/LineNativeAd;->Companion:Lcom/google/ads/mediation/line/LineNativeAd$Companion;

    .line 289
    const-class v0, Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {v0}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/nativead/NativeAdOptions;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/google/android/gms/ads/nativead/NativeAdOptions;",
            "Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback<",
            "Lcom/google/android/gms/ads/mediation/NativeAdMapper;",
            "Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            ")V"
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Lcom/google/android/gms/ads/mediation/NativeAdMapper;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->weakContext:Ljava/lang/ref/WeakReference;

    .line 57
    iput-object p2, p0, Lcom/google/ads/mediation/line/LineNativeAd;->appId:Ljava/lang/String;

    .line 58
    iput-object p3, p0, Lcom/google/ads/mediation/line/LineNativeAd;->slotId:Ljava/lang/String;

    .line 59
    iput-object p4, p0, Lcom/google/ads/mediation/line/LineNativeAd;->bidResponse:Ljava/lang/String;

    .line 60
    iput-object p5, p0, Lcom/google/ads/mediation/line/LineNativeAd;->watermark:Ljava/lang/String;

    .line 61
    iput-object p6, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAdOptions:Lcom/google/android/gms/ads/nativead/NativeAdOptions;

    .line 62
    iput-object p7, p0, Lcom/google/ads/mediation/line/LineNativeAd;->mediationNativeAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    .line 64
    iput-object p8, p0, Lcom/google/ads/mediation/line/LineNativeAd;->adapterScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/nativead/NativeAdOptions;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct/range {p0 .. p8}, Lcom/google/ads/mediation/line/LineNativeAd;-><init>(Ljava/lang/ref/WeakReference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/ads/nativead/NativeAdOptions;Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public static final synthetic access$getAdapterScope$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->adapterScope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getMediationNativeAdLoadCallback$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->mediationNativeAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    return-object p0
.end method

.method public static final synthetic access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAd:Lcom/five_corp/ad/FiveAdNative;

    return-object p0
.end method

.method public static final synthetic access$getNativeAdOptions$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/google/android/gms/ads/nativead/NativeAdOptions;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAdOptions:Lcom/google/android/gms/ads/nativead/NativeAdOptions;

    return-object p0
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .locals 1

    .line 54
    sget-object v0, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getWeakContext$p(Lcom/google/ads/mediation/line/LineNativeAd;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->weakContext:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static final synthetic access$isVersionGreaterThanOrEqualTo(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/google/ads/mediation/line/LineNativeAd;->isVersionGreaterThanOrEqualTo(Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isVersionLowerThan(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/google/ads/mediation/line/LineNativeAd;->isVersionLowerThan(Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$loadImages(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/google/ads/mediation/line/LineNativeAd;->loadImages(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$mapNativeAd(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/google/ads/mediation/line/LineNativeAd;->mapNativeAd(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setMediationNativeAdCallback$p(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->mediationNativeAdCallback:Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;

    return-void
.end method

.method public static final synthetic access$setNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/five_corp/ad/FiveAdNative;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAd:Lcom/five_corp/ad/FiveAdNative;

    return-void
.end method

.method private final isVersionGreaterThanOrEqualTo(Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z
    .locals 4

    .line 254
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v1

    const/4 v2, 0x1

    if-le v0, v1, :cond_0

    return v2

    .line 256
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_3

    .line 257
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v1

    if-le v0, v1, :cond_1

    return v2

    .line 259
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 260
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMicroVersion()I

    move-result p1

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMicroVersion()I

    move-result p2

    if-lt p1, p2, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    return v2

    :cond_3
    return v3
.end method

.method private final isVersionLowerThan(Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z
    .locals 4

    .line 267
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_0

    return v2

    .line 269
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMajorVersion()I

    move-result v1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_3

    .line 270
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v1

    if-ge v0, v1, :cond_1

    return v2

    .line 272
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMinorVersion()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 273
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VersionInfo;->getMicroVersion()I

    move-result p1

    invoke-virtual {p2}, Lcom/google/android/gms/ads/VersionInfo;->getMicroVersion()I

    move-result p2

    if-ge p1, p2, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    return v2

    :cond_3
    return v3
.end method

.method private final loadImages(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 336
    new-instance v0, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {p1}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 342
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 343
    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CancellableContinuation;

    .line 164
    invoke-static {p0}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "nativeAd"

    if-nez v2, :cond_0

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_0
    new-instance v5, Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$1;

    invoke-direct {v5, p0}, Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$1;-><init>(Lcom/google/ads/mediation/line/LineNativeAd;)V

    check-cast v5, Lcom/five_corp/ad/FiveAdNative$LoadImageCallback;

    invoke-virtual {v2, v5}, Lcom/five_corp/ad/FiveAdNative;->loadIconImageAsync(Lcom/five_corp/ad/FiveAdNative$LoadImageCallback;)V

    .line 170
    invoke-static {p0}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    new-instance v2, Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$2;

    invoke-direct {v2, p0, v1}, Lcom/google/ads/mediation/line/LineNativeAd$loadImages$2$2;-><init>(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlinx/coroutines/CancellableContinuation;)V

    check-cast v2, Lcom/five_corp/ad/FiveAdNative$LoadImageCallback;

    invoke-virtual {v3, v2}, Lcom/five_corp/ad/FiveAdNative;->loadInformationIconImageAsync(Lcom/five_corp/ad/FiveAdNative$LoadImageCallback;)V

    .line 344
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 335
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_2

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_2
    return-object v0
.end method

.method private final mapNativeAd(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 127
    new-instance v0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;-><init>(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p1}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method


# virtual methods
.method public final loadAd()V
    .locals 4

    .line 71
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->weakContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 75
    :cond_0
    iget-object v1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->slotId:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_7

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    .line 85
    :cond_1
    sget-object v1, Lcom/google/ads/mediation/line/LineInitializer;->INSTANCE:Lcom/google/ads/mediation/line/LineInitializer;

    iget-object v2, p0, Lcom/google/ads/mediation/line/LineNativeAd;->appId:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/google/ads/mediation/line/LineInitializer;->initialize(Landroid/content/Context;Ljava/lang/String;)V

    .line 86
    sget-object v1, Lcom/google/ads/mediation/line/LineSdkFactory;->INSTANCE:Lcom/google/ads/mediation/line/LineSdkFactory;

    invoke-virtual {v1}, Lcom/google/ads/mediation/line/LineSdkFactory;->getDelegate$line_release()Lcom/google/ads/mediation/line/SdkFactory;

    move-result-object v1

    iget-object v2, p0, Lcom/google/ads/mediation/line/LineNativeAd;->slotId:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Lcom/google/ads/mediation/line/SdkFactory;->createFiveAdNative(Landroid/content/Context;Ljava/lang/String;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v0

    iput-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAd:Lcom/five_corp/ad/FiveAdNative;

    .line 87
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAdOptions:Lcom/google/android/gms/ads/nativead/NativeAdOptions;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/google/android/gms/ads/nativead/NativeAdOptions;->getVideoOptions()Lcom/google/android/gms/ads/VideoOptions;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v1

    .line 88
    :goto_0
    const-string v2, "nativeAd"

    if-eqz v0, :cond_4

    .line 89
    iget-object v3, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAd:Lcom/five_corp/ad/FiveAdNative;

    if-nez v3, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v1

    :cond_3
    invoke-virtual {v0}, Lcom/google/android/gms/ads/VideoOptions;->getStartMuted()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {v3, v0}, Lcom/five_corp/ad/FiveAdNative;->enableSound(Z)V

    .line 91
    :cond_4
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAd:Lcom/five_corp/ad/FiveAdNative;

    if-nez v0, :cond_5

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_5
    move-object v3, p0

    check-cast v3, Lcom/five_corp/ad/FiveAdLoadListener;

    invoke-virtual {v0, v3}, Lcom/five_corp/ad/FiveAdNative;->setLoadListener(Lcom/five_corp/ad/FiveAdLoadListener;)V

    .line 92
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAd:Lcom/five_corp/ad/FiveAdNative;

    if-nez v0, :cond_6

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    move-object v1, v0

    :goto_1
    invoke-virtual {v1}, Lcom/five_corp/ad/FiveAdNative;->loadAdAsync()V

    return-void

    .line 77
    :cond_7
    :goto_2
    new-instance v0, Lcom/google/android/gms/ads/AdError;

    .line 79
    const-string v1, "Missing or invalid Slot ID configured for this ad source instance in the AdMob or Ad Manager UI."

    .line 80
    const-string v2, "com.google.ads.mediation.line"

    const/16 v3, 0x66

    .line 77
    invoke-direct {v0, v3, v1, v2}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 82
    iget-object v1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->mediationNativeAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    invoke-interface {v1, v0}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    return-void
.end method

.method public final loadRtbAd()V
    .locals 4

    .line 96
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd;->weakContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 100
    :cond_0
    sget-object v1, Lcom/google/ads/mediation/line/LineInitializer;->INSTANCE:Lcom/google/ads/mediation/line/LineInitializer;

    iget-object v2, p0, Lcom/google/ads/mediation/line/LineNativeAd;->appId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/google/ads/mediation/line/LineInitializer;->getFiveAdConfig(Ljava/lang/String;)Lcom/five_corp/ad/FiveAdConfig;

    move-result-object v1

    .line 101
    invoke-static {v0, v1}, Lcom/five_corp/ad/AdLoader;->forConfig(Landroid/content/Context;Lcom/five_corp/ad/FiveAdConfig;)Lcom/five_corp/ad/AdLoader;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 102
    :cond_1
    new-instance v1, Lcom/five_corp/ad/BidData;

    iget-object v2, p0, Lcom/google/ads/mediation/line/LineNativeAd;->bidResponse:Ljava/lang/String;

    iget-object v3, p0, Lcom/google/ads/mediation/line/LineNativeAd;->watermark:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/five_corp/ad/BidData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    new-instance v2, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;

    invoke-direct {v2, p0}, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;-><init>(Lcom/google/ads/mediation/line/LineNativeAd;)V

    check-cast v2, Lcom/five_corp/ad/AdLoader$LoadNativeAdCallback;

    .line 103
    invoke-virtual {v0, v1, v2}, Lcom/five_corp/ad/AdLoader;->loadNativeAd(Lcom/five_corp/ad/BidData;Lcom/five_corp/ad/AdLoader$LoadNativeAdCallback;)V

    return-void
.end method

.method public onClick(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 1

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    sget-object p1, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    const-string v0, "Line native ad did record a click."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->mediationNativeAdCallback:Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;

    if-eqz p1, :cond_0

    .line 223
    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;->reportAdClicked()V

    .line 224
    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;->onAdLeftApplication()V

    :cond_0
    return-void
.end method

.method public onFiveAdLoad(Lcom/five_corp/ad/FiveAdInterface;)V
    .locals 7

    const-string v0, "ad"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    sget-object v0, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    invoke-interface {p1}, Lcom/five_corp/ad/FiveAdInterface;->getSlotId()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Finished loading Line Native Ad for slotId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    iget-object v1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->adapterScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/google/ads/mediation/line/LineNativeAd$onFiveAdLoad$1;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/google/ads/mediation/line/LineNativeAd$onFiveAdLoad$1;-><init>(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)V

    move-object v4, p1

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    return-void
.end method

.method public onFiveAdLoadError(Lcom/five_corp/ad/FiveAdInterface;Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 2

    const-string v0, "ad"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "errorCode"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 204
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->adapterScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 206
    new-instance p1, Lcom/google/android/gms/ads/AdError;

    .line 207
    iget v0, p2, Lcom/five_corp/ad/FiveAdErrorCode;->value:I

    .line 208
    invoke-virtual {p2}, Lcom/five_corp/ad/FiveAdErrorCode;->name()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    const-string v1, "FiveAd SDK returned a load error with code %s."

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "format(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    const-string v1, "com.five_corp.ad"

    .line 206
    invoke-direct {p1, v0, p2, v1}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 211
    sget-object p2, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    iget-object p2, p0, Lcom/google/ads/mediation/line/LineNativeAd;->mediationNativeAdLoadCallback:Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    invoke-interface {p2, p1}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    return-void
.end method

.method public onImpression(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 1

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    sget-object p1, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    const-string v0, "Line native ad recorded an impression."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd;->mediationNativeAdCallback:Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/google/android/gms/ads/mediation/MediationNativeAdCallback;->reportAdImpression()V

    :cond_0
    return-void
.end method

.method public onPause(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 1

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    sget-object p1, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    const-string v0, "Line video native ad paused"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPlay(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 1

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    sget-object p1, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    const-string v0, "Line video native ad start"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRemove(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 1

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    sget-object p1, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    const-string v0, "Line native ad closed"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onViewError(Lcom/five_corp/ad/FiveAdNative;Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 1

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "fiveAdErrorCode"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    sget-object p1, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    const-string p2, "There was an error displaying the ad."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onViewThrough(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 1

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    sget-object p1, Lcom/google/ads/mediation/line/LineNativeAd;->TAG:Ljava/lang/String;

    const-string v0, "Line video native ad viewed"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public trackViews(Landroid/view/View;Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const-string v0, "containerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "clickableAssetViews"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nonClickableAssetViews"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    iget-object p3, p0, Lcom/google/ads/mediation/line/LineNativeAd;->nativeAd:Lcom/five_corp/ad/FiveAdNative;

    if-nez p3, :cond_0

    const-string p3, "nativeAd"

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0}, Lcom/google/ads/mediation/line/LineNativeAd;->getAdChoicesContent()Landroid/view/View;

    move-result-object v0

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p3, p1, v0, p2}, Lcom/five_corp/ad/FiveAdNative;->registerViews(Landroid/view/View;Landroid/view/View;Ljava/util/List;)V

    return-void
.end method
