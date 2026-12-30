.class final Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LineNativeAd.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ads/mediation/line/LineNativeAd;->mapNativeAd(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.google.ads.mediation.line.LineNativeAd$mapNativeAd$2"
    f = "LineNativeAd.kt"
    i = {}
    l = {
        0x96
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/google/ads/mediation/line/LineNativeAd;


# direct methods
.method constructor <init>(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/ads/mediation/line/LineNativeAd;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;

    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-direct {p1, v0, p2}, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;-><init>(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 127
    iget v1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 128
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v1

    const/4 v3, 0x0

    const-string v4, "nativeAd"

    if-nez v1, :cond_2

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_2
    invoke-virtual {v1}, Lcom/five_corp/ad/FiveAdNative;->getAdTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/google/ads/mediation/line/LineNativeAd;->setHeadline(Ljava/lang/String;)V

    .line 129
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v1

    if-nez v1, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_3
    invoke-virtual {v1}, Lcom/five_corp/ad/FiveAdNative;->getDescriptionText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/google/ads/mediation/line/LineNativeAd;->setBody(Ljava/lang/String;)V

    .line 130
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v1

    if-nez v1, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_4
    invoke-virtual {v1}, Lcom/five_corp/ad/FiveAdNative;->getButtonText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/google/ads/mediation/line/LineNativeAd;->setCallToAction(Ljava/lang/String;)V

    .line 131
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_5
    invoke-virtual {v1}, Lcom/five_corp/ad/FiveAdNative;->getAdMainView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/google/ads/mediation/line/LineNativeAd;->setMediaView(Landroid/view/View;)V

    .line 132
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v1

    if-nez v1, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    move-object v3, v1

    :goto_0
    invoke-virtual {v3}, Lcom/five_corp/ad/FiveAdNative;->getAdvertiserName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/google/ads/mediation/line/LineNativeAd;->setAdvertiser(Ljava/lang/String;)V

    .line 134
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-virtual {p1, v2}, Lcom/google/ads/mediation/line/LineNativeAd;->setOverrideClickHandling(Z)V

    .line 135
    invoke-static {}, Lcom/google/android/gms/ads/MobileAds;->getVersion()Lcom/google/android/gms/ads/VersionInfo;

    move-result-object p1

    const-string v1, "getVersion(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    iget-object v3, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    .line 140
    new-instance v4, Lcom/google/android/gms/ads/VersionInfo;

    const/4 v5, 0x6

    const/4 v6, 0x5

    const/4 v7, 0x0

    invoke-direct {v4, v5, v6, v7}, Lcom/google/android/gms/ads/VersionInfo;-><init>(III)V

    .line 138
    invoke-static {v3, p1, v4}, Lcom/google/ads/mediation/line/LineNativeAd;->access$isVersionLowerThan(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 142
    iget-object v3, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    .line 144
    new-instance v4, Lcom/google/android/gms/ads/VersionInfo;

    const/16 v5, 0x12

    invoke-direct {v4, v7, v5, v7}, Lcom/google/android/gms/ads/VersionInfo;-><init>(III)V

    .line 142
    invoke-static {v3, p1, v4}, Lcom/google/ads/mediation/line/LineNativeAd;->access$isVersionGreaterThanOrEqualTo(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 145
    :cond_7
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {}, Lcom/google/android/gms/ads/MobileAds;->getVersion()Lcom/google/android/gms/ads/VersionInfo;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/google/android/gms/ads/VersionInfo;

    const/16 v4, 0x18

    const/4 v5, 0x4

    invoke-direct {v1, v4, v5, v7}, Lcom/google/android/gms/ads/VersionInfo;-><init>(III)V

    invoke-static {p1, v3, v1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$isVersionGreaterThanOrEqualTo(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/google/android/gms/ads/VersionInfo;Lcom/google/android/gms/ads/VersionInfo;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 147
    :cond_8
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-virtual {p1, v2}, Lcom/google/ads/mediation/line/LineNativeAd;->setOverrideImpressionRecording(Z)V

    .line 150
    :cond_9
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->label:I

    invoke-static {p1, v1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$loadImages(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_a

    return-object v0

    :cond_a
    :goto_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_b

    .line 153
    new-instance p1, Lcom/google/android/gms/ads/AdError;

    .line 155
    const-string v0, "Complete required data for Native ads was not received. Skipping Ad."

    .line 156
    const-string v1, "com.five_corp.ad"

    const/16 v2, 0x6a

    .line 153
    invoke-direct {p1, v2, v0, v1}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 158
    invoke-static {}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/gms/ads/AdError;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd$mapNativeAd$2;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {v0}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getMediationNativeAdLoadCallback$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    .line 161
    :cond_b
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
