.class public final Lcom/ironsource/Qb;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMetaDataManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MetaDataManager.kt\ncom/unity3d/mediation/internal/MetaDataManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,64:1\n1869#2,2:65\n*S KotlinDebug\n*F\n+ 1 MetaDataManager.kt\ncom/unity3d/mediation/internal/MetaDataManager\n*L\n35#1:65,2\n*E\n"
.end annotation


# instance fields
.field private final a:Lcom/ironsource/mediationsdk/c;

.field private final b:Lcom/ironsource/pa;

.field private final c:Lcom/ironsource/X9;

.field private final d:Lcom/ironsource/S6;

.field private final e:Lcom/ironsource/m4;


# direct methods
.method public constructor <init>()V
    .locals 8

    const/16 v6, 0x1f

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    .line 1
    invoke-direct/range {v0 .. v7}, Lcom/ironsource/Qb;-><init>(Lcom/ironsource/mediationsdk/c;Lcom/ironsource/pa;Lcom/ironsource/X9;Lcom/ironsource/S6;Lcom/ironsource/m4;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/mediationsdk/c;Lcom/ironsource/pa;Lcom/ironsource/X9;Lcom/ironsource/S6;Lcom/ironsource/m4;)V
    .locals 1

    const-string v0, "adapterRepository"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "publisherDataHolder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalDataWriter"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "googleWaterMarkDataWriter"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "crashReporter"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/ironsource/Qb;->a:Lcom/ironsource/mediationsdk/c;

    .line 4
    iput-object p2, p0, Lcom/ironsource/Qb;->b:Lcom/ironsource/pa;

    .line 6
    iput-object p3, p0, Lcom/ironsource/Qb;->c:Lcom/ironsource/X9;

    .line 8
    iput-object p4, p0, Lcom/ironsource/Qb;->d:Lcom/ironsource/S6;

    .line 10
    iput-object p5, p0, Lcom/ironsource/Qb;->e:Lcom/ironsource/m4;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ironsource/mediationsdk/c;Lcom/ironsource/pa;Lcom/ironsource/X9;Lcom/ironsource/S6;Lcom/ironsource/m4;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    .line 11
    invoke-static {}, Lcom/ironsource/mediationsdk/c;->d()Lcom/ironsource/mediationsdk/c;

    move-result-object p1

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    .line 13
    invoke-static {}, Lcom/ironsource/pa;->b()Lcom/ironsource/pa;

    move-result-object p2

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    .line 15
    new-instance p3, Lcom/ironsource/X9;

    invoke-direct {p3}, Lcom/ironsource/X9;-><init>()V

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    .line 17
    new-instance p4, Lcom/ironsource/S6;

    invoke-direct {p4, v0}, Lcom/ironsource/S6;-><init>(Lcom/ironsource/X9;)V

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    .line 18
    invoke-static {}, Lcom/ironsource/m4;->d()Lcom/ironsource/m4;

    move-result-object p5

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    .line 19
    invoke-direct/range {p2 .. p7}, Lcom/ironsource/Qb;-><init>(Lcom/ironsource/mediationsdk/c;Lcom/ironsource/pa;Lcom/ironsource/X9;Lcom/ironsource/S6;Lcom/ironsource/m4;)V

    return-void
.end method

.method private final a()V
    .locals 4

    .line 7
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/ironsource/Qb;->a:Lcom/ironsource/mediationsdk/c;

    invoke-virtual {v1}, Lcom/ironsource/mediationsdk/c;->f()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 8
    iget-object v1, p0, Lcom/ironsource/Qb;->b:Lcom/ironsource/pa;

    invoke-virtual {v1}, Lcom/ironsource/pa;->c()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 9
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 10
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 11
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 13
    :cond_0
    iget-object v0, p0, Lcom/ironsource/Qb;->d:Lcom/ironsource/S6;

    invoke-virtual {v0, v1}, Lcom/ironsource/S6;->a(Lorg/json/JSONObject;)V

    .line 14
    iget-object v0, p0, Lcom/ironsource/Qb;->c:Lcom/ironsource/X9;

    invoke-virtual {v0, v1}, Lcom/ironsource/X9;->a(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 16
    iget-object v1, p0, Lcom/ironsource/Qb;->e:Lcom/ironsource/m4;

    invoke-virtual {v1, v0}, Lcom/ironsource/m4;->a(Ljava/lang/Throwable;)V

    .line 17
    sget-object v1, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "got the following error "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/ironsource/mediationsdk/logger/IronLog;->error(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private final a(Ljava/lang/String;Z)V
    .locals 1

    .line 2
    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 3
    invoke-static {p1}, Lcom/ironsource/mediationsdk/metadata/MetaDataUtils;->isMediationOnlyKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4
    iget-object v0, p0, Lcom/ironsource/Qb;->b:Lcom/ironsource/pa;

    invoke-virtual {v0, p1, p2}, Lcom/ironsource/pa;->a(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/ironsource/Qb;->a:Lcom/ironsource/mediationsdk/c;

    invoke-virtual {v0, p1, p2}, Lcom/ironsource/mediationsdk/c;->c(Ljava/lang/String;Ljava/util/List;)V

    :goto_0
    return-void
.end method

.method private final a(Ljava/util/List;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 18
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 19
    invoke-direct {p0, v0, p2}, Lcom/ironsource/Qb;->a(Ljava/lang/String;Z)V

    goto :goto_0

    .line 20
    :cond_0
    invoke-direct {p0}, Lcom/ironsource/Qb;->a()V

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 1

    .line 1
    const-string v0, "do_not_sell"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/ironsource/Qb;->a(Ljava/util/List;Z)V

    return-void
.end method

.method public final b(Z)V
    .locals 2

    .line 1
    sget-object v0, Lcom/ironsource/mediationsdk/metadata/a;->g:Ljava/util/List;

    const-string v1, "META_DATA_COPPA_FLAGS"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, p1}, Lcom/ironsource/Qb;->a(Ljava/util/List;Z)V

    return-void
.end method
