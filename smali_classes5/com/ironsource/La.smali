.class public final Lcom/ironsource/La;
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

.field private f:Lcom/ironsource/pb;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/ironsource/pb<",
            "Lcom/unity3d/mediation/LevelPlayAdInfo;",
            ">;"
        }
    .end annotation
.end field

.field private g:Lcom/ironsource/Kf$a;


# direct methods
.method public static synthetic $r8$lambda$cx3cJeXIkEvY_7907_Xhforaho4(Lcom/ironsource/La;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/ironsource/La;->a(Lcom/ironsource/La;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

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
    iput-object p1, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    .line 3
    iput-object p2, p0, Lcom/ironsource/La;->b:Lcom/ironsource/L2;

    .line 4
    iput-object p3, p0, Lcom/ironsource/La;->c:Lcom/ironsource/L2;

    .line 5
    iput-wide p4, p0, Lcom/ironsource/La;->d:J

    .line 6
    iput-boolean p6, p0, Lcom/ironsource/La;->e:Z

    .line 12
    invoke-direct {p0}, Lcom/ironsource/La;->g()V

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

    .line 13
    invoke-direct/range {v0 .. v6}, Lcom/ironsource/La;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Lcom/ironsource/L2;JZ)V

    return-void
.end method

.method private static final a(Lcom/ironsource/La;)Lkotlin/Unit;
    .locals 1

    const-string v0, "$this$weakScheduleOnLevelPlay"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-direct {p0}, Lcom/ironsource/La;->e()V

    .line 39
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final a(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 9

    .line 20
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->o()Lcom/ironsource/o4;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/o4;->a()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ironsource/La;->d:J

    sub-long/2addr v0, v2

    .line 21
    iget-object v2, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    .line 23
    iget-object v4, p0, Lcom/ironsource/La;->b:Lcom/ironsource/L2;

    .line 25
    new-instance v5, Lcom/ironsource/f3$c;

    .line 26
    sget-object v3, Lcom/ironsource/f3$d$g;->a:Lcom/ironsource/f3$d$g;

    .line 27
    invoke-direct {v5, v0, v1, v3}, Lcom/ironsource/f3$c;-><init>(JLcom/ironsource/f3$d;)V

    .line 29
    iget-boolean v6, p0, Lcom/ironsource/La;->e:Z

    .line 31
    iget-wide v0, p0, Lcom/ironsource/La;->d:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/4 v7, 0x0

    move-object v3, p1

    .line 32
    invoke-virtual/range {v2 .. v8}, Lcom/ironsource/Fa;->a(Lcom/ironsource/mediationsdk/logger/IronSourceError;Lcom/ironsource/L2;Lcom/ironsource/f3;ZZLjava/lang/Long;)V

    return-void
.end method

.method private final a(Lcom/ironsource/pb;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/pb<",
            "Lcom/unity3d/mediation/LevelPlayAdInfo;",
            ">;)V"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/ironsource/La;->f:Lcom/ironsource/pb;

    if-eqz v0, :cond_0

    .line 34
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    invoke-static {p1}, Lcom/ironsource/Ma;->a(Lcom/ironsource/pb;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received excessive load "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " while reloading"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void

    .line 37
    :cond_0
    iput-object p1, p0, Lcom/ironsource/La;->f:Lcom/ironsource/pb;

    return-void
.end method

.method private final a(Lcom/unity3d/mediation/LevelPlayAdInfo;)V
    .locals 9

    .line 6
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->o()Lcom/ironsource/o4;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/o4;->a()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ironsource/La;->d:J

    sub-long/2addr v0, v2

    .line 7
    new-instance v3, Lcom/ironsource/v0;

    iget-object v2, p0, Lcom/ironsource/La;->c:Lcom/ironsource/L2;

    invoke-direct {v3, v2, p1}, Lcom/ironsource/v0;-><init>(Lcom/ironsource/r0;Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    .line 8
    iget-object v2, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    .line 10
    iget-object v4, p0, Lcom/ironsource/La;->c:Lcom/ironsource/L2;

    .line 11
    iget-object v5, p0, Lcom/ironsource/La;->b:Lcom/ironsource/L2;

    .line 13
    new-instance v6, Lcom/ironsource/f3$c;

    .line 14
    sget-object p1, Lcom/ironsource/f3$d$h;->a:Lcom/ironsource/f3$d$h;

    .line 15
    invoke-direct {v6, v0, v1, p1}, Lcom/ironsource/f3$c;-><init>(JLcom/ironsource/f3$d;)V

    .line 18
    iget-wide v0, p0, Lcom/ironsource/La;->d:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/4 v7, 0x0

    .line 19
    invoke-virtual/range {v2 .. v8}, Lcom/ironsource/Fa;->a(Lcom/ironsource/v0;Lcom/ironsource/L2;Lcom/ironsource/L2;Lcom/ironsource/f3;ZLjava/lang/Long;)V

    return-void
.end method

.method private final e()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/ironsource/La;->f:Lcom/ironsource/pb;

    if-nez v0, :cond_0

    .line 4
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    .line 5
    new-instance v8, Lcom/ironsource/Na;

    .line 7
    iget-object v3, p0, Lcom/ironsource/La;->b:Lcom/ironsource/L2;

    .line 8
    iget-object v4, p0, Lcom/ironsource/La;->c:Lcom/ironsource/L2;

    .line 9
    iget-wide v5, p0, Lcom/ironsource/La;->d:J

    .line 10
    iget-boolean v7, p0, Lcom/ironsource/La;->e:Z

    move-object v1, v8

    move-object v2, v0

    .line 11
    invoke-direct/range {v1 .. v7}, Lcom/ironsource/Na;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Lcom/ironsource/L2;JZ)V

    .line 12
    invoke-virtual {v0, v8}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    goto :goto_0

    .line 20
    :cond_0
    instance-of v1, v0, Lcom/ironsource/pb$b;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/ironsource/pb$b;

    invoke-virtual {v0}, Lcom/ironsource/pb$b;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/unity3d/mediation/LevelPlayAdInfo;

    invoke-direct {p0, v0}, Lcom/ironsource/La;->a(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    goto :goto_0

    .line 21
    :cond_1
    instance-of v1, v0, Lcom/ironsource/pb$a;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/ironsource/pb$a;

    invoke-virtual {v0}, Lcom/ironsource/pb$a;->b()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ironsource/La;->a(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    :goto_0
    return-void

    .line 22
    :cond_2
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
.end method

.method private final g()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->n()Lcom/ironsource/Kf;

    move-result-object v0

    .line 3
    sget-object v1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;

    iget-object v1, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    invoke-virtual {v1}, Lcom/ironsource/Fa;->k()J

    move-result-wide v1

    sget-object v3, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;

    invoke-static {v1, v2, v3}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide v1

    new-instance v3, Lcom/ironsource/La$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/ironsource/La$$ExternalSyntheticLambda0;-><init>()V

    .line 4
    invoke-interface {v0, p0, v1, v2, v3}, Lcom/ironsource/Kf;->a(Ljava/lang/Object;JLkotlin/jvm/functions/Function1;)Lcom/ironsource/Kf$a;

    move-result-object v0

    .line 5
    iput-object v0, p0, Lcom/ironsource/La;->g:Lcom/ironsource/Kf$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 3

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/ironsource/v0;->c()Lcom/unity3d/mediation/LevelPlayAdInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3
    new-instance v0, Lcom/ironsource/pb$b;

    invoke-direct {v0, p1}, Lcom/ironsource/pb$b;-><init>(Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/ironsource/La;->a(Lcom/ironsource/pb;)V

    goto :goto_0

    .line 5
    :cond_0
    new-instance p1, Lcom/ironsource/pb$a;

    new-instance v0, Lcom/ironsource/mediationsdk/logger/IronSourceError;

    const/4 v1, 0x0

    const-string v2, "Missing ad info"

    invoke-direct {v0, v1, v2}, Lcom/ironsource/mediationsdk/logger/IronSourceError;-><init>(ILjava/lang/String;)V

    invoke-direct {p1, v0}, Lcom/ironsource/pb$a;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    invoke-direct {p0, p1}, Lcom/ironsource/La;->a(Lcom/ironsource/pb;)V

    :goto_0
    return-void
.end method

.method public b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    const-string v1, "Loading an ad while reloading"

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 2

    if-nez p1, :cond_0

    .line 2
    new-instance p1, Lcom/ironsource/mediationsdk/logger/IronSourceError;

    const/4 v0, 0x0

    const-string v1, "Unknown error"

    invoke-direct {p1, v0, v1}, Lcom/ironsource/mediationsdk/logger/IronSourceError;-><init>(ILjava/lang/String;)V

    .line 3
    :cond_0
    new-instance v0, Lcom/ironsource/pb$a;

    invoke-direct {v0, p1}, Lcom/ironsource/pb$a;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    invoke-direct {p0, v0}, Lcom/ironsource/La;->a(Lcom/ironsource/pb;)V

    return-void
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/La;->g:Lcom/ironsource/Kf$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Kf$a;->a()V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/ironsource/La;->b:Lcom/ironsource/L2;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/La;->c:Lcom/ironsource/L2;

    invoke-virtual {v0, v1}, Lcom/ironsource/r0;->a(Z)V

    .line 4
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    new-instance v1, Lcom/ironsource/Ha;

    invoke-direct {v1, v0}, Lcom/ironsource/Ha;-><init>(Lcom/ironsource/Fa;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public d()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/La;->g:Lcom/ironsource/Kf$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Kf$a;->a()V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    .line 3
    new-instance v1, Lcom/ironsource/Ka;

    iget-object v2, p0, Lcom/ironsource/La;->b:Lcom/ironsource/L2;

    invoke-direct {v1, v0, v2}, Lcom/ironsource/Ka;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;)V

    .line 4
    invoke-virtual {v0, v1}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method

.method public f()V
    .locals 11

    .line 1
    iget-object v9, p0, Lcom/ironsource/La;->a:Lcom/ironsource/Fa;

    .line 2
    new-instance v10, Lcom/ironsource/La;

    .line 4
    iget-object v2, p0, Lcom/ironsource/La;->b:Lcom/ironsource/L2;

    .line 5
    iget-object v3, p0, Lcom/ironsource/La;->c:Lcom/ironsource/L2;

    .line 6
    invoke-virtual {v9}, Lcom/ironsource/Fa;->o()Lcom/ironsource/o4;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/o4;->a()J

    move-result-wide v4

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v0, v10

    move-object v1, v9

    .line 7
    invoke-direct/range {v0 .. v8}, Lcom/ironsource/La;-><init>(Lcom/ironsource/Fa;Lcom/ironsource/L2;Lcom/ironsource/L2;JZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 8
    invoke-virtual {v9, v10}, Lcom/ironsource/Fa;->a(Lcom/ironsource/Oa;)V

    return-void
.end method
