.class public final Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;
.super Ljava/lang/Object;
.source "LineNativeAd.kt"

# interfaces
.implements Lcom/five_corp/ad/AdLoader$LoadNativeAdCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ads/mediation/line/LineNativeAd;->loadRtbAd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/google/ads/mediation/line/LineNativeAd$loadRtbAd$1",
        "Lcom/five_corp/ad/AdLoader$LoadNativeAdCallback;",
        "onError",
        "",
        "adErrorCode",
        "Lcom/five_corp/ad/FiveAdErrorCode;",
        "onLoad",
        "fiveAdNative",
        "Lcom/five_corp/ad/FiveAdNative;",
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


# instance fields
.field final synthetic this$0:Lcom/google/ads/mediation/line/LineNativeAd;


# direct methods
.method constructor <init>(Lcom/google/ads/mediation/line/LineNativeAd;)V
    .locals 0

    iput-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 3

    const-string v0, "adErrorCode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    new-instance v0, Lcom/google/android/gms/ads/AdError;

    iget v1, p1, Lcom/five_corp/ad/FiveAdErrorCode;->value:I

    invoke-virtual {p1}, Lcom/five_corp/ad/FiveAdErrorCode;->name()Ljava/lang/String;

    move-result-object p1

    const-string v2, "com.five_corp.ad"

    invoke-direct {v0, v1, p1, v2}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getMediationNativeAdLoadCallback$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    return-void
.end method

.method public onLoad(Lcom/five_corp/ad/FiveAdNative;)V
    .locals 7

    const-string v0, "fiveAdNative"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {v0, p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$setNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;Lcom/five_corp/ad/FiveAdNative;)V

    .line 108
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAdOptions$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/google/android/gms/ads/nativead/NativeAdOptions;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/google/android/gms/ads/nativead/NativeAdOptions;->getVideoOptions()Lcom/google/android/gms/ads/VideoOptions;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_2

    .line 110
    iget-object v1, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {v1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getNativeAd$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lcom/five_corp/ad/FiveAdNative;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "nativeAd"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v0

    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/ads/VideoOptions;->getStartMuted()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Lcom/five_corp/ad/FiveAdNative;->enableSound(Z)V

    .line 112
    :cond_2
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineNativeAd;->access$getAdapterScope$p(Lcom/google/ads/mediation/line/LineNativeAd;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance p1, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1$onLoad$1;

    iget-object v2, p0, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineNativeAd;

    invoke-direct {p1, v2, v0}, Lcom/google/ads/mediation/line/LineNativeAd$loadRtbAd$1$onLoad$1;-><init>(Lcom/google/ads/mediation/line/LineNativeAd;Lkotlin/coroutines/Continuation;)V

    move-object v4, p1

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    return-void
.end method
