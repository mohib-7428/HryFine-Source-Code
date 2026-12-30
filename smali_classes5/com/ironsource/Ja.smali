.class public final Lcom/ironsource/Ja;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Oa;


# instance fields
.field private final a:Lcom/ironsource/Fa;

.field private final b:Lcom/ironsource/L2;

.field private c:Z


# direct methods
.method public constructor <init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Z)V
    .locals 1

    const-string/jumbo v0, "strategy"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentAdUnit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Ja;->a:Lcom/ironsource/Fa;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Ja;->b:Lcom/ironsource/L2;

    .line 4
    iput-boolean p3, p0, Lcom/ironsource/Ja;->c:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 8

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v1, p0, Lcom/ironsource/Ja;->a:Lcom/ironsource/Fa;

    .line 3
    iget-object v3, p0, Lcom/ironsource/Ja;->b:Lcom/ironsource/L2;

    .line 6
    new-instance v5, Lcom/ironsource/f3$a;

    sget-object v0, Lcom/ironsource/f3$b$b;->a:Lcom/ironsource/f3$b$b;

    invoke-direct {v5, v0}, Lcom/ironsource/f3$a;-><init>(Lcom/ironsource/f3$b;)V

    .line 7
    iget-boolean v6, p0, Lcom/ironsource/Ja;->c:Z

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    .line 8
    invoke-virtual/range {v1 .. v7}, Lcom/ironsource/Fa;->a(Lcom/ironsource/v0;Lcom/ironsource/L2;Lcom/ironsource/L2;Lcom/ironsource/f3;ZLjava/lang/Long;)V

    return-void
.end method

.method public b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ja;->a:Lcom/ironsource/Fa;

    const-string v1, "Loading an ad while loading"

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 7

    .line 2
    iget-object v0, p0, Lcom/ironsource/Ja;->a:Lcom/ironsource/Fa;

    .line 4
    iget-object v2, p0, Lcom/ironsource/Ja;->b:Lcom/ironsource/L2;

    .line 5
    new-instance v3, Lcom/ironsource/f3$a;

    sget-object v1, Lcom/ironsource/f3$b$a;->a:Lcom/ironsource/f3$b$a;

    invoke-direct {v3, v1}, Lcom/ironsource/f3$a;-><init>(Lcom/ironsource/f3$b;)V

    .line 6
    iget-boolean v5, p0, Lcom/ironsource/Ja;->c:Z

    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    .line 7
    invoke-virtual/range {v0 .. v6}, Lcom/ironsource/Fa;->a(Lcom/ironsource/mediationsdk/logger/IronSourceError;Lcom/ironsource/L2;Lcom/ironsource/f3;ZZLjava/lang/Long;)V

    return-void
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Ja;->b:Lcom/ironsource/L2;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/Ja;->a:Lcom/ironsource/Fa;

    new-instance v1, Lcom/ironsource/Ha;

    invoke-direct {v1, v0}, Lcom/ironsource/Ha;-><init>(Lcom/ironsource/Fa;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public d()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/ironsource/Ja;->c:Z

    return-void
.end method

.method public f()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/ironsource/Ja;->c:Z

    return-void
.end method
