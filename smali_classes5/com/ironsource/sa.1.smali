.class public Lcom/ironsource/sa;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/ironsource/qa;


# direct methods
.method public constructor <init>(Lcom/ironsource/qa;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/sa;->a:Lcom/ironsource/qa;

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/ra;Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/sa;->a:Lcom/ironsource/qa;

    invoke-virtual {p1}, Lcom/ironsource/ra;->a()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1, p2}, Lcom/ironsource/qa;->a(ZLjava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public b(Lcom/ironsource/ra;Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/sa;->a:Lcom/ironsource/qa;

    invoke-virtual {p1}, Lcom/ironsource/ra;->d()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-interface {v0, v1, p1, p2}, Lcom/ironsource/qa;->a(ZLjava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
