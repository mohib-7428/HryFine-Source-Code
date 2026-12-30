.class public final Lcom/google/ads/mediation/line/LineSdkWrapper$delegate$1;
.super Ljava/lang/Object;
.source "LineSdkWrapper.kt"

# interfaces
.implements Lcom/google/ads/mediation/line/SdkWrapper;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ads/mediation/line/LineSdkWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0008\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/google/ads/mediation/line/LineSdkWrapper$delegate$1",
        "Lcom/google/ads/mediation/line/SdkWrapper;",
        "getSdkVersion",
        "",
        "initialize",
        "",
        "context",
        "Landroid/content/Context;",
        "configuration",
        "Lcom/five_corp/ad/FiveAdConfig;",
        "isInitialized",
        "",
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


# direct methods
.method constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSdkVersion()Ljava/lang/String;
    .locals 2

    .line 32
    invoke-static {}, Lcom/five_corp/ad/FiveAd;->getSdkSemanticVersion()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getSdkSemanticVersion(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public initialize(Landroid/content/Context;Lcom/five_corp/ad/FiveAdConfig;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "configuration"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-static {p1, p2}, Lcom/five_corp/ad/FiveAd;->initialize(Landroid/content/Context;Lcom/five_corp/ad/FiveAdConfig;)V

    return-void
.end method

.method public isInitialized()Z
    .locals 1

    .line 34
    invoke-static {}, Lcom/five_corp/ad/FiveAd;->isInitialized()Z

    move-result v0

    return v0
.end method
