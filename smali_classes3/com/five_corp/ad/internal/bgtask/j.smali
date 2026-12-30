.class public final Lcom/five_corp/ad/internal/bgtask/j;
.super Lcom/five_corp/ad/internal/bgtask/n;
.source "SourceFile"


# instance fields
.field public final c:Lcom/five_corp/ad/internal/logger/b;

.field public final d:Lcom/five_corp/ad/internal/t;

.field public final e:Lcom/five_corp/ad/internal/http/d;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/logger/b;Lcom/five_corp/ad/internal/t;Lcom/five_corp/ad/internal/http/d;)V
    .locals 1

    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/five_corp/ad/internal/bgtask/n;-><init>(I)V

    iput-object p1, p0, Lcom/five_corp/ad/internal/bgtask/j;->c:Lcom/five_corp/ad/internal/logger/b;

    iput-object p2, p0, Lcom/five_corp/ad/internal/bgtask/j;->d:Lcom/five_corp/ad/internal/t;

    iput-object p3, p0, Lcom/five_corp/ad/internal/bgtask/j;->e:Lcom/five_corp/ad/internal/http/d;

    return-void
.end method


# virtual methods
.method public final c()Z
    .locals 8

    iget-object v0, p0, Lcom/five_corp/ad/internal/bgtask/j;->d:Lcom/five_corp/ad/internal/t;

    .line 1
    iget-object v0, v0, Lcom/five_corp/ad/internal/t;->a:Lcom/five_corp/ad/internal/base_url/a;

    .line 2
    iget-object v0, v0, Lcom/five_corp/ad/internal/base_url/a;->d:Lcom/five_corp/ad/a;

    .line 3
    const-string v1, "log.fivecdm.com"

    invoke-static {v0, v1}, Lcom/five_corp/ad/internal/base_url/a;->a(Lcom/five_corp/ad/a;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 4
    const-string v1, "rlog"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5
    iget-object v0, p0, Lcom/five_corp/ad/internal/bgtask/j;->d:Lcom/five_corp/ad/internal/t;

    iget-object v1, p0, Lcom/five_corp/ad/internal/bgtask/j;->c:Lcom/five_corp/ad/internal/logger/b;

    .line 6
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "sv"

    const v5, 0x135269f

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "ssv"

    const-string v5, "3.1.1"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v4, v4, Lcom/five_corp/ad/internal/w;->d:Ljava/lang/String;

    const-string v5, "pv"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "dt"

    const-string v5, "Android"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v4, v4, Lcom/five_corp/ad/internal/w;->c:Ljava/lang/String;

    const-string v5, "s"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v5, "dv"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v5, "hw"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "rt"

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 8
    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v4, v4, Lcom/five_corp/ad/internal/w;->b:Ljava/lang/String;

    const-string v5, "cr"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 9
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v4

    .line 10
    const-string v5, "l"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-object v4, v4, Lcom/five_corp/ad/FiveAdConfig;->appId:Ljava/lang/String;

    const-string v5, "i"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {v4}, Lcom/five_corp/ad/FiveAdConfig;->getNeedChildDirectedTreatment()Lcom/five_corp/ad/NeedChildDirectedTreatment;

    move-result-object v4

    iget v4, v4, Lcom/five_corp/ad/NeedChildDirectedTreatment;->value:I

    const-string v5, "ncd"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    invoke-virtual {v4}, Lcom/five_corp/ad/FiveAdConfig;->getFiveAdAgeRating()Lcom/five_corp/ad/FiveAdAgeRating;

    move-result-object v4

    iget v4, v4, Lcom/five_corp/ad/FiveAdAgeRating;->value:I

    const-string v5, "maar"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->d:Lcom/five_corp/ad/internal/y;

    .line 11
    iget-object v4, v4, Lcom/five_corp/ad/internal/y;->b:Ljava/lang/String;

    .line 12
    const-string v5, "sui"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/five_corp/ad/internal/t;->f:Lcom/five_corp/ad/internal/tracking_data/b;

    invoke-virtual {v0}, Lcom/five_corp/ad/internal/tracking_data/b;->a()Lcom/five_corp/ad/internal/tracking_data/a;

    move-result-object v0

    iget-object v4, v0, Lcom/five_corp/ad/internal/tracking_data/a;->a:Ljava/lang/String;

    if-eqz v4, :cond_0

    const-string v5, "ty"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_0
    iget-boolean v0, v0, Lcom/five_corp/ad/internal/tracking_data/a;->b:Z

    if-eqz v0, :cond_1

    const-string v0, "1"

    goto :goto_0

    :cond_1
    const-string v0, "0"

    :goto_0
    const-string v4, "nt"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/logger/b;->b:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v4, "sl"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object v0, v1, Lcom/five_corp/ad/internal/logger/b;->c:Ljava/lang/String;

    if-eqz v0, :cond_3

    const-string v4, "ld"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    iget-object v0, v1, Lcom/five_corp/ad/internal/logger/b;->d:Lcom/five_corp/ad/internal/beacon/b;

    if-eqz v0, :cond_4

    iget-object v4, v0, Lcom/five_corp/ad/internal/beacon/b;->a:Ljava/lang/String;

    const-string v5, "t"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget v4, v0, Lcom/five_corp/ad/internal/beacon/b;->c:I

    const-string v5, "sti"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/five_corp/ad/internal/beacon/b;->b:Lcom/five_corp/ad/internal/beacon/f;

    iget v0, v0, Lcom/five_corp/ad/internal/beacon/f;->a:I

    const-string v4, "spt"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4
    iget v0, v1, Lcom/five_corp/ad/internal/logger/b;->a:I

    invoke-static {v0}, Lcom/five_corp/ad/e;->a(I)I

    move-result v0

    const-string v4, "ll"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/logger/b;->e:Ljava/lang/String;

    const-string v1, "lm"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 13
    iget-object v2, p0, Lcom/five_corp/ad/internal/bgtask/j;->e:Lcom/five_corp/ad/internal/http/d;

    .line 14
    const-string v6, "application/json;charset=utf-8"

    const/4 v7, 0x0

    const-string v4, "POST"

    invoke-virtual/range {v2 .. v7}, Lcom/five_corp/ad/internal/http/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/five_corp/ad/internal/util/b;

    move-result-object v0

    .line 15
    iget-boolean v1, v0, Lcom/five_corp/ad/internal/util/b;->a:Z

    const/4 v2, 0x0

    if-nez v1, :cond_5

    return v2

    .line 16
    :cond_5
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 17
    check-cast v0, Lcom/five_corp/ad/internal/http/c;

    .line 18
    iget v0, v0, Lcom/five_corp/ad/internal/http/c;->a:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    return v2
.end method
