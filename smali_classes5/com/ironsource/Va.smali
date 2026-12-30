.class public final Lcom/ironsource/Va;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/Va$a;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLevelPlayBannerStrategyFactory.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LevelPlayBannerStrategyFactory.kt\ncom/unity3d/mediation/internal/ads/banner/strategy/LevelPlayBannerStrategyFactory\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,54:1\n1#2:55\n*E\n"
.end annotation


# static fields
.field public static final a:Lcom/ironsource/Va;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/ironsource/Va;

    invoke-direct {v0}, Lcom/ironsource/Va;-><init>()V

    sput-object v0, Lcom/ironsource/Va;->a:Lcom/ironsource/Va;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/ironsource/Va;Lcom/ironsource/q0;Lcom/ironsource/W2;Lcom/ironsource/Va$a;Lcom/ironsource/Ca;Lcom/ironsource/N2;Lcom/ironsource/o4;ILjava/lang/Object;)Lcom/ironsource/Ba;
    .locals 7

    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    .line 1
    new-instance p6, Lcom/ironsource/o4$a;

    invoke-direct {p6}, Lcom/ironsource/o4$a;-><init>()V

    :cond_0
    move-object v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 2
    invoke-virtual/range {v0 .. v6}, Lcom/ironsource/Va;->a(Lcom/ironsource/q0;Lcom/ironsource/W2;Lcom/ironsource/Va$a;Lcom/ironsource/Ca;Lcom/ironsource/N2;Lcom/ironsource/o4;)Lcom/ironsource/Ba;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/ironsource/q0;Lcom/ironsource/W2;Lcom/ironsource/Va$a;Lcom/ironsource/Ca;Lcom/ironsource/N2;Lcom/ironsource/o4;)Lcom/ironsource/Ba;
    .locals 17

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    const-string v0, "adTools"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bannerContainer"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    move-object/from16 v3, p3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "strategyListener"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bannerAdUnitFactory"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "timeProvider"

    move-object/from16 v10, p6

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    .line 4
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Va$a;->f()Z

    move-result v4

    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Va$a;->d()J

    move-result-wide v5

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "Creating banner strategy, isAutoRefreshEnabled: "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, ", refreshInterval: "

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 5
    invoke-virtual {v0, v4}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 9
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Va$a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 10
    new-instance v14, Lcom/ironsource/Fa;

    .line 13
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Va$a;->d()J

    move-result-wide v4

    .line 14
    invoke-virtual/range {p3 .. p3}, Lcom/ironsource/Va$a;->e()J

    move-result-wide v11

    .line 19
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->h()Lcom/ironsource/y7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/p5;->z()Z

    move-result v13

    const/16 v15, 0x40

    const/16 v16, 0x0

    const/4 v9, 0x0

    move-object v0, v14

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide v3, v4

    move-wide v5, v11

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object/from16 v10, p6

    move v11, v13

    move v12, v15

    move-object/from16 v13, v16

    .line 20
    invoke-direct/range {v0 .. v13}, Lcom/ironsource/Fa;-><init>(Lcom/ironsource/q0;Lcom/ironsource/W2;JJLcom/ironsource/Ca;Lcom/ironsource/N2;Lcom/ironsource/Kf;Lcom/ironsource/o4;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_0

    .line 31
    :cond_0
    new-instance v14, Lcom/ironsource/Pa;

    invoke-direct {v14, v1, v2, v8}, Lcom/ironsource/Pa;-><init>(Lcom/ironsource/q0;Lcom/ironsource/W2;Lcom/ironsource/N2;)V

    .line 35
    invoke-virtual {v14, v7}, Lcom/ironsource/Pa;->a(Lcom/ironsource/Ca;)V

    :goto_0
    return-object v14
.end method
