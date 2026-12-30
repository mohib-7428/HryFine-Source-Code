.class public final Lcom/ironsource/xd;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/yd;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/xd$a;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPreloadAdUnitsFactory.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PreloadAdUnitsFactory.kt\ncom/ironsource/services/preload/PreloadAdUnitsFactory\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,113:1\n1617#2,9:114\n1869#2:123\n1870#2:125\n1626#2:126\n1#3:124\n*S KotlinDebug\n*F\n+ 1 PreloadAdUnitsFactory.kt\ncom/ironsource/services/preload/PreloadAdUnitsFactory\n*L\n28#1:114,9\n28#1:123\n28#1:125\n28#1:126\n28#1:124\n*E\n"
.end annotation


# instance fields
.field private final a:Lcom/unity3d/mediation/LevelPlay$AdFormat;


# direct methods
.method public constructor <init>(Lcom/unity3d/mediation/LevelPlay$AdFormat;)V
    .locals 1

    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/xd;->a:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    return-void
.end method

.method private final a(Lcom/ironsource/Jd$c;ILcom/ironsource/Wa;)Lcom/ironsource/vd;
    .locals 14

    move-object v0, p0

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/Jd$c;->c()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    if-nez v10, :cond_0

    .line 3
    sget-object v1, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string v2, "invalid adUnitId"

    invoke-virtual {v1, v2}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    return-object v11

    .line 8
    :cond_0
    invoke-virtual {p1}, Lcom/ironsource/Jd$c;->d()Ljava/util/List;

    move-result-object v12

    if-nez v12, :cond_1

    .line 10
    sget-object v1, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string v2, "invalid instances"

    invoke-virtual {v1, v2}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    return-object v11

    .line 15
    :cond_1
    new-instance v13, Lcom/ironsource/h0;

    .line 16
    iget-object v1, v0, Lcom/ironsource/xd;->a:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-static {v1}, Lcom/unity3d/mediation/a;->a(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v2

    .line 17
    sget-object v1, Lcom/ironsource/u7;->a:Lcom/ironsource/u7;

    invoke-virtual {v1}, Lcom/ironsource/u7;->a()Ljava/util/UUID;

    move-result-object v3

    const/16 v8, 0x38

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v13

    move-object v4, v10

    .line 18
    invoke-direct/range {v1 .. v9}, Lcom/ironsource/h0;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Ljava/util/UUID;Ljava/lang/String;Lcom/ironsource/kd;Lcom/ironsource/Yf;Ljava/lang/Double;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v1, p3

    .line 25
    invoke-direct {p0, v13, v1}, Lcom/ironsource/xd;->a(Lcom/ironsource/h0;Lcom/ironsource/Wa;)Lcom/ironsource/y0;

    move-result-object v9

    if-nez v9, :cond_2

    .line 27
    sget-object v1, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string v2, "adunit data is null"

    invoke-virtual {v1, v2}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    return-object v11

    .line 31
    :cond_2
    new-instance v1, Lcom/ironsource/q0;

    iget-object v2, v0, Lcom/ironsource/xd;->a:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-static {v2}, Lcom/unity3d/mediation/a;->a(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v2

    sget-object v3, Lcom/ironsource/F0$b;->a:Lcom/ironsource/F0$b;

    invoke-direct {v1, v2, v3}, Lcom/ironsource/q0;-><init>(Lcom/ironsource/mediationsdk/IronSource$a;Lcom/ironsource/F0$b;)V

    .line 32
    new-instance v11, Lcom/ironsource/U0;

    invoke-direct {v11, v1, v9, v3}, Lcom/ironsource/U0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/y0;Lcom/ironsource/F0$b;)V

    .line 33
    invoke-virtual {v11}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v1

    new-instance v2, Lcom/ironsource/D0;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v3, v2

    move-object v4, v11

    move-object v5, v13

    invoke-direct/range {v3 .. v8}, Lcom/ironsource/D0;-><init>(Lcom/ironsource/q0;Lcom/ironsource/h0;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v1, v2}, Lcom/ironsource/z5;->a(Lcom/ironsource/E0;)V

    .line 36
    new-instance v7, Lcom/ironsource/Bd;

    const/4 v5, 0x4

    const/4 v4, 0x0

    move-object v1, v7

    move-object v2, v11

    move-object v3, v9

    invoke-direct/range {v1 .. v6}, Lcom/ironsource/Bd;-><init>(Lcom/ironsource/U0;Lcom/ironsource/y0;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 41
    new-instance v8, Lcom/ironsource/vd;

    move-object v1, v8

    move-object v2, v10

    move-object v3, v12

    move/from16 v4, p2

    move-object v5, v7

    move-object v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/ironsource/vd;-><init>(Ljava/lang/String;Ljava/util/List;ILcom/ironsource/Cd;Lcom/ironsource/U0;)V

    return-object v8
.end method

.method private final a(Lcom/ironsource/h0;Lcom/ironsource/Wa;)Lcom/ironsource/y0;
    .locals 4

    const-string v0, "Unsupported ad format for preload: "

    .line 42
    :try_start_0
    iget-object v1, p0, Lcom/ironsource/xd;->a:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    sget-object v2, Lcom/ironsource/xd$a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 47
    sget-object v0, Lcom/ironsource/ie;->z:Lcom/ironsource/ie$a;

    invoke-virtual {v0, p1, p2, v3}, Lcom/ironsource/ie$a;->a(Lcom/ironsource/h0;Lcom/ironsource/Wa;Z)Lcom/ironsource/ie;

    move-result-object p1

    goto :goto_0

    .line 48
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    iget-object p2, p0, Lcom/ironsource/xd;->a:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 49
    :cond_1
    sget-object v0, Lcom/ironsource/F9;->z:Lcom/ironsource/F9$a;

    invoke-virtual {v0, p1, p2, v3}, Lcom/ironsource/F9$a;->a(Lcom/ironsource/h0;Lcom/ironsource/Wa;Z)Lcom/ironsource/F9;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p1

    :catch_0
    move-exception p1

    .line 56
    sget-object p2, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    .line 57
    iget-object v0, p0, Lcom/ironsource/xd;->a:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to create AdUnitData for ad format "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 58
    invoke-virtual {p2, p1}, Lcom/ironsource/mediationsdk/logger/IronLog;->error(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public a(Ljava/util/List;ILcom/ironsource/Wa;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/ironsource/Jd$c;",
            ">;I",
            "Lcom/ironsource/Wa;",
            ")",
            "Ljava/util/List<",
            "Lcom/ironsource/wd;",
            ">;"
        }
    .end annotation

    const-string v0, "config"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "levelPlayConfig"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 68
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 69
    check-cast v1, Lcom/ironsource/Jd$c;

    .line 70
    invoke-direct {p0, v1, p2, p3}, Lcom/ironsource/xd;->a(Lcom/ironsource/Jd$c;ILcom/ironsource/Wa;)Lcom/ironsource/vd;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 164
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method
