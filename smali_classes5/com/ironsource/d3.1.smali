.class public final Lcom/ironsource/d3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Gb;


# instance fields
.field private final a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

.field private final b:Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;

.field private final c:Lcom/ironsource/f1;

.field private final d:Lcom/ironsource/r1;


# direct methods
.method public constructor <init>(Lcom/unity3d/ironsourceads/banner/BannerAdRequest;Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;Lcom/ironsource/f1;Lcom/ironsource/r1;)V
    .locals 1

    const-string v0, "adRequest"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "publisherListener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adapterConfigProvider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "analyticsFactory"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    .line 3
    iput-object p2, p0, Lcom/ironsource/d3;->b:Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;

    .line 4
    iput-object p3, p0, Lcom/ironsource/d3;->c:Lcom/ironsource/f1;

    .line 5
    iput-object p4, p0, Lcom/ironsource/d3;->d:Lcom/ironsource/r1;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/unity3d/ironsourceads/banner/BannerAdRequest;Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;Lcom/ironsource/f1;Lcom/ironsource/r1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 6
    new-instance p4, Lcom/ironsource/q1;

    sget-object p5, Lcom/ironsource/mediationsdk/IronSource$a;->d:Lcom/ironsource/mediationsdk/IronSource$a;

    invoke-direct {p4, p5}, Lcom/ironsource/q1;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;)V

    .line 7
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ironsource/d3;-><init>(Lcom/unity3d/ironsourceads/banner/BannerAdRequest;Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;Lcom/ironsource/f1;Lcom/ironsource/r1;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/ironsource/Db;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    invoke-virtual {v0}, Lcom/unity3d/ironsourceads/banner/BannerAdRequest;->getInstanceId()Ljava/lang/String;

    move-result-object v3

    .line 2
    invoke-static {}, Lcom/ironsource/sdk/utils/SDKUtils;->getSDKVersion()Ljava/lang/String;

    move-result-object v2

    const-string v0, "getSDKVersion(...)"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    sget-object v4, Lcom/ironsource/mediationsdk/IronSource$a;->d:Lcom/ironsource/mediationsdk/IronSource$a;

    .line 4
    new-instance v0, Lcom/ironsource/m1;

    const/16 v8, 0x38

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/ironsource/m1;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ironsource/mediationsdk/IronSource$a;ZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 8
    iget-object v1, p0, Lcom/ironsource/d3;->d:Lcom/ironsource/r1;

    invoke-interface {v1, v0}, Lcom/ironsource/r1;->a(Lcom/ironsource/n1;)Lcom/ironsource/s1;

    move-result-object v0

    .line 10
    :try_start_0
    sget-object v1, Lcom/ironsource/mc;->e:Lcom/ironsource/mc$a;

    invoke-virtual {v1}, Lcom/ironsource/mc$a;->a()Lcom/ironsource/mc;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/mc;->c()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    .line 12
    new-instance v2, Lcom/ironsource/Fb;

    .line 13
    iget-object v3, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    invoke-virtual {v3}, Lcom/unity3d/ironsourceads/banner/BannerAdRequest;->getAdm()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    invoke-virtual {v4}, Lcom/unity3d/ironsourceads/banner/BannerAdRequest;->getProviderName$mediationsdk_release()Lcom/ironsource/Id;

    move-result-object v4

    iget-object v5, p0, Lcom/ironsource/d3;->c:Lcom/ironsource/f1;

    .line 14
    invoke-direct {v2, v3, v4, v5, v1}, Lcom/ironsource/Fb;-><init>(Ljava/lang/String;Lcom/ironsource/Id;Lcom/ironsource/f1;Z)V

    .line 16
    invoke-virtual {v2}, Lcom/ironsource/Fb;->b()Lcom/ironsource/Eb;

    move-result-object v6

    .line 17
    new-instance v1, Lcom/ironsource/b3;

    iget-object v2, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    invoke-virtual {v2}, Lcom/unity3d/ironsourceads/banner/BannerAdRequest;->getSize()Lcom/unity3d/ironsourceads/AdSize;

    move-result-object v2

    invoke-direct {v1, v6, v2}, Lcom/ironsource/b3;-><init>(Lcom/ironsource/Eb;Lcom/unity3d/ironsourceads/AdSize;)V

    invoke-virtual {v1}, Lcom/ironsource/b3;->a()V

    .line 19
    new-instance v7, Lcom/ironsource/yc;

    invoke-direct {v7}, Lcom/ironsource/yc;-><init>()V

    .line 21
    new-instance v5, Lcom/ironsource/o2;

    .line 22
    iget-object v1, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    invoke-virtual {v1}, Lcom/unity3d/ironsourceads/banner/BannerAdRequest;->getAdm()Ljava/lang/String;

    move-result-object v1

    .line 23
    iget-object v2, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    invoke-virtual {v2}, Lcom/unity3d/ironsourceads/banner/BannerAdRequest;->getProviderName$mediationsdk_release()Lcom/ironsource/Id;

    move-result-object v2

    .line 24
    invoke-direct {v5, v1, v2}, Lcom/ironsource/o2;-><init>(Ljava/lang/String;Lcom/ironsource/Id;)V

    .line 29
    new-instance v1, Lcom/ironsource/a3;

    .line 30
    iget-object v3, p0, Lcom/ironsource/d3;->a:Lcom/unity3d/ironsourceads/banner/BannerAdRequest;

    .line 31
    invoke-virtual {v3}, Lcom/unity3d/ironsourceads/banner/BannerAdRequest;->getSize()Lcom/unity3d/ironsourceads/AdSize;

    move-result-object v4

    .line 33
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 37
    new-instance v9, Lcom/ironsource/c3;

    .line 38
    sget-object v2, Lcom/ironsource/Q7;->a:Lcom/ironsource/Q7;

    .line 39
    iget-object v8, p0, Lcom/ironsource/d3;->b:Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;

    .line 40
    invoke-direct {v9, v2, v8}, Lcom/ironsource/c3;-><init>(Lcom/ironsource/mg;Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;)V

    .line 45
    new-instance v10, Lcom/ironsource/I2;

    .line 47
    invoke-virtual {v2}, Lcom/ironsource/Q7;->e()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v2

    .line 48
    invoke-direct {v10, v0, v2}, Lcom/ironsource/I2;-><init>(Lcom/ironsource/s1;Ljava/util/concurrent/Executor;)V

    const/16 v13, 0x300

    const/4 v14, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v2, v1

    move-object v8, v0

    .line 49
    invoke-direct/range {v2 .. v14}, Lcom/ironsource/a3;-><init>(Lcom/unity3d/ironsourceads/banner/BannerAdRequest;Lcom/unity3d/ironsourceads/AdSize;Lcom/ironsource/p2;Lcom/ironsource/Eb;Lcom/ironsource/xc;Lcom/ironsource/s1;Lcom/ironsource/V;Lcom/ironsource/H2;Lcom/ironsource/ng$c;Ljava/util/concurrent/Executor;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 68
    invoke-static {}, Lcom/ironsource/m4;->d()Lcom/ironsource/m4;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/ironsource/m4;->a(Ljava/lang/Throwable;)V

    .line 71
    instance-of v2, v1, Lcom/ironsource/we;

    if-eqz v2, :cond_0

    check-cast v1, Lcom/ironsource/we;

    invoke-virtual {v1}, Lcom/ironsource/we;->a()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v1

    goto :goto_0

    .line 72
    :cond_0
    sget-object v2, Lcom/ironsource/u5;->a:Lcom/ironsource/u5;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "Unknown error"

    :cond_1
    invoke-virtual {v2, v1}, Lcom/ironsource/u5;->a(Ljava/lang/String;)Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v1

    .line 74
    :goto_0
    new-instance v2, Lcom/ironsource/t5;

    .line 77
    new-instance v3, Lcom/ironsource/c3;

    .line 78
    sget-object v4, Lcom/ironsource/Q7;->a:Lcom/ironsource/Q7;

    .line 79
    iget-object v5, p0, Lcom/ironsource/d3;->b:Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;

    .line 80
    invoke-direct {v3, v4, v5}, Lcom/ironsource/c3;-><init>(Lcom/ironsource/mg;Lcom/unity3d/ironsourceads/banner/BannerAdLoaderListener;)V

    .line 81
    invoke-direct {v2, v1, v3, v0}, Lcom/ironsource/t5;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;Lcom/ironsource/c3;Lcom/ironsource/s1;)V

    move-object v1, v2

    :goto_1
    return-object v1
.end method
