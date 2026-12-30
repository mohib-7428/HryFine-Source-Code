.class public final Lcom/ironsource/Z5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/ma;


# instance fields
.field private final a:Lcom/ironsource/df;

.field private b:J


# direct methods
.method public constructor <init>(Lcom/ironsource/j7;Lcom/ironsource/df;)V
    .locals 1

    const-string v0, "applicationLifecycleService"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "task"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p2, p0, Lcom/ironsource/Z5;->a:Lcom/ironsource/df;

    .line 9
    invoke-interface {p1, p0}, Lcom/ironsource/P1;->a(Lcom/ironsource/ma;)V

    .line 11
    invoke-direct {p0}, Lcom/ironsource/Z5;->f()V

    return-void
.end method

.method private final e()J
    .locals 4

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ironsource/Z5;->b:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private final f()V
    .locals 2

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/ironsource/Z5;->b:J

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/Z5;->a:Lcom/ironsource/df;

    invoke-direct {p0}, Lcom/ironsource/Z5;->e()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/df;->a(Ljava/lang/Long;)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/Z5;->a:Lcom/ironsource/df;

    invoke-virtual {v0}, Lcom/ironsource/df;->run()V

    return-void
.end method

.method public b()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/ironsource/Z5;->f()V

    return-void
.end method

.method public c()V
    .locals 0

    return-void
.end method

.method public d()V
    .locals 0

    return-void
.end method
