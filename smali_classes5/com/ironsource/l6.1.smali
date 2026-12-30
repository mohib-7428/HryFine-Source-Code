.class public final Lcom/ironsource/l6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/p6;


# instance fields
.field private final a:Lcom/ironsource/Za;

.field private b:Lcom/unity3d/mediation/LevelPlayAdInfo;

.field private final c:Lcom/ironsource/o4;

.field private final d:J


# direct methods
.method public static synthetic $r8$lambda$x5fldfxllC21U9pCTAqXzuVAYOM(Lcom/ironsource/l6;Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/l6;->a(Lcom/ironsource/l6;Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/Za;Lcom/unity3d/mediation/LevelPlayAdInfo;Lcom/ironsource/o4;)V
    .locals 1

    const-string v0, "adInternal"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adInfo"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentTimeProvider"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    .line 3
    iput-object p2, p0, Lcom/ironsource/l6;->b:Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 4
    iput-object p3, p0, Lcom/ironsource/l6;->c:Lcom/ironsource/o4;

    .line 6
    invoke-interface {p3}, Lcom/ironsource/o4;->a()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/ironsource/l6;->d:J

    return-void
.end method

.method private static final a(Lcom/ironsource/l6;Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 0

    .line 8
    iget-object p0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {p0}, Lcom/ironsource/Za;->k()Lcom/ironsource/ab;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/ironsource/ab;->onAdInfoChanged(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    :cond_0
    return-void
.end method

.method private final d()J
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->c:Lcom/ironsource/o4;

    invoke-interface {v0}, Lcom/ironsource/o4;->a()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ironsource/l6;->d:J

    sub-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public a()V
    .locals 5

    .line 6
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v1, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {v1}, Lcom/ironsource/Za;->f()Lcom/ironsource/q0;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string v4, "onAdExpired"

    invoke-static {v1, v4, v2, v3, v2}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 7
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    sget-object v1, Lcom/ironsource/g6$a;->c:Lcom/ironsource/g6$a;

    invoke-virtual {v0, v1}, Lcom/ironsource/Za;->a(Lcom/ironsource/g6$a;)V

    return-void
.end method

.method public a(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {v0}, Lcom/ironsource/Za;->f()Lcom/ironsource/q0;

    move-result-object v0

    iget-object v1, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {v1}, Lcom/ironsource/Za;->d()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/ironsource/q0;->a(Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/lang/String;)Lcom/ironsource/kd;

    move-result-object v0

    .line 3
    new-instance v1, Lcom/unity3d/mediation/LevelPlayAdInfo;

    iget-object v2, p0, Lcom/ironsource/l6;->b:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-direct {v1, v2, p2}, Lcom/unity3d/mediation/LevelPlayAdInfo;-><init>(Lcom/unity3d/mediation/LevelPlayAdInfo;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/ironsource/l6;->b:Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 4
    iget-object p2, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    new-instance v2, Lcom/ironsource/n6;

    invoke-direct {v2, p2, v1}, Lcom/ironsource/n6;-><init>(Lcom/ironsource/Za;Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    invoke-virtual {p2, v2}, Lcom/ironsource/Za;->a(Lcom/ironsource/p6;)V

    .line 5
    iget-object p2, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {p2}, Lcom/ironsource/Za;->c()Lcom/ironsource/d6;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Lcom/ironsource/d6;->a(Landroid/app/Activity;Lcom/ironsource/kd;)V

    return-void
.end method

.method public a(Lcom/unity3d/mediation/LevelPlayAdError;)V
    .locals 3

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    .line 10
    invoke-virtual {p1}, Lcom/unity3d/mediation/LevelPlayAdError;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAdDisplayFailed on loaded state with error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 11
    invoke-virtual {v0, p1}, Lcom/ironsource/Za;->b(Ljava/lang/String;)V

    return-void
.end method

.method public b()Lcom/unity3d/mediation/LevelPlayAdInfo;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->b:Lcom/unity3d/mediation/LevelPlayAdInfo;

    return-object v0
.end method

.method public c()Lcom/ironsource/l0;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {v0}, Lcom/ironsource/Za;->l()Lcom/ironsource/H7;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Lcom/ironsource/H7;->g()Lcom/ironsource/o7;

    move-result-object v0

    .line 3
    iget-object v1, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {v1}, Lcom/ironsource/Za;->h()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/ironsource/o7;->a(Ljava/lang/String;)Lcom/ironsource/F3;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Lcom/ironsource/F3;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5
    sget-object v1, Lcom/ironsource/l0$a;->c:Lcom/ironsource/l0$a$a;

    invoke-virtual {v0}, Lcom/ironsource/F3;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/ironsource/l0$a$a;->a(Ljava/lang/String;)Lcom/ironsource/l0$a;

    move-result-object v0

    goto :goto_0

    .line 7
    :cond_0
    sget-object v0, Lcom/ironsource/l0$b;->a:Lcom/ironsource/l0$b;

    :goto_0
    return-object v0
.end method

.method public loadAd()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/ironsource/l6;->d()J

    move-result-wide v0

    .line 2
    iget-object v2, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {v2}, Lcom/ironsource/Za;->f()Lcom/ironsource/q0;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ironsource/z5;->h()Lcom/ironsource/ug;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/ironsource/ug;->a(Ljava/lang/Long;)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    iget-object v1, p0, Lcom/ironsource/l6;->b:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-virtual {v0, v1}, Lcom/ironsource/Za;->a(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    return-void
.end method

.method public onAdClicked()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    const-string v1, "onAdClicked on loaded state"

    invoke-virtual {v0, v1}, Lcom/ironsource/Za;->b(Ljava/lang/String;)V

    return-void
.end method

.method public onAdClosed()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    const-string v1, "onAdClosed on loaded state"

    invoke-virtual {v0, v1}, Lcom/ironsource/Za;->b(Ljava/lang/String;)V

    return-void
.end method

.method public onAdDisplayed(Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 1

    const-string v0, "adInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    const-string v0, "onAdDisplayed on loaded state"

    invoke-virtual {p1, v0}, Lcom/ironsource/Za;->b(Ljava/lang/String;)V

    return-void
.end method

.method public onAdInfoChanged(Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 5

    const-string v0, "adInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    invoke-virtual {v0}, Lcom/ironsource/Za;->f()Lcom/ironsource/q0;

    move-result-object v0

    .line 2
    sget-object v1, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAdInfoChanged adInfo: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v0, v2, v3, v4, v3}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/z5;->h()Lcom/ironsource/ug;

    move-result-object v1

    iget-object v2, p0, Lcom/ironsource/l6;->b:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-virtual {v1, v2, p1}, Lcom/ironsource/ug;->a(Lcom/unity3d/mediation/LevelPlayAdInfo;Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    .line 4
    iput-object p1, p0, Lcom/ironsource/l6;->b:Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 5
    new-instance v1, Lcom/ironsource/l6$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ironsource/l6$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/l6;Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onAdLoadFailed(Lcom/unity3d/mediation/LevelPlayAdError;)V
    .locals 3

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    .line 2
    invoke-virtual {p1}, Lcom/unity3d/mediation/LevelPlayAdError;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAdLoadFailed on loaded state with error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3
    invoke-virtual {v0, p1}, Lcom/ironsource/Za;->b(Ljava/lang/String;)V

    return-void
.end method

.method public onAdLoaded(Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 1

    const-string v0, "adInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/ironsource/l6;->a:Lcom/ironsource/Za;

    const-string v0, "onAdLoaded on loaded state"

    invoke-virtual {p1, v0}, Lcom/ironsource/Za;->b(Ljava/lang/String;)V

    return-void
.end method
