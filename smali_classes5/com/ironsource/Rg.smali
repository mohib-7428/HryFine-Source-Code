.class public abstract Lcom/ironsource/Rg;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/Rg$a;,
        Lcom/ironsource/Rg$b;
    }
.end annotation


# static fields
.field public static final d:Lcom/ironsource/Rg$a;


# instance fields
.field private final a:Lcom/ironsource/U0;

.field private final b:Lcom/ironsource/y0;

.field private final c:Lcom/ironsource/Zc;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/ironsource/Rg$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ironsource/Rg$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ironsource/Rg;->d:Lcom/ironsource/Rg$a;

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/U0;Lcom/ironsource/y0;)V
    .locals 1

    const-string v0, "adTools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitData"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Rg;->a:Lcom/ironsource/U0;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    .line 6
    new-instance p1, Lcom/ironsource/Rg$c;

    invoke-direct {p1}, Lcom/ironsource/Rg$c;-><init>()V

    iput-object p1, p0, Lcom/ironsource/Rg;->c:Lcom/ironsource/Zc;

    return-void
.end method

.method private final a(Lcom/ironsource/q2;Lcom/ironsource/n2;Lcom/ironsource/E;Lcom/ironsource/I;)Lcom/ironsource/B;
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p4

    .line 31
    iget-object v2, v0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/q2;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getInstanceName(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/ironsource/y0;->a(Ljava/lang/String;)Lcom/ironsource/mediationsdk/model/NetworkSettings;

    move-result-object v7

    const/4 v2, 0x0

    if-nez v7, :cond_0

    .line 32
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/q2;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    const-string v3, "Could not find matching provider settings for auction response item"

    invoke-direct {p0, v3, v1}, Lcom/ironsource/Rg;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_0
    if-nez v1, :cond_1

    .line 43
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/q2;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    const-string v3, "Could not find matching adInstancePayload for auction response item"

    invoke-direct {p0, v3, v1}, Lcom/ironsource/Rg;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 51
    :cond_1
    invoke-static {}, Lcom/ironsource/mediationsdk/c;->d()Lcom/ironsource/mediationsdk/c;

    move-result-object v2

    .line 53
    iget-object v3, v0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    invoke-virtual {v3}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ironsource/h0;->a()Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v3

    iget-object v4, v0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    invoke-virtual {v4}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ironsource/h0;->b()Ljava/util/UUID;

    move-result-object v4

    .line 54
    invoke-virtual {v2, v7, v3, v4}, Lcom/ironsource/mediationsdk/c;->b(Lcom/ironsource/mediationsdk/model/NetworkSettings;Lcom/ironsource/mediationsdk/IronSource$a;Ljava/util/UUID;)Lcom/ironsource/mediationsdk/adunit/adapter/internal/AdapterBaseInterface;

    .line 57
    iget-object v2, v0, Lcom/ironsource/Rg;->a:Lcom/ironsource/U0;

    invoke-virtual {v2}, Lcom/ironsource/q0;->g()I

    move-result v11

    .line 59
    new-instance v2, Lcom/ironsource/C;

    .line 60
    iget-object v6, v0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    .line 63
    new-instance v9, Lcom/ironsource/d1;

    .line 65
    invoke-virtual {v6, v7}, Lcom/ironsource/y0;->b(Lcom/ironsource/mediationsdk/model/NetworkSettings;)Lorg/json/JSONObject;

    move-result-object v3

    .line 66
    iget-object v4, v0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    invoke-virtual {v4}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ironsource/h0;->a()Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v4

    .line 67
    invoke-direct {v9, v7, v3, v4}, Lcom/ironsource/d1;-><init>(Lcom/ironsource/mediationsdk/model/NetworkSettings;Lorg/json/JSONObject;Lcom/ironsource/mediationsdk/IronSource$a;)V

    const/16 v13, 0x40

    const/4 v14, 0x0

    const/4 v12, 0x0

    move-object v5, v2

    move-object/from16 v8, p2

    move-object/from16 v10, p1

    .line 68
    invoke-direct/range {v5 .. v14}, Lcom/ironsource/C;-><init>(Lcom/ironsource/y0;Lcom/ironsource/mediationsdk/model/NetworkSettings;Lcom/ironsource/n2;Lcom/ironsource/d1;Lcom/ironsource/q2;IZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v3, p3

    .line 78
    invoke-interface {v3, v2, v1}, Lcom/ironsource/E;->a(Lcom/ironsource/C;Lcom/ironsource/I;)Lcom/ironsource/B;

    move-result-object v1

    return-object v1
.end method

.method public static synthetic a(Lcom/ironsource/Rg;Ljava/util/List;Ljava/util/Map;Lcom/ironsource/n2;Lcom/ironsource/E;Lcom/ironsource/B;ILjava/lang/Object;)Lcom/ironsource/Tg;
    .locals 6

    if-nez p7, :cond_1

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 2
    invoke-virtual/range {v0 .. v5}, Lcom/ironsource/Rg;->a(Ljava/util/List;Ljava/util/Map;Lcom/ironsource/n2;Lcom/ironsource/E;Lcom/ironsource/B;)Lcom/ironsource/Tg;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: createAdInstanceWaterfall"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " - item = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 80
    sget-object p2, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v0, p0, Lcom/ironsource/Rg;->a:Lcom/ironsource/U0;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p1, v1, v2, v1}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/ironsource/mediationsdk/logger/IronLog;->error(Ljava/lang/String;)V

    .line 81
    iget-object p2, p0, Lcom/ironsource/Rg;->a:Lcom/ironsource/U0;

    invoke-virtual {p2}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object p2

    invoke-virtual {p2}, Lcom/ironsource/z5;->h()Lcom/ironsource/ug;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ironsource/ug;->i(Ljava/lang/String;)V

    return-void
.end method

.method private final b()Lcom/ironsource/Ad;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    invoke-virtual {v0}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/h0;->a()Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v0

    sget-object v1, Lcom/ironsource/Rg$b;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 7
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v2, p0, Lcom/ironsource/Rg;->a:Lcom/ironsource/U0;

    const-string v3, "Unable to reset preloaded instance"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4, v1, v4}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    goto :goto_0

    .line 8
    :cond_0
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->G()Lcom/ironsource/zd;

    move-result-object v4

    goto :goto_0

    .line 9
    :cond_1
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->B()Lcom/ironsource/zd;

    move-result-object v4

    :goto_0
    return-object v4
.end method


# virtual methods
.method public final a(Ljava/util/List;Ljava/util/Map;Lcom/ironsource/n2;Lcom/ironsource/E;Lcom/ironsource/B;)Lcom/ironsource/Tg;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/ironsource/q2;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/I;",
            ">;",
            "Lcom/ironsource/n2;",
            "Lcom/ironsource/E;",
            "Lcom/ironsource/B;",
            ")",
            "Lcom/ironsource/Tg;"
        }
    .end annotation

    const-string/jumbo v0, "waterfallItems"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adInstancePayloads"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "auctionData"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adInstanceFactory"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v1, p0, Lcom/ironsource/Rg;->a:Lcom/ironsource/U0;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "waterfall.size() = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v1, v2, v3, v4, v3}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 6
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v5, v2

    :goto_0
    if-ge v2, v1, :cond_2

    .line 7
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/ironsource/q2;

    if-nez v5, :cond_0

    if-eqz p5, :cond_0

    .line 10
    invoke-virtual {p5}, Lcom/ironsource/B;->p()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lcom/ironsource/q2;->c()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 12
    invoke-virtual {p5, v6}, Lcom/ironsource/B;->a(Lcom/ironsource/q2;)V

    .line 13
    invoke-virtual {v0, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x1

    goto :goto_1

    .line 16
    :cond_0
    invoke-virtual {v6}, Lcom/ironsource/q2;->c()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/ironsource/I;

    .line 18
    invoke-direct {p0, v6, p3, p4, v7}, Lcom/ironsource/Rg;->a(Lcom/ironsource/q2;Lcom/ironsource/n2;Lcom/ironsource/E;Lcom/ironsource/I;)Lcom/ironsource/B;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 20
    invoke-virtual {v6}, Lcom/ironsource/B;->g()Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 21
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-eqz p5, :cond_3

    if-nez v5, :cond_3

    .line 26
    invoke-virtual {p0}, Lcom/ironsource/Rg;->c()V

    .line 28
    :cond_3
    new-instance p1, Lcom/ironsource/Tg;

    invoke-direct {p1, v0}, Lcom/ironsource/Tg;-><init>(Ljava/util/List;)V

    .line 29
    invoke-virtual {p1}, Lcom/ironsource/Tg;->d()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "updateWaterfall() - next waterfall is "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 30
    sget-object p3, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object p4, p0, Lcom/ironsource/Rg;->a:Lcom/ironsource/U0;

    invoke-static {p4, p2, v3, v4, v3}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    return-object p1
.end method

.method public a()Lcom/ironsource/Zc;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Rg;->c:Lcom/ironsource/Zc;

    return-object v0
.end method

.method public abstract a(Lcom/ironsource/E;Lcom/ironsource/Sg;)V
.end method

.method protected final c()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/ironsource/Rg;->b()Lcom/ironsource/Ad;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v1, p0, Lcom/ironsource/Rg;->b:Lcom/ironsource/y0;

    invoke-virtual {v1}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/ironsource/Ad;->a(Ljava/lang/String;Z)V

    return-void
.end method
