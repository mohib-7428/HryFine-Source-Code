.class public Lcom/ironsource/U0;
.super Lcom/ironsource/q0;
.source "SourceFile"


# instance fields
.field private final f:Lcom/ironsource/q0;

.field private final g:Lcom/ironsource/R0;

.field private h:Lcom/ironsource/k2;


# direct methods
.method public constructor <init>(Lcom/ironsource/U0;Lcom/ironsource/F0$b;)V
    .locals 1

    const-string v0, "adUnitTools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "level"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0, p1, p2}, Lcom/ironsource/q0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/F0$b;)V

    .line 9
    iget-object p2, p1, Lcom/ironsource/U0;->f:Lcom/ironsource/q0;

    iput-object p2, p0, Lcom/ironsource/U0;->f:Lcom/ironsource/q0;

    .line 10
    iget-object p2, p1, Lcom/ironsource/U0;->g:Lcom/ironsource/R0;

    iput-object p2, p0, Lcom/ironsource/U0;->g:Lcom/ironsource/R0;

    .line 11
    iget-object p1, p1, Lcom/ironsource/U0;->h:Lcom/ironsource/k2;

    iput-object p1, p0, Lcom/ironsource/U0;->h:Lcom/ironsource/k2;

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/q0;Lcom/ironsource/y0;Lcom/ironsource/F0$b;)V
    .locals 1

    const-string v0, "adTools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitData"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "level"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p3}, Lcom/ironsource/q0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/F0$b;)V

    .line 2
    iput-object p1, p0, Lcom/ironsource/U0;->f:Lcom/ironsource/q0;

    .line 5
    invoke-virtual {p2}, Lcom/ironsource/y0;->e()Lcom/ironsource/s2;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/s2;->c()I

    move-result p1

    .line 6
    invoke-static {p2, p1}, Lcom/ironsource/Nf;->a(Lcom/ironsource/y0;I)Lcom/ironsource/R0;

    move-result-object p1

    const-string p2, "getAdUnitPerformance(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iput-object p1, p0, Lcom/ironsource/U0;->g:Lcom/ironsource/R0;

    return-void
.end method


# virtual methods
.method public final a(Lcom/ironsource/C;)Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/C;",
            ")",
            "Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter<",
            "**>;"
        }
    .end annotation

    const-string v0, "instanceData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-static {}, Lcom/ironsource/mediationsdk/c;->d()Lcom/ironsource/mediationsdk/c;

    move-result-object v0

    .line 5
    invoke-virtual {p1}, Lcom/ironsource/C;->v()Lcom/ironsource/mediationsdk/model/NetworkSettings;

    move-result-object v1

    .line 6
    invoke-virtual {p1}, Lcom/ironsource/C;->i()Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v2

    .line 7
    invoke-virtual {p1}, Lcom/ironsource/C;->j()Lcom/ironsource/y0;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/h0;->b()Ljava/util/UUID;

    move-result-object p1

    .line 8
    invoke-virtual {v0, v1, v2, p1}, Lcom/ironsource/mediationsdk/c;->a(Lcom/ironsource/mediationsdk/model/NetworkSettings;Lcom/ironsource/mediationsdk/IronSource$a;Ljava/util/UUID;)Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter;

    move-result-object p1

    return-object p1
.end method

.method public final a(Lcom/ironsource/mediationsdk/model/NetworkSettings;Lcom/ironsource/mediationsdk/IronSource$a;Ljava/util/UUID;)Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/mediationsdk/model/NetworkSettings;",
            "Lcom/ironsource/mediationsdk/IronSource$a;",
            "Ljava/util/UUID;",
            ")",
            "Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter<",
            "**>;"
        }
    .end annotation

    const-string v0, "providerSettings"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adFormat"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-static {}, Lcom/ironsource/mediationsdk/c;->d()Lcom/ironsource/mediationsdk/c;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/ironsource/mediationsdk/c;->a(Lcom/ironsource/mediationsdk/model/NetworkSettings;Lcom/ironsource/mediationsdk/IronSource$a;Ljava/util/UUID;)Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter;

    move-result-object p1

    return-object p1
.end method

.method public final a(JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "instanceName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-static {p1, p2, p3}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "getTransId(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final a(Lcom/ironsource/environment/thread/a;)V
    .locals 1

    const-string/jumbo v0, "task"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v0, Lcom/ironsource/Of;->a:Lcom/ironsource/Of;

    invoke-virtual {v0, p1}, Lcom/ironsource/Of;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Lcom/ironsource/k2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/ironsource/U0;->h:Lcom/ironsource/k2;

    return-void
.end method

.method public final e(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "serverData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {}, Lcom/ironsource/mediationsdk/d;->b()Lcom/ironsource/mediationsdk/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ironsource/mediationsdk/d;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "getDynamicDemandSourceIdFromServerData(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final h()Lcom/ironsource/R0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/U0;->g:Lcom/ironsource/R0;

    return-object v0
.end method

.method public final i()Lcom/ironsource/k2;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/U0;->h:Lcom/ironsource/k2;

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/mediationsdk/p;->f()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final k()Lcom/ironsource/ea;
    .locals 1

    .line 1
    invoke-static {}, Lcom/ironsource/Nf;->a()Lcom/ironsource/ea;

    move-result-object v0

    return-object v0
.end method

.method public final l()Lcom/ironsource/L8$a;
    .locals 1

    .line 1
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->a()Lcom/ironsource/G7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/G7;->i()Lcom/ironsource/L8$a;

    move-result-object v0

    return-object v0
.end method
