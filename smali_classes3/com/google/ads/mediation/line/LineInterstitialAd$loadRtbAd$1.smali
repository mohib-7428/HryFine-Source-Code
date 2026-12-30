.class public final Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;
.super Ljava/lang/Object;
.source "LineInterstitialAd.kt"

# interfaces
.implements Lcom/five_corp/ad/AdLoader$LoadInterstitialAdCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/ads/mediation/line/LineInterstitialAd;->loadRtbAd(Landroid/content/Context;)V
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
        "com/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1",
        "Lcom/five_corp/ad/AdLoader$LoadInterstitialAdCallback;",
        "onError",
        "",
        "adErrorCode",
        "Lcom/five_corp/ad/FiveAdErrorCode;",
        "onLoad",
        "fiveAdInterstitial",
        "Lcom/five_corp/ad/FiveAdInterstitial;",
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
.field final synthetic this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;


# direct methods
.method constructor <init>(Lcom/google/ads/mediation/line/LineInterstitialAd;)V
    .locals 0

    iput-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 3

    const-string v0, "adErrorCode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    new-instance v0, Lcom/google/android/gms/ads/AdError;

    iget v1, p1, Lcom/five_corp/ad/FiveAdErrorCode;->value:I

    invoke-virtual {p1}, Lcom/five_corp/ad/FiveAdErrorCode;->name()Ljava/lang/String;

    move-result-object p1

    const-string v2, "com.five_corp.ad"

    invoke-direct {v0, v1, p1, v2}, Lcom/google/android/gms/ads/AdError;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 92
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$getMediationAdLoadCallback$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onFailure(Lcom/google/android/gms/ads/AdError;)V

    return-void
.end method

.method public onLoad(Lcom/five_corp/ad/FiveAdInterstitial;)V
    .locals 5

    const-string v0, "fiveAdInterstitial"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    iget-object v0, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-static {v0, p1}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$setInterstitialAd$p(Lcom/google/ads/mediation/line/LineInterstitialAd;Lcom/five_corp/ad/FiveAdInterstitial;)V

    .line 82
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$getNetworkExtras$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "interstitialAd"

    if-eqz p1, :cond_1

    .line 83
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$getInterstitialAd$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Lcom/five_corp/ad/FiveAdInterstitial;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_0
    iget-object v2, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-static {v2}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$getNetworkExtras$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "enableAdSound"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/five_corp/ad/FiveAdInterstitial;->enableSound(Z)V

    .line 85
    :cond_1
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    .line 86
    invoke-static {p1}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$getMediationAdLoadCallback$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;

    move-result-object v2

    iget-object v3, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-interface {v2, v3}, Lcom/google/android/gms/ads/mediation/MediationAdLoadCallback;->onSuccess(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;

    .line 85
    invoke-static {p1, v2}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$setMediationInterstitialAdCallback$p(Lcom/google/ads/mediation/line/LineInterstitialAd;Lcom/google/android/gms/ads/mediation/MediationInterstitialAdCallback;)V

    .line 87
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    invoke-static {p1}, Lcom/google/ads/mediation/line/LineInterstitialAd;->access$getInterstitialAd$p(Lcom/google/ads/mediation/line/LineInterstitialAd;)Lcom/five_corp/ad/FiveAdInterstitial;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v0, p1

    :goto_0
    iget-object p1, p0, Lcom/google/ads/mediation/line/LineInterstitialAd$loadRtbAd$1;->this$0:Lcom/google/ads/mediation/line/LineInterstitialAd;

    check-cast p1, Lcom/five_corp/ad/FiveAdInterstitialEventListener;

    invoke-virtual {v0, p1}, Lcom/five_corp/ad/FiveAdInterstitial;->setEventListener(Lcom/five_corp/ad/FiveAdInterstitialEventListener;)V

    return-void
.end method
