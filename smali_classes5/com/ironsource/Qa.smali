.class public final Lcom/ironsource/Qa;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Ua;


# instance fields
.field private final a:Lcom/ironsource/Pa;


# direct methods
.method public constructor <init>(Lcom/ironsource/Pa;)V
    .locals 1

    const-string/jumbo v0, "strategy"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 1

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    const-string v0, "Received load success before load called"

    invoke-virtual {p1, v0}, Lcom/ironsource/Pa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    invoke-virtual {v0}, Lcom/ironsource/Pa;->i()Lcom/ironsource/N2;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/ironsource/N2;->a(Z)Lcom/ironsource/L2;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    invoke-virtual {v1, v0}, Lcom/ironsource/Pa;->a(Lcom/ironsource/L2;)V

    .line 3
    iget-object v1, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    new-instance v2, Lcom/ironsource/Ta;

    invoke-direct {v2, v1, v0}, Lcom/ironsource/Ta;-><init>(Lcom/ironsource/Pa;Lcom/ironsource/L2;)V

    invoke-virtual {v1, v2}, Lcom/ironsource/Pa;->a(Lcom/ironsource/Ua;)V

    .line 4
    iget-object v1, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    invoke-virtual {v1}, Lcom/ironsource/Pa;->g()Lcom/ironsource/M0;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Lcom/ironsource/M0;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 1

    .line 5
    iget-object p1, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    const-string v0, "Received load failed before load called"

    invoke-virtual {p1, v0}, Lcom/ironsource/Pa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    invoke-virtual {v0}, Lcom/ironsource/Pa;->k()Lcom/ironsource/L2;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ironsource/Pa;->a(Lcom/ironsource/L2;)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/Qa;->a:Lcom/ironsource/Pa;

    new-instance v1, Lcom/ironsource/Ra;

    invoke-direct {v1, v0}, Lcom/ironsource/Ra;-><init>(Lcom/ironsource/Pa;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/Pa;->a(Lcom/ironsource/Ua;)V

    return-void
.end method
