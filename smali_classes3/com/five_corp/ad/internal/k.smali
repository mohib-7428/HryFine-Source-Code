.class public final Lcom/five_corp/ad/internal/k;
.super Lcom/five_corp/ad/internal/bgtask/n;
.source "SourceFile"


# instance fields
.field public final c:Lcom/five_corp/ad/internal/context/d;

.field public final d:I

.field public final e:Lcom/five_corp/ad/internal/t;

.field public final f:Lcom/five_corp/ad/internal/http/d;

.field public final g:Lcom/five_corp/ad/internal/hub/global/b;

.field public final h:Ljava/util/ArrayList;

.field public i:Lcom/five_corp/ad/internal/g;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/context/d;Lcom/five_corp/ad/internal/t;Lcom/five_corp/ad/internal/http/d;Lcom/five_corp/ad/internal/hub/global/b;ILjava/util/ArrayList;Lcom/five_corp/ad/internal/j;)V
    .locals 0

    .line 1
    invoke-direct {p0, p7}, Lcom/five_corp/ad/internal/bgtask/n;-><init>(Lcom/five_corp/ad/internal/j;)V

    iput-object p1, p0, Lcom/five_corp/ad/internal/k;->c:Lcom/five_corp/ad/internal/context/d;

    iput-object p2, p0, Lcom/five_corp/ad/internal/k;->e:Lcom/five_corp/ad/internal/t;

    iput-object p3, p0, Lcom/five_corp/ad/internal/k;->f:Lcom/five_corp/ad/internal/http/d;

    iput-object p4, p0, Lcom/five_corp/ad/internal/k;->g:Lcom/five_corp/ad/internal/hub/global/b;

    iput p5, p0, Lcom/five_corp/ad/internal/k;->d:I

    iput-object p6, p0, Lcom/five_corp/ad/internal/k;->h:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final c()Z
    .locals 15

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/five_corp/ad/internal/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x5

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/five_corp/ad/ThirdPartyIdProvider;

    invoke-interface {v2}, Lcom/five_corp/ad/ThirdPartyIdProvider;->getProviderName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2}, Lcom/five_corp/ad/ThirdPartyIdProvider;->getUserInfo()Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static {v2}, Lcom/five_corp/ad/internal/util/a;->a(Lorg/json/JSONObject;)Lcom/five_corp/ad/internal/util/c;

    move-result-object v6

    .line 2
    iget-boolean v7, v6, Lcom/five_corp/ad/internal/util/b;->a:Z

    if-nez v7, :cond_0

    .line 3
    iget-object v2, p0, Lcom/five_corp/ad/internal/k;->g:Lcom/five_corp/ad/internal/hub/global/b;

    .line 4
    iget-object v5, v6, Lcom/five_corp/ad/internal/util/b;->b:Lcom/five_corp/ad/internal/l;

    .line 5
    invoke-virtual {v5}, Lcom/five_corp/ad/internal/l;->a()Ljava/lang/String;

    move-result-object v5

    .line 6
    new-instance v6, Lcom/five_corp/ad/internal/logger/b;

    invoke-direct {v6, v3, v4, v4, v5}, Lcom/five_corp/ad/internal/logger/b;-><init>(ILcom/five_corp/ad/internal/context/g;Lcom/five_corp/ad/internal/beacon/b;Ljava/lang/String;)V

    .line 7
    invoke-virtual {v2, v6}, Lcom/five_corp/ad/internal/hub/global/b;->a(Lcom/five_corp/ad/internal/logger/b;)V

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/five_corp/ad/internal/id_provider/a;

    invoke-direct {v3, v5, v2}, Lcom/five_corp/ad/internal/id_provider/a;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 8
    :cond_1
    iget-object v1, p0, Lcom/five_corp/ad/internal/k;->c:Lcom/five_corp/ad/internal/context/d;

    iget v2, p0, Lcom/five_corp/ad/internal/k;->d:I

    .line 9
    iget-object v1, v1, Lcom/five_corp/ad/internal/context/d;->d:Lcom/five_corp/ad/internal/soundstate/e;

    .line 10
    invoke-virtual {v1}, Lcom/five_corp/ad/internal/soundstate/e;->a()Lcom/five_corp/ad/internal/soundstate/d;

    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 12
    iget-object v1, p0, Lcom/five_corp/ad/internal/k;->e:Lcom/five_corp/ad/internal/t;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const-string v8, "dt"

    const-string v9, "Android"

    invoke-virtual {v7, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v8, 0x135269f

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "sv"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v1, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v8, v8, Lcom/five_corp/ad/internal/w;->c:Ljava/lang/String;

    const-string v9, "s"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v1, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-object v8, v8, Lcom/five_corp/ad/FiveAdConfig;->appId:Ljava/lang/String;

    const-string v9, "i"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v1, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v8, v8, Lcom/five_corp/ad/internal/w;->d:Ljava/lang/String;

    const-string v9, "pv"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v1, Lcom/five_corp/ad/internal/t;->f:Lcom/five_corp/ad/internal/tracking_data/b;

    invoke-virtual {v8}, Lcom/five_corp/ad/internal/tracking_data/b;->a()Lcom/five_corp/ad/internal/tracking_data/a;

    move-result-object v8

    iget-object v8, v8, Lcom/five_corp/ad/internal/tracking_data/a;->a:Ljava/lang/String;

    if-eqz v8, :cond_2

    const-string v9, "ty"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    sget-object v8, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v9, "dv"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v1, Lcom/five_corp/ad/internal/t;->a:Lcom/five_corp/ad/internal/base_url/a;

    .line 14
    iget-object v1, v1, Lcom/five_corp/ad/internal/base_url/a;->d:Lcom/five_corp/ad/a;

    .line 15
    const-string v8, "ad2.fivecdm.com"

    invoke-static {v1, v8}, Lcom/five_corp/ad/internal/base_url/a;->a(Lcom/five_corp/ad/a;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    .line 16
    const-string v8, "v1/ad"

    invoke-static {v1, v8, v7}, Lcom/five_corp/ad/internal/t;->a(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v10

    const/4 v1, 0x1

    const/4 v7, 0x0

    .line 17
    :try_start_0
    iget-object v8, p0, Lcom/five_corp/ad/internal/k;->e:Lcom/five_corp/ad/internal/t;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "ssv"

    const-string v12, "3.1.1"

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "tsv"

    iget-object v12, v8, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v12, v12, Lcom/five_corp/ad/internal/w;->e:Ljava/lang/Integer;

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v11, "rt"

    invoke-virtual {v9, v11, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "sui"

    iget-object v6, v8, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    .line 19
    iget-object v6, v6, Lcom/five_corp/ad/internal/y;->b:Ljava/lang/String;

    .line 20
    invoke-virtual {v9, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "arrs"

    const/4 v6, 0x4

    packed-switch v2, :pswitch_data_0

    throw v4

    :pswitch_0
    const/16 v2, 0x8

    goto :goto_1

    :pswitch_1
    const/4 v2, 0x7

    goto :goto_1

    :pswitch_2
    const/4 v2, 0x6

    goto :goto_1

    :pswitch_3
    move v2, v3

    goto :goto_1

    :pswitch_4
    move v2, v6

    goto :goto_1

    :pswitch_5
    move v2, v1

    :goto_1
    invoke-virtual {v9, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/five_corp/ad/internal/id_provider/a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v11, "n"

    iget-object v12, v5, Lcom/five_corp/ad/internal/id_provider/a;->a:Ljava/lang/String;

    invoke-virtual {v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v5, v5, Lcom/five_corp/ad/internal/id_provider/a;->b:Lorg/json/JSONObject;

    if-eqz v5, :cond_3

    const-string v11, "user"

    invoke-virtual {v8, v11, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 22
    :cond_3
    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_2

    :cond_4
    const-string v0, "idpus"

    invoke-virtual {v9, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    .line 23
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v12

    iget-object v9, p0, Lcom/five_corp/ad/internal/k;->f:Lcom/five_corp/ad/internal/http/d;

    .line 24
    const-string v13, "application/json;charset=utf-8"

    const/4 v14, 0x0

    const-string v11, "POST"

    invoke-virtual/range {v9 .. v14}, Lcom/five_corp/ad/internal/http/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/five_corp/ad/internal/util/b;

    move-result-object v0

    .line 25
    iget-boolean v2, v0, Lcom/five_corp/ad/internal/util/b;->a:Z

    if-nez v2, :cond_5

    .line 26
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->b:Lcom/five_corp/ad/internal/l;

    .line 27
    new-instance v2, Lcom/five_corp/ad/internal/util/c;

    invoke-direct {v2, v7, v0}, Lcom/five_corp/ad/internal/util/c;-><init>(ZLcom/five_corp/ad/internal/l;)V

    goto/16 :goto_5

    .line 28
    :cond_5
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 29
    check-cast v0, Lcom/five_corp/ad/internal/http/c;

    .line 30
    iget v2, v0, Lcom/five_corp/ad/internal/http/c;->a:I

    const/16 v5, 0x193

    if-ne v2, v5, :cond_6

    .line 31
    sget-object v0, Lcom/five_corp/ad/internal/m;->d:Lcom/five_corp/ad/internal/m;

    :goto_3
    invoke-static {v0}, Lcom/five_corp/ad/internal/util/c;->a(Lcom/five_corp/ad/internal/m;)Lcom/five_corp/ad/internal/util/c;

    move-result-object v2

    goto :goto_5

    :cond_6
    div-int/lit8 v2, v2, 0x64

    if-ne v2, v3, :cond_7

    sget-object v0, Lcom/five_corp/ad/internal/m;->r:Lcom/five_corp/ad/internal/m;

    goto :goto_3

    :cond_7
    if-ne v2, v6, :cond_8

    sget-object v0, Lcom/five_corp/ad/internal/m;->o:Lcom/five_corp/ad/internal/m;

    goto :goto_3

    :cond_8
    invoke-virtual {v0}, Lcom/five_corp/ad/internal/http/c;->a()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    sget-object v0, Lcom/five_corp/ad/internal/m;->q:Lcom/five_corp/ad/internal/m;

    goto :goto_3

    :cond_9
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    sget-object v0, Lcom/five_corp/ad/internal/m;->t:Lcom/five_corp/ad/internal/m;

    goto :goto_3

    :cond_a
    :try_start_1
    invoke-static {v0}, Lcom/five_corp/ad/internal/parser/c;->a(Ljava/lang/String;)Lcom/five_corp/ad/internal/g;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/five_corp/ad/internal/exception/b; {:try_start_1 .. :try_end_1} :catch_0

    iput-object v0, p0, Lcom/five_corp/ad/internal/k;->i:Lcom/five_corp/ad/internal/g;

    .line 32
    new-instance v2, Lcom/five_corp/ad/internal/util/c;

    invoke-direct {v2, v1, v4}, Lcom/five_corp/ad/internal/util/c;-><init>(ZLcom/five_corp/ad/internal/l;)V

    goto :goto_5

    :catch_0
    move-exception v0

    .line 33
    invoke-virtual {v0}, Lcom/five_corp/ad/internal/exception/b;->toString()Ljava/lang/String;

    new-instance v2, Lcom/five_corp/ad/internal/l;

    iget-object v3, v0, Lcom/five_corp/ad/internal/exception/b;->a:Lcom/five_corp/ad/internal/m;

    .line 34
    invoke-direct {v2, v3, v4, v0}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 35
    new-instance v0, Lcom/five_corp/ad/internal/util/c;

    invoke-direct {v0, v7, v2}, Lcom/five_corp/ad/internal/util/c;-><init>(ZLcom/five_corp/ad/internal/l;)V

    goto :goto_4

    :catch_1
    move-exception v0

    .line 36
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    new-instance v2, Lcom/five_corp/ad/internal/l;

    sget-object v3, Lcom/five_corp/ad/internal/m;->q:Lcom/five_corp/ad/internal/m;

    .line 37
    invoke-direct {v2, v3, v4, v0}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 38
    new-instance v0, Lcom/five_corp/ad/internal/util/c;

    invoke-direct {v0, v7, v2}, Lcom/five_corp/ad/internal/util/c;-><init>(ZLcom/five_corp/ad/internal/l;)V

    goto :goto_4

    :catch_2
    move-exception v0

    .line 39
    new-instance v2, Lcom/five_corp/ad/internal/l;

    sget-object v3, Lcom/five_corp/ad/internal/m;->d6:Lcom/five_corp/ad/internal/m;

    .line 40
    invoke-direct {v2, v3, v4, v0}, Lcom/five_corp/ad/internal/l;-><init>(Lcom/five_corp/ad/internal/m;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 41
    new-instance v0, Lcom/five_corp/ad/internal/util/c;

    invoke-direct {v0, v7, v2}, Lcom/five_corp/ad/internal/util/c;-><init>(ZLcom/five_corp/ad/internal/l;)V

    :goto_4
    move-object v2, v0

    .line 42
    :goto_5
    iget-boolean v0, v2, Lcom/five_corp/ad/internal/util/b;->a:Z

    if-eqz v0, :cond_b

    return v1

    :cond_b
    return v7

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
