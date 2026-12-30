.class public final Lcom/ironsource/Ve;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/We;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Landroid/content/Context;Lcom/ironsource/Le;Lcom/ironsource/Ae;)Lcom/ironsource/Fe;
    .locals 10

    const-string v0, "HTTP init request failed: "

    const/16 v1, 0x820

    .line 17
    :try_start_0
    invoke-interface {p2, p1}, Lcom/ironsource/Le;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 18
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 19
    invoke-interface {p2, p1}, Lcom/ironsource/Le;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 20
    invoke-static {}, Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;->getLogger()Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;

    move-result-object v3

    .line 22
    sget-object v4, Lcom/ironsource/mediationsdk/logger/IronSourceLogger$IronSourceTag;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronSourceLogger$IronSourceTag;

    .line 23
    const-string/jumbo v5, "using custom identifier"

    const/4 v6, 0x1

    .line 24
    invoke-virtual {v3, v4, v5, v6}, Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;->log(Lcom/ironsource/mediationsdk/logger/IronSourceLogger$IronSourceTag;Ljava/lang/String;I)V

    :cond_0
    move-object v5, v2

    .line 30
    invoke-interface {p2}, Lcom/ironsource/Le;->c()Lcom/ironsource/ea;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/ironsource/ea;->f()Ljava/util/ArrayList;

    move-result-object v2

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    move-object v8, v2

    .line 33
    invoke-virtual {p3}, Lcom/ironsource/Ae;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3}, Lcom/ironsource/Ae;->f()Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p1

    .line 34
    invoke-static/range {v2 .. v9}, Lcom/ironsource/cf;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/List;Z)Ljava/lang/String;

    move-result-object v2

    .line 36
    invoke-static {}, Lcom/ironsource/h9;->a()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-static {v2, v3}, Lcom/ironsource/d7;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/ironsource/f7;

    move-result-object v2

    .line 41
    instance-of v3, v2, Lcom/ironsource/f7$a;

    if-eqz v3, :cond_2

    .line 42
    sget-object p1, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    move-object p2, v2

    check-cast p2, Lcom/ironsource/f7$a;

    invoke-interface {p2}, Lcom/ironsource/f7$a;->a()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    .line 43
    check-cast v2, Lcom/ironsource/f7$a;

    invoke-direct {p0, v2}, Lcom/ironsource/Ve;->a(Lcom/ironsource/f7$a;)Lcom/ironsource/ue;

    move-result-object p1

    .line 44
    new-instance p2, Lcom/ironsource/Fe$a;

    invoke-direct {p2, p1}, Lcom/ironsource/Fe$a;-><init>(Lcom/ironsource/ue;)V

    return-object p2

    .line 46
    :cond_2
    instance-of v0, v2, Lcom/ironsource/f7$b;

    if-eqz v0, :cond_7

    .line 47
    check-cast v2, Lcom/ironsource/f7$b;

    invoke-virtual {v2}, Lcom/ironsource/f7$b;->d()Ljava/lang/String;

    move-result-object v0

    .line 52
    invoke-interface {p2}, Lcom/ironsource/Le;->d()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 53
    sget-object v2, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string v3, "encrypt"

    invoke-virtual {v2, v3}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 54
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 55
    const-string v0, "response"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 57
    const-string p1, "encryptedResponse is empty - return null"

    invoke-virtual {v2, p1}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    .line 59
    new-instance p1, Lcom/ironsource/ue;

    .line 61
    const-string p2, "noResponseKey"

    const/16 p3, 0x834

    .line 62
    invoke-direct {p1, p3, p2}, Lcom/ironsource/ue;-><init>(ILjava/lang/String;)V

    .line 65
    new-instance p2, Lcom/ironsource/Fe$a;

    invoke-direct {p2, p1}, Lcom/ironsource/Fe$a;-><init>(Lcom/ironsource/ue;)V

    return-object p2

    .line 68
    :cond_3
    const-string v4, "compression"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 69
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0, v3}, Lcom/ironsource/Ve;->a(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 71
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 72
    const-string p1, "encoded response invalid - return null"

    invoke-virtual {v2, p1}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    .line 73
    invoke-interface {p2}, Lcom/ironsource/Le;->f()V

    .line 75
    new-instance p1, Lcom/ironsource/ue;

    .line 77
    const-string p2, "decryptionFailed"

    const/16 p3, 0x82a

    .line 78
    invoke-direct {p1, p3, p2}, Lcom/ironsource/ue;-><init>(ILjava/lang/String;)V

    .line 81
    new-instance p2, Lcom/ironsource/Fe$a;

    invoke-direct {p2, p1}, Lcom/ironsource/Fe$a;-><init>(Lcom/ironsource/ue;)V

    return-object p2

    .line 86
    :cond_4
    new-instance p2, Lcom/ironsource/af;

    invoke-virtual {p3}, Lcom/ironsource/Ae;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3}, Lcom/ironsource/Ae;->f()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p1, v2, p3, v0}, Lcom/ironsource/af;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    sget-object p1, Lcom/ironsource/af$a;->d:Lcom/ironsource/af$a;

    invoke-virtual {p2, p1}, Lcom/ironsource/af;->a(Lcom/ironsource/af$a;)V

    .line 89
    invoke-virtual {p2}, Lcom/ironsource/af;->q()Z

    move-result p1

    if-nez p1, :cond_6

    .line 90
    sget-object p1, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string p3, "response invalid - return null"

    invoke-virtual {p1, p3}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    .line 92
    new-instance p1, Lcom/ironsource/ue;

    invoke-virtual {p2}, Lcom/ironsource/af;->e()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_5

    const-string p2, "Unknown"

    :cond_5
    invoke-direct {p1, v1, p2}, Lcom/ironsource/ue;-><init>(ILjava/lang/String;)V

    .line 93
    new-instance p2, Lcom/ironsource/Fe$a;

    invoke-direct {p2, p1}, Lcom/ironsource/Fe$a;-><init>(Lcom/ironsource/ue;)V

    return-object p2

    .line 96
    :cond_6
    new-instance p1, Lcom/ironsource/Be;

    invoke-direct {p1, p2}, Lcom/ironsource/Be;-><init>(Lcom/ironsource/af;)V

    .line 98
    new-instance p2, Lcom/ironsource/Fe$b;

    invoke-direct {p2, p1}, Lcom/ironsource/Fe$b;-><init>(Lcom/ironsource/Be;)V

    return-object p2

    .line 99
    :cond_7
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 153
    invoke-static {}, Lcom/ironsource/m4;->d()Lcom/ironsource/m4;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ironsource/m4;->a(Ljava/lang/Throwable;)V

    .line 154
    sget-object p2, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "exception = "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/ironsource/mediationsdk/logger/IronLog;->warning(Ljava/lang/String;)V

    .line 158
    instance-of p1, p1, Lorg/json/JSONException;

    if-eqz p1, :cond_8

    .line 159
    new-instance p1, Lcom/ironsource/ue;

    const-string p2, "serverResponseIsNotValid"

    invoke-direct {p1, v1, p2}, Lcom/ironsource/ue;-><init>(ILjava/lang/String;)V

    goto :goto_1

    .line 162
    :cond_8
    new-instance p1, Lcom/ironsource/ue;

    const/16 p2, 0x1fe

    const-string p3, "internal error"

    invoke-direct {p1, p2, p3}, Lcom/ironsource/ue;-><init>(ILjava/lang/String;)V

    .line 164
    :goto_1
    new-instance p2, Lcom/ironsource/Fe$a;

    invoke-direct {p2, p1}, Lcom/ironsource/Fe$a;-><init>(Lcom/ironsource/ue;)V

    return-object p2
.end method

.method private final a(Lcom/ironsource/f7$a;)Lcom/ironsource/ue;
    .locals 2

    .line 173
    invoke-interface {p1}, Lcom/ironsource/f7$a;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x816

    goto :goto_0

    :cond_0
    const/16 v0, 0x83e

    .line 175
    :goto_0
    new-instance v1, Lcom/ironsource/ue;

    invoke-interface {p1}, Lcom/ironsource/f7$a;->a()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Lcom/ironsource/ue;-><init>(ILjava/lang/String;)V

    return-object v1
.end method

.method private final a(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    if-eqz p2, :cond_0

    .line 165
    invoke-static {}, Lcom/ironsource/k5;->b()Lcom/ironsource/k5;

    move-result-object p2

    invoke-virtual {p2}, Lcom/ironsource/k5;->c()Ljava/lang/String;

    move-result-object p2

    .line 166
    invoke-static {p2, p1}, Lcom/ironsource/M9;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 167
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_0

    .line 171
    :cond_0
    invoke-static {}, Lcom/ironsource/k5;->b()Lcom/ironsource/k5;

    move-result-object p2

    invoke-virtual {p2}, Lcom/ironsource/k5;->c()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/ironsource/M9;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 172
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_0
    return-object p1
.end method

.method private final b(Landroid/content/Context;Lcom/ironsource/Le;Lcom/ironsource/Ae;)Lcom/ironsource/Fe;
    .locals 5

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/ironsource/Ve;->a(Landroid/content/Context;Lcom/ironsource/Le;Lcom/ironsource/Ae;)Lcom/ironsource/Fe;

    move-result-object v0

    .line 4
    instance-of v1, v0, Lcom/ironsource/Fe$a;

    if-eqz v1, :cond_0

    .line 5
    invoke-static {}, Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;->getLogger()Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;

    move-result-object v1

    .line 7
    sget-object v2, Lcom/ironsource/mediationsdk/logger/IronSourceLogger$IronSourceTag;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronSourceLogger$IronSourceTag;

    .line 8
    const-string v3, "Null or invalid response. Trying to get cached response"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;->log(Lcom/ironsource/mediationsdk/logger/IronSourceLogger$IronSourceTag;Ljava/lang/String;I)V

    .line 13
    invoke-virtual {p3}, Lcom/ironsource/Ae;->d()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, p1, v1}, Lcom/ironsource/Le;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/ironsource/af;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 15
    invoke-virtual {p1}, Lcom/ironsource/af;->q()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 16
    new-instance v0, Lcom/ironsource/Be;

    invoke-direct {v0, p1}, Lcom/ironsource/Be;-><init>(Lcom/ironsource/af;)V

    .line 17
    new-instance p1, Lcom/ironsource/Fe$b;

    invoke-direct {p1, v0}, Lcom/ironsource/Fe$b;-><init>(Lcom/ironsource/Be;)V

    .line 19
    invoke-virtual {p3}, Lcom/ironsource/Ae;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lcom/ironsource/Ae;->f()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Lcom/ironsource/mediationsdk/utils/ErrorBuilder;->buildUsingCachedConfigurationError(Ljava/lang/String;Ljava/lang/String;)Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object p3

    .line 21
    invoke-static {}, Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;->getLogger()Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;

    move-result-object v0

    .line 24
    invoke-virtual {p1}, Lcom/ironsource/Fe$b;->b()Lcom/ironsource/Be;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x1

    .line 25
    invoke-virtual {v0, v2, p3, v1}, Lcom/ironsource/mediationsdk/logger/IronSourceLoggerManager;->log(Lcom/ironsource/mediationsdk/logger/IronSourceLogger$IronSourceTag;Ljava/lang/String;I)V

    .line 30
    invoke-interface {p2}, Lcom/ironsource/Le;->b()V

    move-object v0, p1

    :cond_0
    return-object v0
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/ironsource/Ae;Lcom/ironsource/Le;Lcom/ironsource/ye;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "request"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "tools"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p2}, Lcom/ironsource/Ae;->f()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    const-string/jumbo v1, "userId"

    invoke-interface {p3, v1, v0}, Lcom/ironsource/Le;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p2}, Lcom/ironsource/Ae;->d()Ljava/lang/String;

    move-result-object v0

    const-string v1, "appKey"

    invoke-interface {p3, v1, v0}, Lcom/ironsource/Le;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    invoke-interface {p3}, Lcom/ironsource/Le;->h()Lcom/ironsource/X9;

    move-result-object v0

    invoke-virtual {p2}, Lcom/ironsource/Ae;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/X9;->i(Ljava/lang/String;)V

    .line 4
    invoke-interface {p3}, Lcom/ironsource/Le;->g()V

    .line 6
    invoke-direct {p0, p1, p3, p2}, Lcom/ironsource/Ve;->b(Landroid/content/Context;Lcom/ironsource/Le;Lcom/ironsource/Ae;)Lcom/ironsource/Fe;

    move-result-object p1

    .line 9
    instance-of p2, p1, Lcom/ironsource/Fe$b;

    if-eqz p2, :cond_1

    .line 10
    new-instance p2, Lcom/ironsource/se;

    check-cast p1, Lcom/ironsource/Fe$b;

    invoke-virtual {p1}, Lcom/ironsource/Fe$b;->b()Lcom/ironsource/Be;

    move-result-object p1

    const/4 p3, 0x2

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0, p3, v0}, Lcom/ironsource/se;-><init>(Lcom/ironsource/Be;Lcom/ironsource/Xe;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 12
    invoke-interface {p4, p2}, Lcom/ironsource/ye;->a(Lcom/ironsource/se;)V

    goto :goto_0

    .line 14
    :cond_1
    instance-of p2, p1, Lcom/ironsource/Fe$a;

    if-eqz p2, :cond_2

    .line 15
    check-cast p1, Lcom/ironsource/Fe$a;

    invoke-virtual {p1}, Lcom/ironsource/Fe$a;->b()Lcom/ironsource/ue;

    move-result-object p1

    invoke-interface {p4, p1}, Lcom/ironsource/ye;->a(Lcom/ironsource/ue;)V

    :goto_0
    return-void

    .line 16
    :cond_2
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method
