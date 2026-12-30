.class public final Lcom/ironsource/Aa;
.super Lcom/ironsource/m;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/O2;
.implements Lcom/ironsource/Ca;


# instance fields
.field private final b:Lcom/ironsource/q0;

.field private final c:Lcom/ironsource/J2;

.field private final d:Lcom/ironsource/Y8;

.field private final e:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/ironsource/z2;",
            ">;"
        }
    .end annotation
.end field

.field private f:Lcom/unity3d/mediation/LevelPlayAdInfo;

.field private final g:Lcom/ironsource/Ba;


# direct methods
.method public static synthetic $r8$lambda$ZpylqrIU33KNns7bBqVliR4I-0I(Lcom/ironsource/Aa;Z)Lcom/ironsource/L2;
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/Aa;->a(Lcom/ironsource/Aa;Z)Lcom/ironsource/L2;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/ironsource/z2;Lcom/ironsource/q0;Lcom/ironsource/J2;Lcom/ironsource/W2;Lcom/ironsource/Y8;)V
    .locals 9

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adTools"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bannerAdProperties"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bannerViewContainer"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "impressionDataListenerHolder"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Lcom/ironsource/m;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/ironsource/Aa;->b:Lcom/ironsource/q0;

    .line 3
    iput-object p3, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    .line 5
    iput-object p5, p0, Lcom/ironsource/Aa;->d:Lcom/ironsource/Y8;

    .line 8
    new-instance p5, Ljava/lang/ref/WeakReference;

    invoke-direct {p5, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p5, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    .line 9
    invoke-direct {p0}, Lcom/ironsource/Aa;->n()Lcom/unity3d/mediation/LevelPlayAdInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 12
    sget-object v0, Lcom/ironsource/Va;->a:Lcom/ironsource/Va;

    .line 15
    invoke-virtual {p3}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/ironsource/q0;->d(Ljava/lang/String;)Lcom/ironsource/Va$a;

    move-result-object v3

    .line 17
    invoke-direct {p0}, Lcom/ironsource/Aa;->m()Lcom/ironsource/N2;

    move-result-object v5

    const/16 v7, 0x20

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v1, p2

    move-object v2, p4

    move-object v4, p0

    .line 18
    invoke-static/range {v0 .. v8}, Lcom/ironsource/Va;->a(Lcom/ironsource/Va;Lcom/ironsource/q0;Lcom/ironsource/W2;Lcom/ironsource/Va$a;Lcom/ironsource/Ca;Lcom/ironsource/N2;Lcom/ironsource/o4;ILjava/lang/Object;)Lcom/ironsource/Ba;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/Aa;->g:Lcom/ironsource/Ba;

    return-void
.end method

.method private static final a(Lcom/ironsource/Aa;Z)Lcom/ironsource/L2;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->b:Lcom/ironsource/q0;

    iget-object v1, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-direct {p0, v0, v1, p1}, Lcom/ironsource/Aa;->a(Lcom/ironsource/q0;Lcom/ironsource/J2;Z)Lcom/ironsource/L2;

    move-result-object p0

    return-object p0
.end method

.method private final a(Lcom/ironsource/q0;Lcom/ironsource/J2;Z)Lcom/ironsource/L2;
    .locals 2

    .line 2
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    invoke-virtual {v0}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose()V

    .line 4
    sget-object v0, Lcom/ironsource/M2;->z:Lcom/ironsource/M2$a;

    .line 5
    invoke-virtual {p0}, Lcom/ironsource/m;->l()Lcom/ironsource/H8;

    move-result-object v1

    invoke-interface {v1}, Lcom/ironsource/H8;->a()Lcom/ironsource/Wa;

    move-result-object v1

    .line 6
    invoke-virtual {v0, p2, v1, p3}, Lcom/ironsource/M2$a;->a(Lcom/ironsource/J2;Lcom/ironsource/Wa;Z)Lcom/ironsource/M2;

    move-result-object p2

    .line 8
    new-instance p3, Lcom/ironsource/L2;

    iget-object v0, p0, Lcom/ironsource/Aa;->d:Lcom/ironsource/Y8;

    invoke-direct {p3, p1, p2, p0, v0}, Lcom/ironsource/L2;-><init>(Lcom/ironsource/q0;Lcom/ironsource/M2;Lcom/ironsource/O2;Lcom/ironsource/Y8;)V

    return-object p3
.end method

.method private final m()Lcom/ironsource/N2;
    .locals 1

    .line 1
    new-instance v0, Lcom/ironsource/Aa$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/ironsource/Aa$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/Aa;)V

    return-object v0
.end method

.method private final n()Lcom/unity3d/mediation/LevelPlayAdInfo;
    .locals 11

    .line 1
    new-instance v10, Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 2
    iget-object v0, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-virtual {v0}, Lcom/ironsource/h0;->b()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v0, "toString(...)"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iget-object v2, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-virtual {v2}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v2

    .line 4
    iget-object v3, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-virtual {v3}, Lcom/ironsource/h0;->a()Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ironsource/mediationsdk/IronSource$a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v8, 0x78

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, v10

    .line 5
    invoke-direct/range {v0 .. v9}, Lcom/unity3d/mediation/LevelPlayAdInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ironsource/q2;Lcom/unity3d/mediation/LevelPlayAdSize;Ljava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v10
.end method


# virtual methods
.method public a(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 4

    .line 9
    iget-object v0, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    .line 10
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/z2;

    if-eqz v0, :cond_0

    .line 12
    new-instance v1, Lcom/unity3d/mediation/LevelPlayAdError;

    .line 13
    iget-object v2, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-virtual {v2}, Lcom/ironsource/h0;->b()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-virtual {v3}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v3

    .line 14
    invoke-direct {v1, p1, v2, v3}, Lcom/unity3d/mediation/LevelPlayAdError;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    invoke-interface {v0, v1}, Lcom/ironsource/z2;->a(Lcom/unity3d/mediation/LevelPlayAdError;)V

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->g:Lcom/ironsource/Ba;

    invoke-interface {v0}, Lcom/ironsource/Ba;->b()V

    return-void
.end method

.method public final c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->g:Lcom/ironsource/Ba;

    invoke-interface {v0}, Lcom/ironsource/Ba;->c()V

    return-void
.end method

.method public final d()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->g:Lcom/ironsource/Ba;

    invoke-interface {v0}, Lcom/ironsource/Ba;->d()V

    return-void
.end method

.method public d(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 5

    .line 2
    iget-object v0, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/z2;

    if-eqz v0, :cond_0

    .line 5
    iget-object v1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 6
    new-instance v2, Lcom/unity3d/mediation/LevelPlayAdError;

    .line 7
    iget-object v3, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-virtual {v3}, Lcom/ironsource/h0;->b()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ironsource/Aa;->c:Lcom/ironsource/J2;

    invoke-virtual {v4}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v4

    .line 8
    invoke-direct {v2, p1, v3, v4}, Lcom/unity3d/mediation/LevelPlayAdError;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    invoke-interface {v0, v1, v2}, Lcom/ironsource/z2;->a(Lcom/unity3d/mediation/LevelPlayAdInfo;Lcom/unity3d/mediation/LevelPlayAdError;)V

    :cond_0
    return-void
.end method

.method public e()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Aa;->onAdClicked()V

    return-void
.end method

.method public final f()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->g:Lcom/ironsource/Ba;

    invoke-interface {v0}, Lcom/ironsource/Ba;->f()V

    return-void
.end method

.method public bridge synthetic g()Lkotlin/Unit;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Aa;->o()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public bridge synthetic h()Lkotlin/Unit;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Aa;->q()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public i()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/z2;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-interface {v0, v1}, Lcom/ironsource/z2;->a(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic j()Lkotlin/Unit;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Aa;->p()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public k()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/z2;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-interface {v0, v1}, Lcom/ironsource/z2;->c(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    :cond_0
    return-void
.end method

.method public o()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Aa;->onAdLeftApplication()V

    return-void
.end method

.method public onAdClicked()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/z2;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-interface {v0, v1}, Lcom/ironsource/z2;->d(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    :cond_0
    return-void
.end method

.method public onAdDisplayed(Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 1

    const-string v0, "adInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 2
    iget-object p1, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/z2;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-interface {p1, v0}, Lcom/ironsource/z2;->b(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    :cond_0
    return-void
.end method

.method public onAdLeftApplication()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/z2;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-interface {v0, v1}, Lcom/ironsource/z2;->e(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    :cond_0
    return-void
.end method

.method public onAdLoaded(Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 2

    const-string v0, "adInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/ironsource/Aa;->f:Lcom/unity3d/mediation/LevelPlayAdInfo;

    .line 2
    iget-object v0, p0, Lcom/ironsource/Aa;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/z2;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/ironsource/z2;->a(Lcom/unity3d/mediation/LevelPlayAdInfo;Z)V

    :cond_0
    return-void
.end method

.method public p()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Aa;->k()V

    return-void
.end method

.method public q()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Aa;->i()V

    return-void
.end method
