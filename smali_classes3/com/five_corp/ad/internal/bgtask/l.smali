.class public final Lcom/five_corp/ad/internal/bgtask/l;
.super Lcom/five_corp/ad/internal/bgtask/n;
.source "SourceFile"


# instance fields
.field public final c:Lcom/five_corp/ad/internal/beacon/l;

.field public final d:Lcom/five_corp/ad/internal/t;

.field public final e:Lcom/five_corp/ad/internal/http/d;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/beacon/l;Lcom/five_corp/ad/internal/t;Lcom/five_corp/ad/internal/http/d;)V
    .locals 1

    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/five_corp/ad/internal/bgtask/n;-><init>(I)V

    iput-object p1, p0, Lcom/five_corp/ad/internal/bgtask/l;->c:Lcom/five_corp/ad/internal/beacon/l;

    iput-object p2, p0, Lcom/five_corp/ad/internal/bgtask/l;->d:Lcom/five_corp/ad/internal/t;

    iput-object p3, p0, Lcom/five_corp/ad/internal/bgtask/l;->e:Lcom/five_corp/ad/internal/http/d;

    return-void
.end method


# virtual methods
.method public final c()Z
    .locals 10

    iget-object v0, p0, Lcom/five_corp/ad/internal/bgtask/l;->d:Lcom/five_corp/ad/internal/t;

    .line 1
    iget-object v0, v0, Lcom/five_corp/ad/internal/t;->a:Lcom/five_corp/ad/internal/base_url/a;

    .line 2
    iget-object v0, v0, Lcom/five_corp/ad/internal/base_url/a;->d:Lcom/five_corp/ad/a;

    .line 3
    const-string v1, "log.fivecdm.com"

    invoke-static {v0, v1}, Lcom/five_corp/ad/internal/base_url/a;->a(Lcom/five_corp/ad/a;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 4
    const-string v1, "vclog"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 5
    iget-object v0, p0, Lcom/five_corp/ad/internal/bgtask/l;->d:Lcom/five_corp/ad/internal/t;

    iget-object v1, p0, Lcom/five_corp/ad/internal/bgtask/l;->c:Lcom/five_corp/ad/internal/beacon/l;

    .line 6
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-object v4, v0, Lcom/five_corp/ad/internal/t;->c:Lcom/five_corp/ad/FiveAdConfig;

    iget-object v4, v4, Lcom/five_corp/ad/FiveAdConfig;->appId:Ljava/lang/String;

    const-string v5, "i"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v4, v1, Lcom/five_corp/ad/internal/beacon/l;->a:Ljava/lang/String;

    const-string v5, "sl"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "dt"

    const-string v5, "Android"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    const-string v5, "dv"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v5, "hw"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v0, Lcom/five_corp/ad/internal/t;->b:Lcom/five_corp/ad/internal/w;

    iget-object v0, v0, Lcom/five_corp/ad/internal/w;->d:Ljava/lang/String;

    const-string v4, "pv"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "ssv"

    const-string v4, "3.1.1"

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-wide v4, v1, Lcom/five_corp/ad/internal/beacon/l;->b:J

    const-string v0, "t"

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->c:Lcom/five_corp/ad/internal/viewability/c;

    iget-wide v4, v0, Lcom/five_corp/ad/internal/viewability/c;->c:D

    const-string v0, "mir"

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->c:Lcom/five_corp/ad/internal/viewability/c;

    iget-wide v4, v0, Lcom/five_corp/ad/internal/viewability/c;->a:D

    const-string v0, "mvr"

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->c:Lcom/five_corp/ad/internal/viewability/c;

    iget-wide v4, v0, Lcom/five_corp/ad/internal/viewability/c;->d:D

    const-string v0, "air"

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->c:Lcom/five_corp/ad/internal/viewability/c;

    iget-wide v4, v0, Lcom/five_corp/ad/internal/viewability/c;->b:D

    const-string v0, "avr"

    invoke-virtual {v2, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    iget-object v0, v0, Lcom/five_corp/ad/internal/beacon/k;->a:Lcom/five_corp/ad/internal/beacon/i;

    .line 7
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    iget v5, v0, Lcom/five_corp/ad/internal/beacon/i;->a:I

    const-string v6, "x"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v5, v0, Lcom/five_corp/ad/internal/beacon/i;->b:I

    const-string v7, "y"

    invoke-virtual {v4, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v5, v0, Lcom/five_corp/ad/internal/beacon/i;->c:I

    const-string v8, "w"

    invoke-virtual {v4, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v0, v0, Lcom/five_corp/ad/internal/beacon/i;->d:I

    const-string v5, "h"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 8
    const-string v0, "mpos"

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    iget-object v0, v0, Lcom/five_corp/ad/internal/beacon/k;->b:Lcom/five_corp/ad/internal/beacon/i;

    .line 9
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    iget v9, v0, Lcom/five_corp/ad/internal/beacon/i;->a:I

    invoke-virtual {v4, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v6, v0, Lcom/five_corp/ad/internal/beacon/i;->b:I

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v6, v0, Lcom/five_corp/ad/internal/beacon/i;->c:I

    invoke-virtual {v4, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    iget v0, v0, Lcom/five_corp/ad/internal/beacon/i;->d:I

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 10
    const-string v0, "apos"

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    iget-object v0, v0, Lcom/five_corp/ad/internal/beacon/k;->c:Ljava/util/List;

    invoke-static {v0}, Lcom/five_corp/ad/internal/t;->a(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v4, "mobs"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    iget-object v0, v0, Lcom/five_corp/ad/internal/beacon/k;->d:Ljava/util/List;

    invoke-static {v0}, Lcom/five_corp/ad/internal/t;->a(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v4, "aobs"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    iget-object v0, v0, Lcom/five_corp/ad/internal/beacon/k;->e:Ljava/util/List;

    invoke-static {v0}, Lcom/five_corp/ad/internal/t;->a(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v4, "mfrs"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    iget-object v0, v0, Lcom/five_corp/ad/internal/beacon/k;->f:Ljava/util/List;

    invoke-static {v0}, Lcom/five_corp/ad/internal/t;->a(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v4, "afrs"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, v1, Lcom/five_corp/ad/internal/beacon/l;->d:Lcom/five_corp/ad/internal/beacon/k;

    iget v0, v0, Lcom/five_corp/ad/internal/beacon/k;->g:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    invoke-static {v0}, Lcom/five_corp/ad/e;->a(I)I

    move-result v0

    const-string v4, "vur"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_0
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 11
    iget-object v2, p0, Lcom/five_corp/ad/internal/bgtask/l;->e:Lcom/five_corp/ad/internal/http/d;

    .line 12
    const-string v6, "application/json;charset=utf-8"

    const/4 v7, 0x0

    const-string v4, "POST"

    invoke-virtual/range {v2 .. v7}, Lcom/five_corp/ad/internal/http/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/five_corp/ad/internal/util/b;

    move-result-object v0

    .line 13
    iget-boolean v2, v0, Lcom/five_corp/ad/internal/util/b;->a:Z

    const/4 v3, 0x0

    if-nez v2, :cond_1

    return v3

    .line 14
    :cond_1
    iget-object v0, v0, Lcom/five_corp/ad/internal/util/b;->c:Ljava/lang/Object;

    .line 15
    check-cast v0, Lcom/five_corp/ad/internal/http/c;

    .line 16
    iget v0, v0, Lcom/five_corp/ad/internal/http/c;->a:I

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_2

    return v1

    :cond_2
    return v3
.end method
