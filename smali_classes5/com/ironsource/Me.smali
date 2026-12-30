.class public final Lcom/ironsource/Me;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/ironsource/Te;

.field private final b:Lcom/ironsource/y1;

.field private final c:Lcom/ironsource/J9;

.field private final d:Lcom/ironsource/me;

.field private final e:Lcom/ironsource/X9;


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
    invoke-direct/range {v0 .. v7}, Lcom/ironsource/Me;-><init>(Lcom/ironsource/Te;Lcom/ironsource/y1;Lcom/ironsource/J9;Lcom/ironsource/me;Lcom/ironsource/X9;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/Te;Lcom/ironsource/y1;Lcom/ironsource/J9;Lcom/ironsource/me;Lcom/ironsource/X9;)V
    .locals 1

    const-string/jumbo v0, "sharedPreferences"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appEventsManager"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "interstitialEventsManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rewardedVideoEventsManager"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalDataWriter"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/ironsource/Me;->a:Lcom/ironsource/Te;

    .line 4
    iput-object p2, p0, Lcom/ironsource/Me;->b:Lcom/ironsource/y1;

    .line 6
    iput-object p3, p0, Lcom/ironsource/Me;->c:Lcom/ironsource/J9;

    .line 8
    iput-object p4, p0, Lcom/ironsource/Me;->d:Lcom/ironsource/me;

    .line 10
    iput-object p5, p0, Lcom/ironsource/Me;->e:Lcom/ironsource/X9;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ironsource/Te;Lcom/ironsource/y1;Lcom/ironsource/J9;Lcom/ironsource/me;Lcom/ironsource/X9;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    .line 11
    new-instance p1, Lcom/ironsource/Se;

    invoke-direct {p1}, Lcom/ironsource/Se;-><init>()V

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    .line 13
    sget-object p2, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {p2}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object p2

    invoke-interface {p2}, Lcom/ironsource/H7;->q()Lcom/ironsource/y1;

    move-result-object p2

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    .line 15
    invoke-static {}, Lcom/ironsource/J9;->i()Lcom/ironsource/J9;

    move-result-object p3

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    .line 17
    invoke-static {}, Lcom/ironsource/me;->i()Lcom/ironsource/me;

    move-result-object p4

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    .line 19
    new-instance p5, Lcom/ironsource/X9;

    invoke-direct {p5}, Lcom/ironsource/X9;-><init>()V

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    .line 20
    invoke-direct/range {p2 .. p7}, Lcom/ironsource/Me;-><init>(Lcom/ironsource/Te;Lcom/ironsource/y1;Lcom/ironsource/J9;Lcom/ironsource/me;Lcom/ironsource/X9;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/ironsource/Xe;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "serverResponse"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p2}, Lcom/ironsource/Xe;->d()Lcom/ironsource/O3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/O3;->g()Lcom/ironsource/O3$c;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/O3$c;->t()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 2
    :goto_0
    iget-object v1, p0, Lcom/ironsource/Me;->a:Lcom/ironsource/Te;

    const-string/jumbo v2, "uuidEnabled"

    invoke-interface {v1, p1, v2, v0}, Lcom/ironsource/Te;->a(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 4
    invoke-virtual {p2}, Lcom/ironsource/Xe;->d()Lcom/ironsource/O3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/O3;->g()Lcom/ironsource/O3$c;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/ironsource/O3$c;->m()Lcom/ironsource/O3$c$c;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/ironsource/O3$c$c;->q()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 5
    iget-object v0, p0, Lcom/ironsource/Me;->b:Lcom/ironsource/y1;

    invoke-virtual {v0, p1}, Lcom/ironsource/k3;->a(Ljava/lang/String;)V

    .line 6
    iget-object v0, p0, Lcom/ironsource/Me;->c:Lcom/ironsource/J9;

    invoke-virtual {v0, p1}, Lcom/ironsource/k3;->a(Ljava/lang/String;)V

    .line 7
    iget-object v0, p0, Lcom/ironsource/Me;->d:Lcom/ironsource/me;

    invoke-virtual {v0, p1}, Lcom/ironsource/k3;->a(Ljava/lang/String;)V

    .line 10
    :cond_1
    invoke-virtual {p2}, Lcom/ironsource/Xe;->d()Lcom/ironsource/O3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/O3;->f()Lcom/ironsource/O3$b;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/ironsource/O3$b;->c()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 11
    iget-object v0, p0, Lcom/ironsource/Me;->e:Lcom/ironsource/X9;

    invoke-virtual {v0, p1}, Lcom/ironsource/X9;->b(Ljava/lang/String;)V

    .line 14
    :cond_2
    invoke-virtual {p2}, Lcom/ironsource/Xe;->d()Lcom/ironsource/O3;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/O3;->g()Lcom/ironsource/O3$c;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/ironsource/O3$c;->m()Lcom/ironsource/O3$c$c;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/ironsource/O3$c$c;->u()Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 15
    new-instance p2, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 17
    const-string p1, "events"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 18
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 19
    invoke-static {v0}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p1

    .line 20
    iget-object v0, p0, Lcom/ironsource/Me;->b:Lcom/ironsource/y1;

    invoke-virtual {v0, p1}, Lcom/ironsource/k3;->b(Ljava/util/Map;)V

    .line 21
    iget-object v0, p0, Lcom/ironsource/Me;->c:Lcom/ironsource/J9;

    invoke-virtual {v0, p1}, Lcom/ironsource/k3;->b(Ljava/util/Map;)V

    .line 22
    iget-object v0, p0, Lcom/ironsource/Me;->d:Lcom/ironsource/me;

    invoke-virtual {v0, p1}, Lcom/ironsource/k3;->b(Ljava/util/Map;)V

    .line 25
    :cond_3
    invoke-static {p2}, Lcom/ironsource/mediationsdk/utils/IronSourceUtils;->b(Lorg/json/JSONObject;)Ljava/util/Map;

    move-result-object p1

    .line 26
    iget-object p2, p0, Lcom/ironsource/Me;->b:Lcom/ironsource/y1;

    invoke-virtual {p2, p1}, Lcom/ironsource/k3;->a(Ljava/util/Map;)V

    .line 27
    iget-object p2, p0, Lcom/ironsource/Me;->c:Lcom/ironsource/J9;

    invoke-virtual {p2, p1}, Lcom/ironsource/k3;->a(Ljava/util/Map;)V

    .line 28
    iget-object p2, p0, Lcom/ironsource/Me;->d:Lcom/ironsource/me;

    invoke-virtual {p2, p1}, Lcom/ironsource/k3;->a(Ljava/util/Map;)V

    :cond_4
    return-void
.end method
