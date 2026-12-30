.class public final Lcom/ironsource/Be;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/ironsource/af;

.field private final b:Lcom/ironsource/Jd;

.field private final c:Lcom/ironsource/Od;

.field private final d:Lcom/ironsource/N3;

.field private final e:Lcom/ironsource/M5;


# direct methods
.method public constructor <init>(Lcom/ironsource/af;)V
    .locals 3

    const-string v0, "fullResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Be;->a:Lcom/ironsource/af;

    .line 5
    new-instance v0, Lcom/ironsource/Jd;

    .line 6
    invoke-virtual {p1}, Lcom/ironsource/af;->j()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "providerOrder"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    .line 7
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 8
    :cond_0
    invoke-direct {v0, v1}, Lcom/ironsource/Jd;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/ironsource/Be;->b:Lcom/ironsource/Jd;

    .line 15
    new-instance v0, Lcom/ironsource/Od;

    .line 16
    invoke-virtual {p1}, Lcom/ironsource/af;->j()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "providerSettings"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1

    .line 17
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 18
    :cond_1
    invoke-direct {v0, v1}, Lcom/ironsource/Od;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/ironsource/Be;->c:Lcom/ironsource/Od;

    .line 23
    new-instance v0, Lcom/ironsource/N3;

    .line 24
    invoke-virtual {p1}, Lcom/ironsource/af;->j()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "configurations"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_2

    .line 25
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 26
    :cond_2
    invoke-direct {v0, v1}, Lcom/ironsource/N3;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/ironsource/Be;->d:Lcom/ironsource/N3;

    .line 31
    new-instance v0, Lcom/ironsource/M5;

    .line 32
    invoke-virtual {p1}, Lcom/ironsource/af;->j()Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "experiments"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_3

    .line 33
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 34
    :cond_3
    invoke-direct {v0, p1}, Lcom/ironsource/M5;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/ironsource/Be;->e:Lcom/ironsource/M5;

    return-void
.end method


# virtual methods
.method public final a()Lcom/ironsource/N3;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Be;->d:Lcom/ironsource/N3;

    return-object v0
.end method

.method public final b()Lcom/ironsource/M5;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Be;->e:Lcom/ironsource/M5;

    return-object v0
.end method

.method public final c()Lcom/ironsource/af;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Be;->a:Lcom/ironsource/af;

    return-object v0
.end method

.method public final d()Lcom/ironsource/Jd;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Be;->b:Lcom/ironsource/Jd;

    return-object v0
.end method

.method public final e()Lcom/ironsource/Od;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Be;->c:Lcom/ironsource/Od;

    return-object v0
.end method
