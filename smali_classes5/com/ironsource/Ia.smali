.class public final Lcom/ironsource/Ia;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Oa;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLevelPlayBannerReloadAdUnitStrategyNotVisiblePausedState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LevelPlayBannerReloadAdUnitStrategyNotVisiblePausedState.kt\ncom/unity3d/mediation/internal/ads/banner/strategy/bannerReloadAdUnitStrategy/states/LevelPlayBannerReloadAdUnitStrategyNotVisiblePausedState\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,83:1\n1#2:84\n*E\n"
.end annotation


# instance fields
.field private final a:Lcom/ironsource/Fa;

.field private final b:Lcom/ironsource/L2;

.field private final c:Ljava/lang/Long;

.field private d:Lcom/ironsource/Kf$a;

.field private final e:J


# direct methods
.method public static synthetic $r8$lambda$-keC9BA1jSf8FQRJeOOVlTMnxaU(Lcom/ironsource/Ia;)V
    .locals 0

    invoke-static {p0}, Lcom/ironsource/Ia;->a(Lcom/ironsource/Ia;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_xdrkdbzsoZ-SZqPvy8Hd_O3vFk(Lcom/ironsource/Ia;Lcom/ironsource/f3$c;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/ironsource/Ia;->a(Lcom/ironsource/Ia;Lcom/ironsource/f3$c;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$pF1_WpEwk5cAm8qbsRbeNHnw22k(Lcom/ironsource/Ia;)V
    .locals 0

    invoke-static {p0}, Lcom/ironsource/Ia;->b(Lcom/ironsource/Ia;)V

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Ljava/lang/Long;)V
    .locals 1

    const-string/jumbo v0, "strategy"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentAdUnit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Ia;->b:Lcom/ironsource/L2;

    .line 4
    iput-object p3, p0, Lcom/ironsource/Ia;->c:Ljava/lang/Long;

    .line 8
    invoke-virtual {p1}, Lcom/ironsource/Fa;->o()Lcom/ironsource/o4;

    move-result-object p2

    invoke-interface {p2}, Lcom/ironsource/o4;->a()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/ironsource/Ia;->e:J

    .line 11
    invoke-virtual {p1}, Lcom/ironsource/Fa;->q()V

    .line 12
    invoke-direct {p0}, Lcom/ironsource/Ia;->e()V

    return-void
.end method

.method private static final a(Lcom/ironsource/Ia;)V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->j()Lcom/ironsource/W2;

    move-result-object v0

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-static {v0, v1}, Lcom/ironsource/Mg;->a(Landroid/view/View;Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->o()Lcom/ironsource/o4;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/o4;->a()J

    move-result-wide v0

    .line 3
    iget-wide v2, p0, Lcom/ironsource/Ia;->e:J

    sub-long v2, v0, v2

    .line 4
    iget-object v4, p0, Lcom/ironsource/Ia;->c:Ljava/lang/Long;

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    sub-long v4, v0, v4

    goto :goto_0

    :cond_0
    const-wide/16 v4, 0x0

    .line 6
    :goto_0
    new-instance v6, Lcom/ironsource/f3$c;

    .line 9
    new-instance v7, Lcom/ironsource/f3$d$f;

    invoke-direct {v7, v2, v3}, Lcom/ironsource/f3$d$f;-><init>(J)V

    .line 10
    invoke-direct {v6, v4, v5, v7}, Lcom/ironsource/f3$c;-><init>(JLcom/ironsource/f3$d;)V

    .line 15
    iget-object v2, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    invoke-virtual {v2}, Lcom/ironsource/Fa;->a()Lcom/ironsource/q0;

    move-result-object v2

    new-instance v3, Lcom/ironsource/Ia$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v6, v0, v1}, Lcom/ironsource/Ia$$ExternalSyntheticLambda1;-><init>(Lcom/ironsource/Ia;Lcom/ironsource/f3$c;J)V

    invoke-virtual {v2, v3}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 22
    :cond_1
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->a()Lcom/ironsource/q0;

    move-result-object v0

    new-instance v1, Lcom/ironsource/Ia$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/ironsource/Ia$$ExternalSyntheticLambda2;-><init>(Lcom/ironsource/Ia;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method

.method private static final a(Lcom/ironsource/Ia;Lcom/ironsource/f3$c;J)V
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    .line 24
    iget-object p0, p0, Lcom/ironsource/Ia;->b:Lcom/ironsource/L2;

    .line 26
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 27
    invoke-virtual {v0, p0, p1, p2}, Lcom/ironsource/Fa;->a(Lcom/ironsource/L2;Lcom/ironsource/f3;Ljava/lang/Long;)V

    return-void
.end method

.method private static final b(Lcom/ironsource/Ia;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/ironsource/Ia;->e()V

    return-void
.end method

.method private final e()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->p()J

    move-result-wide v0

    .line 3
    iget-object v2, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    invoke-virtual {v2}, Lcom/ironsource/Fa;->n()Lcom/ironsource/Kf;

    move-result-object v2

    new-instance v3, Lcom/ironsource/Ia$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/ironsource/Ia$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/Ia;)V

    .line 25
    sget-object v4, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;

    sget-object v4, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;

    invoke-static {v0, v1, v4}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide v0

    .line 26
    invoke-interface {v2, v3, v0, v1}, Lcom/ironsource/Kf;->a(Ljava/lang/Runnable;J)Lcom/ironsource/Kf$a;

    move-result-object v0

    .line 27
    iput-object v0, p0, Lcom/ironsource/Ia;->d:Lcom/ironsource/Kf$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 1

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    iget-object p1, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    const-string v0, "Received load success while paused not visible"

    invoke-virtual {p1, v0}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    const-string v1, "Loading a loaded ad"

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 1

    .line 3
    iget-object p1, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    const-string v0, "Received load success while paused not visible"

    invoke-virtual {p1, v0}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ia;->d:Lcom/ironsource/Kf$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Kf$a;->a()V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/ironsource/Ia;->b:Lcom/ironsource/L2;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    new-instance v1, Lcom/ironsource/Ha;

    invoke-direct {v1, v0}, Lcom/ironsource/Ha;-><init>(Lcom/ironsource/Fa;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public d()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ia;->d:Lcom/ironsource/Kf$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Kf$a;->a()V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/ironsource/Ia;->a:Lcom/ironsource/Fa;

    .line 3
    new-instance v1, Lcom/ironsource/Ka;

    .line 4
    iget-object v2, p0, Lcom/ironsource/Ia;->b:Lcom/ironsource/L2;

    .line 5
    invoke-direct {v1, v0, v2}, Lcom/ironsource/Ka;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;)V

    .line 6
    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public f()V
    .locals 0

    return-void
.end method
