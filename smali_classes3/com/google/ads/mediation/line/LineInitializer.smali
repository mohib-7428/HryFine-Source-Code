.class public final Lcom/google/ads/mediation/line/LineInitializer;
.super Ljava/lang/Object;
.source "LineInitializer.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u0007J\u0016\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u0007J\r\u0010\u000c\u001a\u00020\tH\u0001\u00a2\u0006\u0002\u0008\rR\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/google/ads/mediation/line/LineInitializer;",
        "",
        "()V",
        "fiveAdConfig",
        "Lcom/five_corp/ad/FiveAdConfig;",
        "getFiveAdConfig",
        "appId",
        "",
        "initialize",
        "",
        "context",
        "Landroid/content/Context;",
        "resetFiveAdConfig",
        "resetFiveAdConfig$line_release",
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
.field public static final INSTANCE:Lcom/google/ads/mediation/line/LineInitializer;

.field private static fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/ads/mediation/line/LineInitializer;

    invoke-direct {v0}, Lcom/google/ads/mediation/line/LineInitializer;-><init>()V

    sput-object v0, Lcom/google/ads/mediation/line/LineInitializer;->INSTANCE:Lcom/google/ads/mediation/line/LineInitializer;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getFiveAdConfig(Ljava/lang/String;)Lcom/five_corp/ad/FiveAdConfig;
    .locals 3

    const-string v0, "appId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    sget-object v0, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    if-nez v0, :cond_9

    .line 45
    sget-object v0, Lcom/google/ads/mediation/line/LineSdkFactory;->INSTANCE:Lcom/google/ads/mediation/line/LineSdkFactory;

    invoke-virtual {v0}, Lcom/google/ads/mediation/line/LineSdkFactory;->getDelegate$line_release()Lcom/google/ads/mediation/line/SdkFactory;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/google/ads/mediation/line/SdkFactory;->createFiveAdConfig(Ljava/lang/String;)Lcom/five_corp/ad/FiveAdConfig;

    move-result-object p1

    sput-object p1, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    .line 49
    invoke-static {}, Lcom/google/android/gms/ads/MobileAds;->getRequestConfiguration()Lcom/google/android/gms/ads/RequestConfiguration;

    move-result-object p1

    const-string v0, "getRequestConfiguration(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 51
    invoke-static {v0, v1, v0}, Lcom/google/ads/mediation/common/AgeRestrictedTreatmentUtils;->runtimeGmaSdkSupportsChildAgeRestrictedTreatment$default(Lcom/google/android/gms/ads/VersionInfo;ILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    invoke-virtual {p1}, Lcom/google/android/gms/ads/RequestConfiguration;->getAgeRestrictedTreatment()Lcom/google/android/gms/ads/AgeRestrictedTreatment;

    move-result-object v0

    sget-object v2, Lcom/google/android/gms/ads/AgeRestrictedTreatment;->CHILD:Lcom/google/android/gms/ads/AgeRestrictedTreatment;

    if-ne v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 54
    :goto_0
    invoke-virtual {p1}, Lcom/google/android/gms/ads/RequestConfiguration;->getTagForChildDirectedTreatment()I

    move-result v2

    if-eq v2, v1, :cond_6

    .line 56
    invoke-virtual {p1}, Lcom/google/android/gms/ads/RequestConfiguration;->getTagForUnderAgeOfConsent()I

    move-result v2

    if-eq v2, v1, :cond_6

    if-eqz v0, :cond_1

    goto :goto_2

    .line 62
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/ads/RequestConfiguration;->getTagForChildDirectedTreatment()I

    move-result v0

    if-eqz v0, :cond_4

    .line 64
    invoke-virtual {p1}, Lcom/google/android/gms/ads/RequestConfiguration;->getTagForUnderAgeOfConsent()I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    .line 69
    :cond_2
    sget-object p1, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    sget-object v0, Lcom/five_corp/ad/NeedChildDirectedTreatment;->UNSPECIFIED:Lcom/five_corp/ad/NeedChildDirectedTreatment;

    iput-object v0, p1, Lcom/five_corp/ad/FiveAdConfig;->needChildDirectedTreatment:Lcom/five_corp/ad/NeedChildDirectedTreatment;

    goto :goto_3

    .line 67
    :cond_4
    :goto_1
    sget-object p1, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    if-nez p1, :cond_5

    goto :goto_3

    :cond_5
    sget-object v0, Lcom/five_corp/ad/NeedChildDirectedTreatment;->FALSE:Lcom/five_corp/ad/NeedChildDirectedTreatment;

    iput-object v0, p1, Lcom/five_corp/ad/FiveAdConfig;->needChildDirectedTreatment:Lcom/five_corp/ad/NeedChildDirectedTreatment;

    goto :goto_3

    .line 60
    :cond_6
    :goto_2
    sget-object p1, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    sget-object v0, Lcom/five_corp/ad/NeedChildDirectedTreatment;->TRUE:Lcom/five_corp/ad/NeedChildDirectedTreatment;

    iput-object v0, p1, Lcom/five_corp/ad/FiveAdConfig;->needChildDirectedTreatment:Lcom/five_corp/ad/NeedChildDirectedTreatment;

    .line 72
    :goto_3
    sget-object p1, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    if-nez p1, :cond_8

    goto :goto_4

    :cond_8
    sget-object v0, Lcom/google/ads/mediation/line/LineMediationAdapter;->Companion:Lcom/google/ads/mediation/line/LineMediationAdapter$Companion;

    invoke-virtual {v0}, Lcom/google/ads/mediation/line/LineMediationAdapter$Companion;->isTestMode$line_release()Z

    move-result v0

    iput-boolean v0, p1, Lcom/five_corp/ad/FiveAdConfig;->isTest:Z

    .line 74
    :cond_9
    :goto_4
    sget-object p1, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    const-string v0, "null cannot be cast to non-null type com.five_corp.ad.FiveAdConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final initialize(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    sget-object v0, Lcom/google/ads/mediation/line/LineSdkWrapper;->INSTANCE:Lcom/google/ads/mediation/line/LineSdkWrapper;

    invoke-virtual {v0}, Lcom/google/ads/mediation/line/LineSdkWrapper;->getDelegate$line_release()Lcom/google/ads/mediation/line/SdkWrapper;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/ads/mediation/line/SdkWrapper;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 39
    :cond_0
    invoke-virtual {p0, p2}, Lcom/google/ads/mediation/line/LineInitializer;->getFiveAdConfig(Ljava/lang/String;)Lcom/five_corp/ad/FiveAdConfig;

    move-result-object p2

    .line 40
    sget-object v0, Lcom/google/ads/mediation/line/LineSdkWrapper;->INSTANCE:Lcom/google/ads/mediation/line/LineSdkWrapper;

    invoke-virtual {v0}, Lcom/google/ads/mediation/line/LineSdkWrapper;->getDelegate$line_release()Lcom/google/ads/mediation/line/SdkWrapper;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/google/ads/mediation/line/SdkWrapper;->initialize(Landroid/content/Context;Lcom/five_corp/ad/FiveAdConfig;)V

    return-void
.end method

.method public final resetFiveAdConfig$line_release()V
    .locals 1

    const/4 v0, 0x0

    .line 79
    sput-object v0, Lcom/google/ads/mediation/line/LineInitializer;->fiveAdConfig:Lcom/five_corp/ad/FiveAdConfig;

    return-void
.end method
