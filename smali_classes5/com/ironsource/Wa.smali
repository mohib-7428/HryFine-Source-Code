.class public final Lcom/ironsource/Wa;
.super Lcom/ironsource/se;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/Wa$a;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLevelPlayConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LevelPlayConfig.kt\ncom/unity3d/mediation/internal/LevelPlayConfig\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,216:1\n1563#2:217\n1634#2,3:218\n1617#2,9:221\n1869#2:230\n1870#2:232\n1626#2:233\n1563#2:234\n1634#2,3:235\n1#3:231\n1#3:238\n*S KotlinDebug\n*F\n+ 1 LevelPlayConfig.kt\ncom/unity3d/mediation/internal/LevelPlayConfig\n*L\n28#1:217\n28#1:218,3\n40#1:221,9\n40#1:230\n40#1:232\n40#1:233\n87#1:234\n87#1:235,3\n40#1:231\n*E\n"
.end annotation


# direct methods
.method public constructor <init>(Lcom/ironsource/se;)V
    .locals 1

    const-string v0, "sdkConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1}, Lcom/ironsource/se;-><init>(Lcom/ironsource/se;)V

    return-void
.end method

.method private final a(Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/lang/String;)Lcom/ironsource/v6$c;
    .locals 3

    .line 24
    sget-object v0, Lcom/unity3d/mediation/LevelPlay$AdFormat;->REWARDED:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 26
    :goto_0
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/N3;->a()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/u;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 29
    invoke-virtual {p1}, Lcom/ironsource/u;->a()Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ironsource/u$b;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/ironsource/u$b;->g()Lcom/ironsource/Ed;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/ironsource/Ed;->a()Lcom/ironsource/v6$c;

    move-result-object p2

    goto :goto_1

    :cond_1
    move-object p2, v1

    :goto_1
    if-eqz p1, :cond_2

    .line 30
    invoke-virtual {p1}, Lcom/ironsource/u;->b()Lcom/ironsource/u$b;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/ironsource/u$b;->g()Lcom/ironsource/Ed;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/ironsource/Ed;->a()Lcom/ironsource/v6$c;

    move-result-object v1

    :cond_2
    if-nez p2, :cond_3

    move-object p2, v1

    :cond_3
    if-eqz p2, :cond_4

    return-object p2

    :cond_4
    if-eqz v0, :cond_5

    .line 37
    sget-object p1, Lcom/ironsource/v6$c;->c:Lcom/ironsource/v6$c;

    goto :goto_2

    .line 38
    :cond_5
    sget-object p1, Lcom/ironsource/v6$c;->b:Lcom/ironsource/v6$c;

    :goto_2
    return-object p1
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/ironsource/Va$a;
    .locals 9

    const-string v0, "adUnitId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/N3;->c()Lcom/ironsource/T2;

    move-result-object v0

    .line 10
    invoke-virtual {v0}, Lcom/ironsource/T2;->a()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/T2$a;

    if-eqz p1, :cond_0

    .line 11
    invoke-virtual {p1}, Lcom/ironsource/T2$a;->c()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/ironsource/T2;->b()Lcom/ironsource/T2$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/T2$a;->c()I

    move-result v1

    :goto_0
    if-eqz p1, :cond_1

    .line 13
    invoke-virtual {p1}, Lcom/ironsource/T2$a;->e()Z

    move-result v2

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Lcom/ironsource/T2;->b()Lcom/ironsource/T2$a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ironsource/T2$a;->e()Z

    move-result v2

    :goto_1
    move v4, v2

    if-eqz p1, :cond_2

    .line 15
    invoke-virtual {p1}, Lcom/ironsource/T2$a;->d()J

    move-result-wide v2

    goto :goto_2

    .line 16
    :cond_2
    invoke-virtual {v0}, Lcom/ironsource/T2;->b()Lcom/ironsource/T2$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/T2$a;->d()J

    move-result-wide v2

    :goto_2
    move-wide v7, v2

    .line 18
    new-instance p1, Lcom/ironsource/Va$a;

    int-to-long v5, v1

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lcom/ironsource/Va$a;-><init>(ZJJ)V

    return-object p1
.end method

.method public final a(Lcom/ironsource/xb;)Lcom/ironsource/w0;
    .locals 2

    const-string/jumbo v0, "tools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    new-instance v0, Lcom/ironsource/w0;

    .line 22
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/N3;->a()Ljava/util/Map;

    move-result-object v1

    .line 23
    invoke-direct {v0, p1, v1}, Lcom/ironsource/w0;-><init>(Lcom/ironsource/xb;Ljava/util/Map;)V

    return-object v0
.end method

.method public final a(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/mediation/LevelPlay$AdFormat;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Be;->d()Lcom/ironsource/Jd;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Jd;->a()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/Jd$a;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/ironsource/Jd$a;->a()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_1

    .line 20
    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method public final a(Ljava/lang/String;Lcom/unity3d/mediation/LevelPlay$AdFormat;)Z
    .locals 1

    const-string v0, "adUnitId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adFormat"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Lcom/ironsource/Be;->d()Lcom/ironsource/Jd;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/Jd;->a()Ljava/util/Map;

    move-result-object v0

    .line 4
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ironsource/Jd$a;

    if-eqz p2, :cond_0

    .line 7
    invoke-virtual {p2}, Lcom/ironsource/Jd$a;->a()Ljava/util/Map;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 8
    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return p2
.end method

.method public final b(Lcom/unity3d/mediation/LevelPlay$AdFormat;)J
    .locals 4

    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    .line 7
    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    .line 8
    invoke-virtual {v0}, Lcom/ironsource/N3;->a()Ljava/util/Map;

    move-result-object v0

    .line 9
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/u;

    if-eqz p1, :cond_0

    .line 12
    invoke-virtual {p1}, Lcom/ironsource/u;->b()Lcom/ironsource/u$b;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 13
    invoke-virtual {p1}, Lcom/ironsource/u$b;->d()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 14
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x3c

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    .line 20
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    :cond_1
    return-wide v0
.end method

.method public final b(Lcom/ironsource/xb;)Lcom/ironsource/nd;
    .locals 2

    const-string/jumbo v0, "tools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    new-instance v0, Lcom/ironsource/nd;

    .line 4
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/N3;->a()Ljava/util/Map;

    move-result-object v1

    .line 5
    invoke-direct {v0, p1, v1}, Lcom/ironsource/nd;-><init>(Lcom/ironsource/xb;Ljava/util/Map;)V

    return-object v0
.end method

.method public final b(Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/lang/String;)Lcom/ironsource/v6$a;
    .locals 1

    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/ironsource/Wa;->a(Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/lang/String;)Lcom/ironsource/v6$c;

    move-result-object p1

    .line 2
    new-instance p2, Lcom/ironsource/v6$a;

    invoke-direct {p2, p1}, Lcom/ironsource/v6$a;-><init>(Lcom/ironsource/v6$c;)V

    return-object p2
.end method

.method public final c(Lcom/ironsource/xb;)Lcom/ironsource/Yd;
    .locals 4

    const-string/jumbo v0, "tools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/N3;->a()Ljava/util/Map;

    move-result-object v0

    sget-object v1, Lcom/unity3d/mediation/LevelPlay$AdFormat;->REWARDED:Lcom/unity3d/mediation/LevelPlay$AdFormat;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/u;

    .line 64
    new-instance v1, Lcom/ironsource/Yd;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {v0}, Lcom/ironsource/u;->a()Ljava/util/Map;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/ironsource/u;->c()Ljava/util/Map;

    move-result-object v2

    .line 66
    :cond_1
    invoke-direct {v1, p1, v3, v2}, Lcom/ironsource/Yd;-><init>(Lcom/ironsource/xb;Ljava/util/Map;Ljava/util/Map;)V

    return-object v1
.end method

.method public final c(Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/lang/String;)Lcom/ironsource/kd;
    .locals 10

    .line 1
    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v0, Lcom/ironsource/Wa$a;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_8

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    const/4 v1, 0x3

    const-string v2, " configurations"

    const-string v3, "Error getting "

    if-eq v0, v1, :cond_3

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    .line 35
    invoke-virtual {p0}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/M3;->e()Lcom/ironsource/Tb;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_1

    .line 37
    invoke-virtual {v0, p2}, Lcom/ironsource/Tb;->a(Ljava/lang/String;)Lcom/ironsource/ec;

    move-result-object p2

    if-nez p2, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Tb;->e()Lcom/ironsource/ec;

    move-result-object p2

    :cond_0
    if-eqz p2, :cond_1

    .line 38
    new-instance p1, Lcom/ironsource/kd;

    invoke-direct {p1, p2}, Lcom/ironsource/kd;-><init>(Lcom/ironsource/m3;)V

    return-object p1

    .line 42
    :cond_1
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 2
    :cond_2
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 43
    :cond_3
    invoke-virtual {p0}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/M3;->c()Lcom/ironsource/U2;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 44
    invoke-virtual {v0, p2}, Lcom/ironsource/U2;->a(Ljava/lang/String;)Lcom/ironsource/e3;

    move-result-object p1

    if-nez p1, :cond_4

    invoke-virtual {v0}, Lcom/ironsource/U2;->i()Lcom/ironsource/e3;

    move-result-object p1

    const-string p2, "getDefaultBannerPlacement(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    :cond_4
    new-instance p2, Lcom/ironsource/kd;

    invoke-direct {p2, p1}, Lcom/ironsource/kd;-><init>(Lcom/ironsource/m3;)V

    return-object p2

    .line 49
    :cond_5
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 50
    :cond_6
    invoke-virtual {p0}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/M3;->d()Lcom/ironsource/H9;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 51
    invoke-virtual {p1, p2}, Lcom/ironsource/H9;->a(Ljava/lang/String;)Lcom/ironsource/L9;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 52
    new-instance p2, Lcom/ironsource/kd;

    invoke-direct {p2, p1}, Lcom/ironsource/kd;-><init>(Lcom/ironsource/m3;)V

    return-object p2

    :cond_7
    return-object v2

    .line 53
    :cond_8
    invoke-virtual {p0}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/M3;->f()Lcom/ironsource/ke;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 54
    invoke-virtual {p1, p2}, Lcom/ironsource/ke;->a(Ljava/lang/String;)Lcom/ironsource/kd;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 55
    new-instance p2, Lcom/ironsource/kd;

    .line 56
    invoke-virtual {p1}, Lcom/ironsource/m3;->b()I

    move-result v4

    .line 57
    invoke-virtual {p1}, Lcom/ironsource/m3;->c()Ljava/lang/String;

    move-result-object v5

    .line 58
    invoke-virtual {p1}, Lcom/ironsource/m3;->d()Z

    move-result v6

    .line 59
    invoke-virtual {p1}, Lcom/ironsource/kd;->f()Ljava/lang/String;

    move-result-object v7

    .line 60
    invoke-virtual {p1}, Lcom/ironsource/kd;->e()I

    move-result v8

    .line 61
    invoke-virtual {p1}, Lcom/ironsource/m3;->a()Lcom/ironsource/ld;

    move-result-object v9

    move-object v3, p2

    .line 62
    invoke-direct/range {v3 .. v9}, Lcom/ironsource/kd;-><init>(ILjava/lang/String;ZLjava/lang/String;ILcom/ironsource/ld;)V

    return-object p2

    :cond_9
    return-object v2
.end method

.method public final c(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/mediation/LevelPlay$AdFormat;",
            ")",
            "Ljava/util/List<",
            "Lcom/ironsource/Jd$c;",
            ">;"
        }
    .end annotation

    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Be;->d()Lcom/ironsource/Jd;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ironsource/Jd;->a(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final d(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/mediation/LevelPlay$AdFormat;",
            ")",
            "Ljava/util/List<",
            "Lcom/ironsource/Bc;",
            ">;"
        }
    .end annotation

    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Lcom/ironsource/Be;->d()Lcom/ironsource/Jd;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/Jd;->a()Ljava/util/Map;

    move-result-object v0

    .line 4
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/Jd$a;

    if-eqz v0, :cond_1

    .line 7
    invoke-virtual {v0}, Lcom/ironsource/Jd$a;->a()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 8
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 198
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 199
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 200
    check-cast v2, Ljava/lang/String;

    .line 201
    invoke-virtual {p0, p1, v2}, Lcom/ironsource/Wa;->d(Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 392
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 393
    :cond_0
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->flatten(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 394
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public final d(Lcom/unity3d/mediation/LevelPlay$AdFormat;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/unity3d/mediation/LevelPlay$AdFormat;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/ironsource/Bc;",
            ">;"
        }
    .end annotation

    const-string v0, "adFormat"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 395
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    .line 396
    invoke-virtual {v0}, Lcom/ironsource/Be;->d()Lcom/ironsource/Jd;

    move-result-object v0

    .line 397
    invoke-virtual {v0}, Lcom/ironsource/Jd;->a()Ljava/util/Map;

    move-result-object v0

    .line 398
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/Jd$a;

    if-eqz p1, :cond_1

    .line 401
    invoke-virtual {p1}, Lcom/ironsource/Jd$a;->a()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 402
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/Jd$b;

    if-eqz p1, :cond_1

    .line 403
    invoke-virtual {p1}, Lcom/ironsource/Jd$b;->a()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 585
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 594
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 595
    check-cast v0, Ljava/lang/String;

    .line 596
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/Be;->e()Lcom/ironsource/Od;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/Od;->a()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ironsource/Bc;

    if-eqz v0, :cond_0

    .line 784
    invoke-interface {p2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 785
    :cond_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    :cond_2
    return-object p2
.end method

.method public final i()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/N3;->b()Lcom/ironsource/B1;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/B1;->c()Lcom/ironsource/I1;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/I1;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final j()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/N3;->b()Lcom/ironsource/B1;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Lcom/ironsource/B1;->d()Lcom/ironsource/M1;

    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lcom/ironsource/M1;->e()Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6
    invoke-static {v0}, Lcom/ironsource/la;->b(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v0

    const-string v1, "jsonArrayToStringList(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final k()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/unity3d/mediation/LevelPlayAdSize;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Lcom/ironsource/N3;->c()Lcom/ironsource/T2;

    move-result-object v0

    .line 4
    invoke-virtual {v0}, Lcom/ironsource/T2;->b()Lcom/ironsource/T2$a;

    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lcom/ironsource/T2$a;->a()Ljava/util/List;

    move-result-object v0

    .line 153
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 154
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 155
    check-cast v2, Ljava/lang/String;

    .line 156
    sget-object v3, Lcom/unity3d/mediation/LevelPlayAdSize;->Companion:Lcom/unity3d/mediation/LevelPlayAdSize$Companion;

    invoke-virtual {v3, v2}, Lcom/unity3d/mediation/LevelPlayAdSize$Companion;->createAdSize$mediationsdk_release(Ljava/lang/String;)Lcom/unity3d/mediation/LevelPlayAdSize;

    move-result-object v2

    .line 305
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public final l()F
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/N3;->c()Lcom/ironsource/T2;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/T2;->b()Lcom/ironsource/T2$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/T2$a;->b()F

    move-result v0

    return v0
.end method

.method public final m()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->d()Lcom/ironsource/af;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/M3;->a()Lcom/ironsource/mediationsdk/adquality/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/mediationsdk/adquality/a;->c()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final n()Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/se;->g()Lcom/ironsource/Be;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/Be;->a()Lcom/ironsource/N3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/N3;->b()Lcom/ironsource/B1;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/B1;->e()Z

    move-result v0

    return v0
.end method
