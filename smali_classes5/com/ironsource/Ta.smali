.class public final Lcom/ironsource/Ta;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Ua;


# instance fields
.field private final a:Lcom/ironsource/Pa;

.field private final b:Lcom/ironsource/L2;


# direct methods
.method public constructor <init>(Lcom/ironsource/Pa;Lcom/ironsource/L2;)V
    .locals 1

    const-string/jumbo v0, "strategy"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Ta;->b:Lcom/ironsource/L2;

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 2

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    iget-object v1, p0, Lcom/ironsource/Ta;->b:Lcom/ironsource/L2;

    invoke-virtual {v0, p1, v1}, Lcom/ironsource/Pa;->a(Lcom/ironsource/v0;Lcom/ironsource/L2;)V

    .line 2
    iget-object p1, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    new-instance v0, Lcom/ironsource/Sa;

    iget-object v1, p0, Lcom/ironsource/Ta;->b:Lcom/ironsource/L2;

    invoke-direct {v0, p1, v1}, Lcom/ironsource/Sa;-><init>(Lcom/ironsource/Pa;Lcom/ironsource/L2;)V

    invoke-virtual {p1, v0}, Lcom/ironsource/Pa;->a(Lcom/ironsource/Ua;)V

    return-void
.end method

.method public b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    const-string v1, "Loading an ad while loading"

    invoke-virtual {v0, v1}, Lcom/ironsource/Pa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    invoke-virtual {v0, p1}, Lcom/ironsource/Pa;->a(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    .line 3
    iget-object p1, p0, Lcom/ironsource/Ta;->b:Lcom/ironsource/L2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/ironsource/r0;->a(Z)V

    .line 4
    iget-object p1, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/ironsource/Pa;->a(Lcom/ironsource/L2;)V

    .line 5
    iget-object p1, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    new-instance v0, Lcom/ironsource/Ra;

    invoke-direct {v0, p1}, Lcom/ironsource/Ra;-><init>(Lcom/ironsource/Pa;)V

    invoke-virtual {p1, v0}, Lcom/ironsource/Pa;->a(Lcom/ironsource/Ua;)V

    return-void
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ta;->b:Lcom/ironsource/L2;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ironsource/Pa;->a(Lcom/ironsource/L2;)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/Ta;->a:Lcom/ironsource/Pa;

    new-instance v1, Lcom/ironsource/Ra;

    invoke-direct {v1, v0}, Lcom/ironsource/Ra;-><init>(Lcom/ironsource/Pa;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/Pa;->a(Lcom/ironsource/Ua;)V

    return-void
.end method
