.class public final Lcom/ironsource/Ga;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Oa;


# instance fields
.field private final a:Lcom/ironsource/Fa;

.field private b:Z


# direct methods
.method public constructor <init>(Lcom/ironsource/Fa;Z)V
    .locals 1

    const-string/jumbo v0, "strategy"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    .line 3
    iput-boolean p2, p0, Lcom/ironsource/Ga;->b:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ironsource/Fa;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 4
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/ironsource/Ga;-><init>(Lcom/ironsource/Fa;Z)V

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 1

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    const-string v0, "Received load success before load"

    invoke-virtual {p1, v0}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->i()Lcom/ironsource/N2;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/ironsource/N2;->a(Z)Lcom/ironsource/L2;

    move-result-object v0

    .line 4
    new-instance v1, Lcom/ironsource/Ja;

    .line 5
    iget-object v2, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    .line 7
    iget-boolean v3, p0, Lcom/ironsource/Ga;->b:Z

    .line 8
    invoke-direct {v1, v2, v0, v3}, Lcom/ironsource/Ja;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Z)V

    .line 13
    iget-object v2, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    invoke-virtual {v2, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    .line 14
    iget-object v1, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    invoke-virtual {v1}, Lcom/ironsource/Fa;->g()Lcom/ironsource/M0;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Lcom/ironsource/M0;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 1

    .line 15
    iget-object p1, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    const-string v0, "Received load failed before load"

    invoke-virtual {p1, v0}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ga;->a:Lcom/ironsource/Fa;

    new-instance v1, Lcom/ironsource/Ha;

    invoke-direct {v1, v0}, Lcom/ironsource/Ha;-><init>(Lcom/ironsource/Fa;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public d()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/ironsource/Ga;->b:Z

    return-void
.end method

.method public f()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/ironsource/Ga;->b:Z

    return-void
.end method
