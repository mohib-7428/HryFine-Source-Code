.class public final Lcom/ironsource/db;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLevelPlayInitConfigBuilder2.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LevelPlayInitConfigBuilder2.kt\ncom/unity3d/sdk/internal/init/response2/builder/LevelPlayInitConfigBuilder2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,183:1\n1#2:184\n216#3,2:185\n*S KotlinDebug\n*F\n+ 1 LevelPlayInitConfigBuilder2.kt\ncom/unity3d/sdk/internal/init/response2/builder/LevelPlayInitConfigBuilder2\n*L\n106#1:185,2\n*E\n"
.end annotation


# instance fields
.field private final a:Lcom/ironsource/Xe;


# direct methods
.method public constructor <init>(Lcom/ironsource/Xe;)V
    .locals 1

    const-string v0, "response"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/db;->a:Lcom/ironsource/Xe;

    return-void
.end method

.method private final a(Lcom/ironsource/s9;Ljava/util/Map;)Lcom/ironsource/Fd;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/s9;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;)",
            "Lcom/ironsource/Fd;"
        }
    .end annotation

    .line 151
    invoke-direct {p0, p1, p2}, Lcom/ironsource/db;->b(Lcom/ironsource/s9;Ljava/util/Map;)Lcom/ironsource/s9;

    move-result-object p2

    .line 154
    invoke-virtual {p1}, Lcom/ironsource/s9;->k()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/ironsource/s9;->k()Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-direct {p0, v0, v2}, Lcom/ironsource/db;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 158
    invoke-virtual {p1}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/ironsource/s9$a;->h()Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    if-eqz p2, :cond_2

    .line 159
    invoke-virtual {p2}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/ironsource/s9$a;->h()Lorg/json/JSONObject;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object v3, v1

    .line 160
    :goto_2
    invoke-direct {p0, v2, v3, v0}, Lcom/ironsource/db;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    .line 166
    invoke-virtual {p1}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/ironsource/s9$a;->f()Lorg/json/JSONObject;

    move-result-object v3

    goto :goto_3

    :cond_3
    move-object v3, v1

    :goto_3
    if-eqz p2, :cond_4

    .line 167
    invoke-virtual {p2}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lcom/ironsource/s9$a;->f()Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_4

    :cond_4
    move-object v4, v1

    .line 168
    :goto_4
    invoke-direct {p0, v3, v4, v0}, Lcom/ironsource/db;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v3

    .line 174
    invoke-virtual {p1}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/ironsource/s9$a;->e()Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_5

    :cond_5
    move-object v4, v1

    :goto_5
    if-eqz p2, :cond_6

    .line 175
    invoke-virtual {p2}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Lcom/ironsource/s9$a;->e()Lorg/json/JSONObject;

    move-result-object v5

    goto :goto_6

    :cond_6
    move-object v5, v1

    .line 176
    :goto_6
    invoke-direct {p0, v4, v5, v0}, Lcom/ironsource/db;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    .line 182
    invoke-virtual {p1}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/ironsource/s9$a;->g()Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_7

    :cond_7
    move-object p1, v1

    :goto_7
    if-eqz p2, :cond_8

    .line 183
    invoke-virtual {p2}, Lcom/ironsource/s9;->i()Lcom/ironsource/s9$a;

    move-result-object p2

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Lcom/ironsource/s9$a;->g()Lorg/json/JSONObject;

    move-result-object v1

    .line 184
    :cond_8
    invoke-direct {p0, p1, v1, v0}, Lcom/ironsource/db;->a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 189
    new-instance p2, Lcom/ironsource/Fd;

    invoke-direct {p2, v2, v3, v4, p1}, Lcom/ironsource/Fd;-><init>(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-object p2
.end method

.method private final a(Lcom/ironsource/O3$a$c;Ljava/util/Map;)Lcom/ironsource/h6;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/O3$a$c;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Lcom/ironsource/h6;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/ironsource/db;->a:Lcom/ironsource/Xe;

    invoke-virtual {v0}, Lcom/ironsource/Xe;->d()Lcom/ironsource/O3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/O3;->g()Lcom/ironsource/O3$c;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/O3$c;->k()Lcom/ironsource/O3$c$a;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez p2, :cond_1

    .line 34
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    :cond_1
    move-object v3, p2

    .line 35
    invoke-virtual {p1}, Lcom/ironsource/O3$a$c;->A()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_1

    :cond_2
    const/4 p2, 0x2

    :goto_1
    move v4, p2

    .line 37
    invoke-virtual {p1}, Lcom/ironsource/O3$a$c;->s()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    const/4 v2, 0x1

    if-ne p2, v2, :cond_3

    move v5, v2

    goto :goto_2

    :cond_3
    const/4 p2, 0x0

    move v5, p2

    .line 40
    :goto_2
    invoke-virtual {p1}, Lcom/ironsource/O3$a$c;->v()Ljava/lang/Long;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_3

    :cond_4
    const-wide/16 v6, 0xbb8

    .line 42
    :goto_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v8

    if-eqz v0, :cond_5

    .line 43
    invoke-virtual {v0}, Lcom/ironsource/O3$c$a;->y()Lcom/ironsource/O3$c$a$a;

    move-result-object v1

    :cond_5
    invoke-direct {p0, v0, v1}, Lcom/ironsource/db;->a(Lcom/ironsource/O3$c$a;Lcom/ironsource/O3$c$a$a;)Lcom/ironsource/p;

    move-result-object v9

    .line 45
    invoke-virtual {p1}, Lcom/ironsource/O3$a$c;->r()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_4

    :cond_6
    const/16 p2, 0x3c

    :goto_4
    move v10, p2

    .line 48
    invoke-virtual {p1}, Lcom/ironsource/O3$a$c;->y()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_5

    :cond_7
    const/4 p1, -0x1

    :goto_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 49
    new-instance p1, Lcom/ironsource/h6;

    move-object v2, p1

    invoke-direct/range {v2 .. v11}, Lcom/ironsource/h6;-><init>(Ljava/util/Map;IZJLjava/util/List;Lcom/ironsource/p;ILjava/lang/Integer;)V

    return-object p1
.end method

.method private final a(Lcom/ironsource/O3$a$g;Ljava/util/Map;)Lcom/ironsource/h6;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/O3$a$g;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Lcom/ironsource/h6;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/ironsource/db;->a:Lcom/ironsource/Xe;

    invoke-virtual {v0}, Lcom/ironsource/Xe;->d()Lcom/ironsource/O3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/O3;->g()Lcom/ironsource/O3$c;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/O3$c;->k()Lcom/ironsource/O3$c$a;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez p2, :cond_1

    .line 16
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    :cond_1
    move-object v3, p2

    .line 17
    invoke-virtual {p1}, Lcom/ironsource/O3$a$g;->A()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_1

    :cond_2
    const/4 p2, 0x2

    :goto_1
    move v4, p2

    .line 19
    invoke-virtual {p1}, Lcom/ironsource/O3$a$g;->s()Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x1

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    if-ne p2, v2, :cond_3

    goto :goto_2

    :cond_3
    const/4 p2, 0x0

    move v5, p2

    goto :goto_3

    :cond_4
    :goto_2
    move v5, v2

    .line 21
    :goto_3
    invoke-virtual {p1}, Lcom/ironsource/O3$a$g;->v()Ljava/lang/Long;

    move-result-object p2

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_4

    :cond_5
    const-wide/16 v6, 0xbb8

    .line 23
    :goto_4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v8

    if-eqz v0, :cond_6

    .line 24
    invoke-virtual {v0}, Lcom/ironsource/O3$c$a;->A()Lcom/ironsource/O3$c$a$a;

    move-result-object v1

    :cond_6
    invoke-direct {p0, v0, v1}, Lcom/ironsource/db;->a(Lcom/ironsource/O3$c$a;Lcom/ironsource/O3$c$a$a;)Lcom/ironsource/p;

    move-result-object v9

    .line 26
    invoke-virtual {p1}, Lcom/ironsource/O3$a$g;->r()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_5

    :cond_7
    const/16 p2, 0x3c

    :goto_5
    move v10, p2

    .line 29
    invoke-virtual {p1}, Lcom/ironsource/O3$a$g;->x()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_6

    :cond_8
    const/4 p1, -0x1

    :goto_6
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 30
    new-instance p1, Lcom/ironsource/h6;

    move-object v2, p1

    invoke-direct/range {v2 .. v11}, Lcom/ironsource/h6;-><init>(Ljava/util/Map;IZJLjava/util/List;Lcom/ironsource/p;ILjava/lang/Integer;)V

    return-object p1
.end method

.method private final a(Lcom/ironsource/O3$c$a;Lcom/ironsource/O3$c$a$a;)Lcom/ironsource/p;
    .locals 15

    .line 50
    new-instance v13, Lcom/ironsource/p;

    const-string v0, ""

    if-eqz p1, :cond_0

    .line 51
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->o()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    :cond_0
    move-object v1, v0

    :cond_1
    if-eqz p1, :cond_2

    .line 52
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->s()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    :cond_2
    move-object v2, v0

    :cond_3
    if-eqz p1, :cond_4

    .line 53
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->x()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_5

    :cond_4
    move-object v3, v0

    :cond_5
    const/4 v0, 0x2

    if-eqz p1, :cond_6

    .line 54
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->r()Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_0

    :cond_6
    move v4, v0

    :goto_0
    if-eqz p1, :cond_7

    .line 55
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->q()Ljava/lang/Long;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_1

    :cond_7
    const-wide/16 v5, 0x2710

    :goto_1
    if-eqz p1, :cond_8

    .line 57
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->p()Ljava/lang/Integer;

    move-result-object v7

    if-eqz v7, :cond_8

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_2

    :cond_8
    const/16 v7, 0xf

    :goto_2
    const/4 v8, 0x0

    if-eqz p1, :cond_9

    .line 59
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->u()Ljava/lang/Boolean;

    move-result-object v9

    if-eqz v9, :cond_9

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    goto :goto_3

    :cond_9
    move v9, v8

    :goto_3
    if-eqz p1, :cond_a

    .line 61
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->v()Ljava/lang/Boolean;

    move-result-object v10

    if-eqz v10, :cond_a

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    :cond_a
    move v10, v8

    if-eqz p1, :cond_b

    .line 63
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->w()Ljava/lang/Integer;

    move-result-object v8

    if-eqz v8, :cond_b

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_b
    move v11, v0

    const/4 v0, 0x1

    if-eqz p1, :cond_c

    .line 64
    invoke-virtual/range {p1 .. p1}, Lcom/ironsource/O3$c$a;->B()Ljava/lang/Boolean;

    move-result-object v8

    if-eqz v8, :cond_c

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    move v12, v8

    goto :goto_4

    :cond_c
    move v12, v0

    :goto_4
    if-eqz p2, :cond_d

    .line 66
    invoke-virtual/range {p2 .. p2}, Lcom/ironsource/O3$c$a$a;->l()Ljava/lang/Boolean;

    move-result-object v8

    if-eqz v8, :cond_d

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    :cond_d
    move v14, v0

    move-object v0, v13

    move v8, v9

    move v9, v10

    move v10, v11

    move v11, v12

    move v12, v14

    .line 67
    invoke-direct/range {v0 .. v12}, Lcom/ironsource/p;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJIZZIZZ)V

    return-object v13
.end method

.method private final a(Ljava/util/Map;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/Fd;",
            ">;"
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 149
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ironsource/s9;

    .line 150
    invoke-direct {p0, v2, p1}, Lcom/ironsource/db;->a(Lcom/ironsource/s9;Ljava/util/Map;)Lcom/ironsource/Fd;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private final a(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 1

    .line 190
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 191
    invoke-static {v0, p1}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 192
    invoke-static {v0, p2}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private final a(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 1

    .line 193
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 194
    invoke-static {v0, p1}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 195
    invoke-static {v0, p2}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 196
    invoke-static {v0, p3}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Lorg/json/JSONObject;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    return-object v0
.end method

.method private final b(Lcom/ironsource/s9;Ljava/util/Map;)Lcom/ironsource/s9;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/s9;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/s9;",
            ">;)",
            "Lcom/ironsource/s9;"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/s9;->l()Ljava/lang/Boolean;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2
    invoke-virtual {p1}, Lcom/ironsource/s9;->m()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p1}, Lcom/ironsource/s9;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/ironsource/s9;->j()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 4
    invoke-virtual {p1}, Lcom/ironsource/s9;->m()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/s9;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method


# virtual methods
.method public final a()Lcom/ironsource/cb;
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/ironsource/db;->a:Lcom/ironsource/Xe;

    invoke-virtual {v0}, Lcom/ironsource/Xe;->d()Lcom/ironsource/O3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/O3;->e()Lcom/ironsource/O3$a;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0}, Lcom/ironsource/O3$a;->h()Lcom/ironsource/O3$a$g;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v3, p0, Lcom/ironsource/db;->a:Lcom/ironsource/Xe;

    invoke-virtual {v3}, Lcom/ironsource/Xe;->e()Lcom/ironsource/Kd;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ironsource/Kd;->h()Ljava/util/Map;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/ironsource/db;->a(Lcom/ironsource/O3$a$g;Ljava/util/Map;)Lcom/ironsource/h6;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 7
    invoke-virtual {v0}, Lcom/ironsource/O3$a;->f()Lcom/ironsource/O3$a$c;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 8
    iget-object v3, p0, Lcom/ironsource/db;->a:Lcom/ironsource/Xe;

    invoke-virtual {v3}, Lcom/ironsource/Xe;->e()Lcom/ironsource/Kd;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ironsource/Kd;->f()Ljava/util/Map;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/ironsource/db;->a(Lcom/ironsource/O3$a$c;Ljava/util/Map;)Lcom/ironsource/h6;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 11
    :goto_1
    iget-object v3, p0, Lcom/ironsource/db;->a:Lcom/ironsource/Xe;

    invoke-virtual {v3}, Lcom/ironsource/Xe;->f()Ljava/util/Map;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/ironsource/db;->a(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    .line 12
    new-instance v4, Lcom/ironsource/cb;

    invoke-direct {v4, v2, v0, v1, v3}, Lcom/ironsource/cb;-><init>(Lcom/ironsource/h6;Lcom/ironsource/h6;Lcom/ironsource/A2;Ljava/util/Map;)V

    return-object v4
.end method
