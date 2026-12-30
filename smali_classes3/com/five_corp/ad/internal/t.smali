.class public final Lcom/five_corp/ad/internal/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/five_corp/ad/internal/base_url/a;

.field public final b:Lcom/five_corp/ad/internal/w;

.field public final c:Lcom/five_corp/ad/FiveAdConfig;

.field public final d:Lcom/five_corp/ad/internal/y;

.field public final e:Lcom/five_corp/ad/internal/context/n;

.field public final f:Lcom/five_corp/ad/internal/tracking_data/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/five_corp/ad/internal/t;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/five_corp/ad/internal/hub/global/b;Lcom/five_corp/ad/internal/w;Lcom/five_corp/ad/FiveAdConfig;Lcom/five_corp/ad/a;Lcom/five_corp/ad/internal/y;Lcom/five_corp/ad/internal/time/a;Lcom/five_corp/ad/internal/context/n;Lcom/five_corp/ad/internal/tracking_data/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p6, Lcom/five_corp/ad/internal/base_url/a;

    invoke-direct {p6, p1, p4}, Lcom/five_corp/ad/internal/base_url/a;-><init>(Lcom/five_corp/ad/internal/hub/global/b;Lcom/five_corp/ad/a;)V

    iput-object p6, p0, Lcom/five_corp/ad/internal/t;->a:Lcom/five_corp/ad/internal/base_url/a;

    iput-object p2, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iput-object p3, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iput-object p5, p0, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    iput-object p7, p0, Lcom/five_corp/ad/internal/t;->e:Lcom/five_corp/ad/internal/context/n;

    iput-object p8, p0, Lcom/five_corp/ad/internal/t;->f:Lcom/five_corp/ad/internal/tracking_data/b;

    return-void
.end method

.method public static a(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;
    .locals 1

    .line 3
    invoke-virtual {p0, p1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, v0, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/util/List;)Lorg/json/JSONArray;
    .locals 6

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/five_corp/ad/internal/beacon/j;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, v1, Lcom/five_corp/ad/internal/beacon/j;->a:Ljava/lang/String;

    const-string v4, "cls"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v1, Lcom/five_corp/ad/internal/beacon/j;->b:Lcom/five_corp/ad/internal/beacon/i;

    .line 36
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    iget v4, v1, Lcom/five_corp/ad/internal/beacon/i;->a:I

    const-string v5, "x"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v4, v1, Lcom/five_corp/ad/internal/beacon/i;->b:I

    const-string v5, "y"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v4, v1, Lcom/five_corp/ad/internal/beacon/i;->c:I

    const-string v5, "w"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v1, v1, Lcom/five_corp/ad/internal/beacon/i;->d:I

    const-string v4, "h"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 37
    const-string v1, "pos"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public final a(Lcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/tracking_data/a;Lcom/five_corp/ad/internal/soundstate/d;)Lcom/five_corp/ad/internal/util/b;
    .locals 6

    iget-object v0, p0, Lcom/five_corp/ad/internal/t;->e:Lcom/five_corp/ad/internal/context/n;

    .line 25
    iget-object v0, v0, Lcom/five_corp/ad/internal/context/n;->a:Lcom/five_corp/ad/internal/system/e;

    .line 26
    invoke-virtual {v0}, Lcom/five_corp/ad/internal/system/e;->a()Z

    move-result v0

    const/4 v1, 0x0

    .line 27
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "dt"

    const-string v4, "Android"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "sv"

    const v4, 0x135269f

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "ssv"

    const-string v4, "3.1.1"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "dv"

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "pv"

    iget-object v4, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v4, v4, Lcom/five_corp/ad/internal/w;->d:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "s"

    iget-object v4, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v4, v4, Lcom/five_corp/ad/internal/w;->c:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "i"

    iget-object v4, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-object v4, v4, Lcom/five_corp/ad/FiveAdConfig;->appId:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "hw"

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "cr"

    iget-object v4, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v4, v4, Lcom/five_corp/ad/internal/w;->b:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "l"

    .line 28
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v4

    .line 29
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    invoke-virtual {v3}, Lcom/five_corp/ad/internal/y;->b()Landroid/graphics/Rect;

    move-result-object v3

    const-string v4, "sw"

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "sh"

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v3, "sui"

    iget-object v4, p0, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    .line 30
    iget-object v4, v4, Lcom/five_corp/ad/internal/y;->b:Ljava/lang/String;

    .line 31
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-boolean v3, v3, Lcom/five_corp/ad/FiveAdConfig;->isTest:Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "1"

    if-eqz v3, :cond_0

    :try_start_1
    const-string v3, "test"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-object v3, p2, Lcom/five_corp/ad/internal/tracking_data/a;->a:Ljava/lang/String;

    if-eqz v3, :cond_1

    const-string v5, "ty"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    const-string v3, "nt"

    iget-boolean p2, p2, Lcom/five_corp/ad/internal/tracking_data/a;->b:Z

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    const-string v4, "0"

    :goto_0
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "ncd"

    iget-object v3, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {v3}, Lcom/five_corp/ad/FiveAdConfig;->getNeedChildDirectedTreatment()Lcom/five_corp/ad/NeedChildDirectedTreatment;

    move-result-object v3

    iget v3, v3, Lcom/five_corp/ad/NeedChildDirectedTreatment;->value:I

    invoke-virtual {v2, p2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "maar"

    iget-object v3, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {v3}, Lcom/five_corp/ad/FiveAdConfig;->getFiveAdAgeRating()Lcom/five_corp/ad/FiveAdAgeRating;

    move-result-object v3

    iget v3, v3, Lcom/five_corp/ad/FiveAdAgeRating;->value:I

    invoke-virtual {v2, p2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "sl"

    iget-object v3, p1, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    invoke-virtual {v2, p2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "ld"

    iget-object p1, p1, Lcom/five_corp/ad/internal/context/g;->a:Ljava/lang/String;

    invoke-virtual {v2, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "ssm"

    iget p2, p3, Lcom/five_corp/ad/internal/soundstate/d;->a:I

    invoke-static {p2}, Lcom/five_corp/ad/e;->a(I)I

    move-result p2

    invoke-virtual {v2, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p1, "nexp"

    invoke-virtual {v2, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    const/4 p3, 0x2

    invoke-static {p1, p3}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/String;-><init>([B)V

    const-string p1, "v1:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 32
    new-instance p2, Lcom/five_corp/ad/internal/util/b;

    const/4 p3, 0x1

    invoke-direct {p2, p3, v1, p1}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    return-object p2

    :catch_0
    move-exception p1

    .line 33
    new-instance p2, Lcom/five_corp/ad/internal/l;

    sget-object p3, Lcom/five_corp/ad/internal/m;->K5:Lcom/five_corp/ad/internal/m;

    .line 34
    invoke-direct {p2, p3, v1, p1}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 35
    new-instance p1, Lcom/five_corp/ad/internal/util/b;

    const/4 p3, 0x0

    invoke-direct {p1, p3, p2, v1}, Lcom/five_corp/ad/internal/util/b;-><init>(ZLcom/five_corp/ad/internal/l;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final a(Lcom/five_corp/ad/internal/beacon/a;)Ljava/lang/String;
    .locals 12

    iget-object v0, p1, Lcom/five_corp/ad/internal/beacon/a;->c:Lcom/five_corp/ad/internal/ad/a;

    iget-wide v1, p1, Lcom/five_corp/ad/internal/beacon/a;->i:J

    iget-object v3, p1, Lcom/five_corp/ad/internal/beacon/a;->a:Lcom/five_corp/ad/internal/context/g;

    iget-object v4, v3, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    iget v5, p1, Lcom/five_corp/ad/internal/beacon/a;->e:I

    iget-object v6, p1, Lcom/five_corp/ad/internal/beacon/a;->k:Lcom/five_corp/ad/internal/ad/beacon/a;

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iget-object v8, p1, Lcom/five_corp/ad/internal/beacon/a;->d:Lcom/five_corp/ad/internal/tracking_data/a;

    invoke-virtual {p0, v7, v8}, Lcom/five_corp/ad/internal/t;->a(Ljava/util/HashMap;Lcom/five_corp/ad/internal/tracking_data/a;)V

    iget-object v8, v3, Lcom/five_corp/ad/internal/context/g;->a:Ljava/lang/String;

    const-string v9, "ld"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v3, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    const-string v8, "sl"

    invoke-virtual {v7, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p1, Lcom/five_corp/ad/internal/beacon/a;->b:Lcom/five_corp/ad/internal/context/f;

    sget-object v8, Lcom/five_corp/ad/internal/context/f;->d:Lcom/five_corp/ad/internal/context/f;

    const-string v9, "1"

    if-ne v3, v8, :cond_0

    const-string v3, "isnt"

    invoke-virtual {v7, v3, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-object v3, v0, Lcom/five_corp/ad/internal/ad/a;->b:Ljava/lang/String;

    const-string v8, "t"

    invoke-virtual {v7, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v0, Lcom/five_corp/ad/internal/ad/a;->c:Ljava/lang/Long;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "at"

    invoke-virtual {v7, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p1, Lcom/five_corp/ad/internal/beacon/a;->f:Lcom/five_corp/ad/internal/soundstate/a;

    invoke-virtual {v3}, Lcom/five_corp/ad/internal/soundstate/a;->a()Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, v9

    goto :goto_0

    :cond_1
    const-string v3, "0"

    :goto_0
    const-string v8, "ss"

    invoke-virtual {v7, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v10, p1, Lcom/five_corp/ad/internal/beacon/a;->h:J

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    const-string v8, "pt"

    invoke-virtual {v7, v8, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "it"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/five_corp/ad/internal/ad/a;->a:Lcom/five_corp/ad/CreativeType;

    iget v1, v1, Lcom/five_corp/ad/CreativeType;->value:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ct"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v5}, Lcom/five_corp/ad/internal/ad/beacon/b;->a(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "tp"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p1, Lcom/five_corp/ad/internal/beacon/a;->g:Lcom/five_corp/ad/internal/beacon/f;

    iget v1, v1, Lcom/five_corp/ad/internal/beacon/f;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "spt"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0, v4}, Lcom/five_corp/ad/internal/ad/a;->a(Lcom/five_corp/ad/internal/ad/a;Ljava/lang/String;)Lcom/five_corp/ad/internal/ad/format_config/a;

    move-result-object v1

    if-eqz v1, :cond_2

    iget v1, v1, Lcom/five_corp/ad/internal/ad/format_config/a;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "sti"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-wide v1, p1, Lcom/five_corp/ad/internal/beacon/a;->j:D

    const-wide/16 v3, 0x0

    cmpl-double v3, v1, v3

    const-string v4, "%.3f"

    if-ltz v3, :cond_3

    .line 4
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 5
    const-string v2, "mvar"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object v1, v0, Lcom/five_corp/ad/internal/ad/a;->A:Ljava/lang/String;

    if-eqz v1, :cond_4

    const-string v2, "ext"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    if-eqz v6, :cond_5

    iget v1, v6, Lcom/five_corp/ad/internal/ad/beacon/a;->a:I

    invoke-static {v1}, Lcom/five_corp/ad/internal/ad/beacon/c;->a(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "clkt"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, v6, Lcom/five_corp/ad/internal/ad/beacon/a;->b:I

    invoke-static {v1}, Lcom/five_corp/ad/internal/ad/beacon/h;->a(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vims"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v1, v6, Lcom/five_corp/ad/internal/ad/beacon/a;->c:J

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "tms"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, v6, Lcom/five_corp/ad/internal/ad/beacon/a;->a:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    iget-object v1, v6, Lcom/five_corp/ad/internal/ad/beacon/a;->d:Lcom/five_corp/ad/internal/ad/beacon/j;

    iget-wide v1, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->c:D

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ar"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v6, Lcom/five_corp/ad/internal/ad/beacon/a;->d:Lcom/five_corp/ad/internal/ad/beacon/j;

    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->b:Lcom/five_corp/ad/internal/ad/beacon/i;

    iget v1, v1, Lcom/five_corp/ad/internal/ad/beacon/i;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vct"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v6, Lcom/five_corp/ad/internal/ad/beacon/a;->d:Lcom/five_corp/ad/internal/ad/beacon/j;

    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->a:Lcom/five_corp/ad/internal/ad/beacon/k;

    iget v1, v1, Lcom/five_corp/ad/internal/ad/beacon/k;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vty"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object v1, v0, Lcom/five_corp/ad/internal/ad/a;->a:Lcom/five_corp/ad/CreativeType;

    sget-object v2, Lcom/five_corp/ad/CreativeType;->MOVIE:Lcom/five_corp/ad/CreativeType;

    if-ne v1, v2, :cond_6

    iget-object v1, v0, Lcom/five_corp/ad/internal/ad/a;->v:Lcom/five_corp/ad/internal/ad/beacon/j;

    iget-wide v1, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->c:D

    .line 6
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 7
    const-string v2, "vsar"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/five_corp/ad/internal/ad/a;->v:Lcom/five_corp/ad/internal/ad/beacon/j;

    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->b:Lcom/five_corp/ad/internal/ad/beacon/i;

    iget v1, v1, Lcom/five_corp/ad/internal/ad/beacon/i;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vvct"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lcom/five_corp/ad/internal/ad/a;->v:Lcom/five_corp/ad/internal/ad/beacon/j;

    iget-object v1, v1, Lcom/five_corp/ad/internal/ad/beacon/j;->a:Lcom/five_corp/ad/internal/ad/beacon/k;

    iget v1, v1, Lcom/five_corp/ad/internal/ad/beacon/k;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vvty"

    invoke-virtual {v7, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    const/4 v1, 0x3

    const-string v2, "bc"

    if-ne v5, v1, :cond_7

    invoke-virtual {v7, v2, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    iget-object p1, p1, Lcom/five_corp/ad/internal/beacon/a;->l:Ljava/util/HashMap;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v7, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 8
    :cond_8
    invoke-static {v5}, Lcom/five_corp/ad/e;->a(I)I

    move-result p1

    if-eqz p1, :cond_11

    const/16 v1, 0xd

    if-eq p1, v1, :cond_10

    const/4 p1, 0x0

    if-eqz v6, :cond_d

    .line 9
    iget-object v0, v0, Lcom/five_corp/ad/internal/ad/a;->y:Ljava/util/ArrayList;

    if-nez v0, :cond_9

    goto :goto_2

    :cond_9
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/five_corp/ad/internal/ad/beacon/f;

    iget-object v3, v1, Lcom/five_corp/ad/internal/ad/beacon/f;->b:Lcom/five_corp/ad/internal/ad/beacon/a;

    invoke-virtual {v6, v3}, Lcom/five_corp/ad/internal/ad/beacon/a;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_3

    :cond_b
    :goto_2
    move-object v1, p1

    :goto_3
    if-nez v1, :cond_c

    goto :goto_5

    .line 10
    :cond_c
    iget-object p1, v1, Lcom/five_corp/ad/internal/ad/beacon/f;->c:Ljava/util/ArrayList;

    goto :goto_5

    .line 11
    :cond_d
    iget-object v0, v0, Lcom/five_corp/ad/internal/ad/a;->y:Ljava/util/ArrayList;

    if-nez v0, :cond_e

    goto :goto_5

    .line 12
    :cond_e
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/five_corp/ad/internal/ad/beacon/f;

    iget v3, v1, Lcom/five_corp/ad/internal/ad/beacon/f;->a:I

    if-ne v3, v5, :cond_f

    iget-object p1, v1, Lcom/five_corp/ad/internal/ad/beacon/f;->c:Ljava/util/ArrayList;

    goto :goto_5

    .line 13
    :cond_10
    iget-object p1, v0, Lcom/five_corp/ad/internal/ad/a;->x:Lcom/five_corp/ad/internal/ad/beacon/f;

    goto :goto_4

    :cond_11
    iget-object p1, v0, Lcom/five_corp/ad/internal/ad/a;->w:Lcom/five_corp/ad/internal/ad/beacon/f;

    :goto_4
    iget-object p1, p1, Lcom/five_corp/ad/internal/ad/beacon/f;->c:Ljava/util/ArrayList;

    :cond_12
    :goto_5
    if-eqz p1, :cond_13

    .line 14
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/five_corp/ad/internal/ad/beacon/g;

    iget-object v1, v0, Lcom/five_corp/ad/internal/ad/beacon/g;->a:Ljava/lang/String;

    iget-object v0, v0, Lcom/five_corp/ad/internal/ad/beacon/g;->b:Ljava/lang/String;

    invoke-virtual {v7, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_13
    iget-object p1, p0, Lcom/five_corp/ad/internal/t;->a:Lcom/five_corp/ad/internal/base_url/a;

    .line 15
    iget-object v0, p1, Lcom/five_corp/ad/internal/base_url/a;->d:Lcom/five_corp/ad/a;

    .line 16
    iget-object p1, p1, Lcom/five_corp/ad/internal/base_url/a;->b:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/five_corp/ad/internal/base_url/a;->a(Lcom/five_corp/ad/a;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    .line 17
    invoke-static {p1, v2, v7}, Lcom/five_corp/ad/internal/t;->a(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(Lcom/five_corp/ad/internal/context/i;)Lorg/json/JSONObject;
    .locals 5

    iget-object v0, p0, Lcom/five_corp/ad/internal/t;->e:Lcom/five_corp/ad/internal/context/n;

    .line 18
    iget-object v0, v0, Lcom/five_corp/ad/internal/context/n;->a:Lcom/five_corp/ad/internal/system/e;

    .line 19
    invoke-virtual {v0}, Lcom/five_corp/ad/internal/system/e;->a()Z

    move-result v0

    .line 20
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ssv"

    const-string v3, "3.1.1"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v3, "hw"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v2, v2, Lcom/five_corp/ad/internal/w;->a:Ljava/lang/String;

    const-string v3, "make"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 21
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v2

    .line 22
    const-string v3, "l"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {v2}, Lcom/five_corp/ad/FiveAdConfig;->getNeedChildDirectedTreatment()Lcom/five_corp/ad/NeedChildDirectedTreatment;

    move-result-object v2

    iget v2, v2, Lcom/five_corp/ad/NeedChildDirectedTreatment;->value:I

    const-string v3, "ncd"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {v2}, Lcom/five_corp/ad/FiveAdConfig;->getFiveAdAgeRating()Lcom/five_corp/ad/FiveAdAgeRating;

    move-result-object v2

    iget v2, v2, Lcom/five_corp/ad/FiveAdAgeRating;->value:I

    const-string v3, "maar"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    invoke-virtual {v2}, Lcom/five_corp/ad/internal/y;->b()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    const-string v4, "sw"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    const-string v3, "sh"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v2, v2, Lcom/five_corp/ad/internal/w;->b:Ljava/lang/String;

    const-string v3, "cr"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "nexp"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v0, p1, Lcom/five_corp/ad/internal/context/i;->c:Lcom/five_corp/ad/internal/soundstate/a;

    iget v0, v0, Lcom/five_corp/ad/internal/soundstate/a;->b:I

    invoke-static {v0}, Lcom/five_corp/ad/e;->a(I)I

    move-result v0

    const-string v2, "ssa"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p1, Lcom/five_corp/ad/internal/context/i;->c:Lcom/five_corp/ad/internal/soundstate/a;

    iget-object v0, v0, Lcom/five_corp/ad/internal/soundstate/a;->d:Lcom/five_corp/ad/internal/soundstate/d;

    iget v0, v0, Lcom/five_corp/ad/internal/soundstate/d;->a:I

    invoke-static {v0}, Lcom/five_corp/ad/e;->a(I)I

    move-result v0

    const-string v2, "ssm"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p1, Lcom/five_corp/ad/internal/context/i;->a:Lcom/five_corp/ad/internal/context/f;

    iget v0, v0, Lcom/five_corp/ad/internal/context/f;->a:I

    const-string v2, "ifmt"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, p1, Lcom/five_corp/ad/internal/context/i;->b:Lcom/five_corp/ad/internal/context/s;

    iget-object v0, v0, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    iget-object v0, v0, Lcom/five_corp/ad/internal/context/g;->a:Ljava/lang/String;

    const-string v2, "ld"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    .line 23
    iget-object v0, v0, Lcom/five_corp/ad/internal/y;->b:Ljava/lang/String;

    .line 24
    const-string v2, "sui"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p1, Lcom/five_corp/ad/internal/context/i;->b:Lcom/five_corp/ad/internal/context/s;

    iget-object v0, v0, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    iget-object v0, v0, Lcom/five_corp/ad/internal/context/g;->c:Lcom/five_corp/ad/MediationInfo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/five_corp/ad/MediationInfo;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "mn"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lcom/five_corp/ad/MediationInfo;->getVersion()Ljava/lang/String;

    move-result-object v0

    const-string v2, "mv"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-wide v2, p1, Lcom/five_corp/ad/internal/context/i;->d:J

    const-string v0, "rt"

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, p1, Lcom/five_corp/ad/internal/context/i;->a:Lcom/five_corp/ad/internal/context/f;

    iget v0, v0, Lcom/five_corp/ad/internal/context/f;->b:I

    const-string v2, "af"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/five_corp/ad/internal/context/i;->a:Lcom/five_corp/ad/internal/context/f;

    sget-object v0, Lcom/five_corp/ad/internal/context/f;->d:Lcom/five_corp/ad/internal/context/f;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    const-string v0, "isnt"

    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    return-object v1
.end method

.method public final a(Ljava/util/HashMap;Lcom/five_corp/ad/internal/tracking_data/a;)V
    .locals 2

    const-string v0, "dt"

    const-string v1, "Android"

    invoke-virtual {p1, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v1, "dv"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x135269f

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sv"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v0, v0, Lcom/five_corp/ad/internal/w;->c:Ljava/lang/String;

    const-string v1, "s"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-object v0, v0, Lcom/five_corp/ad/FiveAdConfig;->appId:Ljava/lang/String;

    const-string v1, "i"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v0, v0, Lcom/five_corp/ad/internal/w;->d:Ljava/lang/String;

    const-string v1, "pv"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    .line 1
    iget-object v0, v0, Lcom/five_corp/ad/internal/y;->b:Ljava/lang/String;

    .line 2
    const-string v1, "sui"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p2, Lcom/five_corp/ad/internal/tracking_data/a;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "ty"

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-boolean p2, p2, Lcom/five_corp/ad/internal/tracking_data/a;->b:Z

    const-string v0, "1"

    if-eqz p2, :cond_1

    move-object p2, v0

    goto :goto_0

    :cond_1
    const-string p2, "0"

    :goto_0
    const-string v1, "nt"

    invoke-virtual {p1, v1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-boolean p2, p2, Lcom/five_corp/ad/FiveAdConfig;->isTest:Z

    if-eqz p2, :cond_2

    const-string p2, "test"

    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-object p2, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {p2}, Lcom/five_corp/ad/FiveAdConfig;->getNeedChildDirectedTreatment()Lcom/five_corp/ad/NeedChildDirectedTreatment;

    move-result-object p2

    iget p2, p2, Lcom/five_corp/ad/NeedChildDirectedTreatment;->value:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ncd"

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {p2}, Lcom/five_corp/ad/FiveAdConfig;->getFiveAdAgeRating()Lcom/five_corp/ad/FiveAdAgeRating;

    move-result-object p2

    iget p2, p2, Lcom/five_corp/ad/FiveAdAgeRating;->value:I

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "maar"

    invoke-virtual {p1, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final b(Lcom/five_corp/ad/internal/context/i;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v2, "dv"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, 0x135269f

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "sv"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v1, v1, Lcom/five_corp/ad/internal/w;->d:Ljava/lang/String;

    const-string v2, "pv"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v1, v1, Lcom/five_corp/ad/internal/w;->c:Ljava/lang/String;

    const-string v2, "s"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-object v1, v1, Lcom/five_corp/ad/FiveAdConfig;->appId:Ljava/lang/String;

    const-string v2, "i"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p1, Lcom/five_corp/ad/internal/context/i;->b:Lcom/five_corp/ad/internal/context/s;

    iget-object v1, v1, Lcom/five_corp/ad/internal/context/s;->a:Lcom/five_corp/ad/internal/context/g;

    iget-object v1, v1, Lcom/five_corp/ad/internal/context/g;->b:Ljava/lang/String;

    const-string v2, "sl"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "dt"

    const-string v2, "Android"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/five_corp/ad/internal/context/i;->b:Lcom/five_corp/ad/internal/context/s;

    iget-object p1, p1, Lcom/five_corp/ad/internal/context/s;->d:Lcom/five_corp/ad/internal/tracking_data/a;

    iget-boolean v1, p1, Lcom/five_corp/ad/internal/tracking_data/a;->b:Z

    const-string v2, "1"

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    const-string v1, "0"

    :goto_0
    const-string v3, "nt"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/five_corp/ad/internal/tracking_data/a;->a:Ljava/lang/String;

    if-eqz p1, :cond_1

    const-string v1, "ty"

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-object p1, p0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-boolean p1, p1, Lcom/five_corp/ad/FiveAdConfig;->isTest:Z

    if-eqz p1, :cond_2

    const-string p1, "test"

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    iget-object p1, p0, Lcom/five_corp/ad/internal/t;->a:Lcom/five_corp/ad/internal/base_url/a;

    .line 1
    iget-object v1, p1, Lcom/five_corp/ad/internal/base_url/a;->d:Lcom/five_corp/ad/a;

    .line 2
    iget-object p1, p1, Lcom/five_corp/ad/internal/base_url/a;->a:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/five_corp/ad/internal/base_url/a;->a(Lcom/five_corp/ad/a;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    .line 3
    const-string v1, "/v1/chk"

    invoke-static {p1, v1, v0}, Lcom/five_corp/ad/internal/t;->a(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
