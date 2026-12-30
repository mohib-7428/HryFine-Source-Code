.class public final Lcom/ironsource/Pa;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Ba;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLevelPlayBannerSingleAdUnitStrategy.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LevelPlayBannerSingleAdUnitStrategy.kt\ncom/unity3d/mediation/internal/ads/banner/strategy/bannerSingleAdUnitStrategy/LevelPlayBannerSingleAdUnitStrategy\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,102:1\n1#2:103\n*E\n"
.end annotation


# instance fields
.field private final a:Lcom/ironsource/q0;

.field private final b:Lcom/ironsource/W2;

.field private final c:Lcom/ironsource/N2;

.field private d:Lcom/ironsource/Ca;

.field private e:Lcom/ironsource/Ua;

.field private f:Lcom/ironsource/L2;

.field private final g:Lcom/ironsource/M0;

.field private final h:Lcom/ironsource/A0;

.field private final i:Lcom/ironsource/O2;


# direct methods
.method public constructor <init>(Lcom/ironsource/q0;Lcom/ironsource/W2;Lcom/ironsource/N2;)V
    .locals 1

    const-string v0, "adTools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bannerContainer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bannerAdUnitFactory"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Pa;->a:Lcom/ironsource/q0;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Pa;->b:Lcom/ironsource/W2;

    .line 4
    iput-object p3, p0, Lcom/ironsource/Pa;->c:Lcom/ironsource/N2;

    .line 9
    new-instance p1, Lcom/ironsource/Qa;

    invoke-direct {p1, p0}, Lcom/ironsource/Qa;-><init>(Lcom/ironsource/Pa;)V

    iput-object p1, p0, Lcom/ironsource/Pa;->e:Lcom/ironsource/Ua;

    .line 13
    new-instance p1, Lcom/ironsource/Pa$b;

    invoke-direct {p1, p0}, Lcom/ironsource/Pa$b;-><init>(Lcom/ironsource/Pa;)V

    iput-object p1, p0, Lcom/ironsource/Pa;->g:Lcom/ironsource/M0;

    .line 24
    new-instance p1, Lcom/ironsource/Pa$c;

    invoke-direct {p1, p0}, Lcom/ironsource/Pa$c;-><init>(Lcom/ironsource/Pa;)V

    iput-object p1, p0, Lcom/ironsource/Pa;->h:Lcom/ironsource/A0;

    .line 35
    new-instance p1, Lcom/ironsource/Pa$a;

    invoke-direct {p1, p0}, Lcom/ironsource/Pa$a;-><init>(Lcom/ironsource/Pa;)V

    iput-object p1, p0, Lcom/ironsource/Pa;->i:Lcom/ironsource/O2;

    return-void
.end method


# virtual methods
.method public final a()Lcom/ironsource/q0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->a:Lcom/ironsource/q0;

    return-object v0
.end method

.method public a(Lcom/ironsource/Ca;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    iput-object p1, p0, Lcom/ironsource/Pa;->d:Lcom/ironsource/Ca;

    return-void
.end method

.method public final a(Lcom/ironsource/L2;)V
    .locals 0

    .line 3
    iput-object p1, p0, Lcom/ironsource/Pa;->f:Lcom/ironsource/L2;

    return-void
.end method

.method public final a(Lcom/ironsource/Ua;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Pa;->e:Lcom/ironsource/Ua;

    return-void
.end method

.method public final a(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/ironsource/Pa;->d:Lcom/ironsource/Ca;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/ironsource/Ca;->a(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/ironsource/v0;Lcom/ironsource/L2;)V
    .locals 2

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lcom/ironsource/Pa;->b:Lcom/ironsource/W2;

    invoke-virtual {v0}, Lcom/ironsource/W2;->getViewBinder()Lcom/ironsource/Ig;

    move-result-object v0

    iget-object v1, p0, Lcom/ironsource/Pa;->h:Lcom/ironsource/A0;

    invoke-virtual {p2, v0, v1}, Lcom/ironsource/L2;->a(Lcom/ironsource/Ig;Lcom/ironsource/A0;)V

    .line 6
    invoke-virtual {p1}, Lcom/ironsource/v0;->c()Lcom/unity3d/mediation/LevelPlayAdInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/ironsource/Pa;->d:Lcom/ironsource/Ca;

    if-eqz p2, :cond_0

    invoke-interface {p2, p1}, Lcom/ironsource/Ca;->onAdLoaded(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 3

    const-string v0, "message"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Lcom/ironsource/Pa;->a:Lcom/ironsource/q0;

    invoke-virtual {v0}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/z5;->h()Lcom/ironsource/ug;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Banner Single Ad Unit Strategy - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ironsource/ug;->f(Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/Pa;->e:Lcom/ironsource/Ua;

    invoke-interface {v0}, Lcom/ironsource/Ua;->b()V

    return-void
.end method

.method public final b(Lcom/ironsource/Ca;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/ironsource/Pa;->d:Lcom/ironsource/Ca;

    return-void
.end method

.method public c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->e:Lcom/ironsource/Ua;

    invoke-interface {v0}, Lcom/ironsource/Ua;->c()V

    return-void
.end method

.method public d()V
    .locals 0

    return-void
.end method

.method public final e()Lcom/ironsource/O2;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->i:Lcom/ironsource/O2;

    return-object v0
.end method

.method public f()V
    .locals 0

    return-void
.end method

.method public final g()Lcom/ironsource/M0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->g:Lcom/ironsource/M0;

    return-object v0
.end method

.method public final h()Lcom/ironsource/A0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->h:Lcom/ironsource/A0;

    return-object v0
.end method

.method public final i()Lcom/ironsource/N2;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->c:Lcom/ironsource/N2;

    return-object v0
.end method

.method public final j()Lcom/ironsource/W2;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->b:Lcom/ironsource/W2;

    return-object v0
.end method

.method public final k()Lcom/ironsource/L2;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->f:Lcom/ironsource/L2;

    return-object v0
.end method

.method public final l()Lcom/ironsource/Ua;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->e:Lcom/ironsource/Ua;

    return-object v0
.end method

.method public final m()Lcom/ironsource/Ca;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa;->d:Lcom/ironsource/Ca;

    return-object v0
.end method
