.class public final Lcom/ironsource/Na;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Oa;


# instance fields
.field private final a:Lcom/ironsource/Fa;

.field private final b:Lcom/ironsource/L2;

.field private final c:Lcom/ironsource/L2;

.field private final d:J

.field private final e:Z


# direct methods
.method public constructor <init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Lcom/ironsource/L2;JZ)V
    .locals 1

    const-string/jumbo v0, "strategy"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentAdUnit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reloadingAdUnit"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    .line 3
    iput-object p2, p0, Lcom/ironsource/Na;->b:Lcom/ironsource/L2;

    .line 4
    iput-object p3, p0, Lcom/ironsource/Na;->c:Lcom/ironsource/L2;

    .line 5
    iput-wide p4, p0, Lcom/ironsource/Na;->d:J

    .line 6
    iput-boolean p6, p0, Lcom/ironsource/Na;->e:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Lcom/ironsource/L2;JZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_0

    const/4 p6, 0x1

    :cond_0
    move v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    .line 7
    invoke-direct/range {v0 .. v6}, Lcom/ironsource/Na;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Lcom/ironsource/L2;JZ)V

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 9

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->o()Lcom/ironsource/o4;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/o4;->a()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ironsource/Na;->d:J

    sub-long/2addr v0, v2

    .line 3
    new-instance v6, Lcom/ironsource/f3$c;

    .line 4
    sget-object v2, Lcom/ironsource/f3$d$d;->a:Lcom/ironsource/f3$d$d;

    .line 5
    invoke-direct {v6, v0, v1, v2}, Lcom/ironsource/f3$c;-><init>(JLcom/ironsource/f3$d;)V

    .line 8
    iget-object v2, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    .line 10
    iget-object v4, p0, Lcom/ironsource/Na;->c:Lcom/ironsource/L2;

    .line 11
    iget-object v5, p0, Lcom/ironsource/Na;->b:Lcom/ironsource/L2;

    .line 14
    iget-wide v0, p0, Lcom/ironsource/Na;->d:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/4 v7, 0x0

    move-object v3, p1

    .line 15
    invoke-virtual/range {v2 .. v8}, Lcom/ironsource/Fa;->a(Lcom/ironsource/v0;Lcom/ironsource/L2;Lcom/ironsource/L2;Lcom/ironsource/f3;ZLjava/lang/Long;)V

    return-void
.end method

.method public b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    const-string v1, "Loading an ad while reloading after timer finished"

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 9

    .line 2
    iget-object v0, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->o()Lcom/ironsource/o4;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/o4;->a()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ironsource/Na;->d:J

    sub-long/2addr v0, v2

    .line 4
    new-instance v5, Lcom/ironsource/f3$c;

    .line 5
    sget-object v2, Lcom/ironsource/f3$d$c;->a:Lcom/ironsource/f3$d$c;

    .line 6
    invoke-direct {v5, v0, v1, v2}, Lcom/ironsource/f3$c;-><init>(JLcom/ironsource/f3$d;)V

    .line 9
    iget-object v2, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    .line 11
    iget-object v4, p0, Lcom/ironsource/Na;->b:Lcom/ironsource/L2;

    .line 13
    iget-boolean v6, p0, Lcom/ironsource/Na;->e:Z

    .line 15
    iget-wide v0, p0, Lcom/ironsource/Na;->d:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/4 v7, 0x0

    move-object v3, p1

    .line 16
    invoke-virtual/range {v2 .. v8}, Lcom/ironsource/Fa;->a(Lcom/ironsource/mediationsdk/logger/IronSourceError;Lcom/ironsource/L2;Lcom/ironsource/f3;ZZLjava/lang/Long;)V

    return-void
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/Na;->b:Lcom/ironsource/L2;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/Na;->c:Lcom/ironsource/L2;

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    new-instance v1, Lcom/ironsource/Ha;

    invoke-direct {v1, v0}, Lcom/ironsource/Ha;-><init>(Lcom/ironsource/Fa;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public d()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/Na;->a:Lcom/ironsource/Fa;

    .line 2
    new-instance v1, Lcom/ironsource/Ka;

    iget-object v2, p0, Lcom/ironsource/Na;->b:Lcom/ironsource/L2;

    invoke-direct {v1, v0, v2}, Lcom/ironsource/Ka;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;)V

    .line 3
    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public f()V
    .locals 0

    return-void
.end method
