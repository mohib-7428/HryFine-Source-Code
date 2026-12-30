.class public Lcom/ironsource/Df;
.super Lcom/ironsource/Zg;
.source "SourceFile"


# instance fields
.field private final d:Lcom/ironsource/Zc;

.field private final e:Lcom/ironsource/Tg;

.field private final f:Lcom/ironsource/H;


# direct methods
.method public constructor <init>(Lcom/ironsource/U0;Lcom/ironsource/Zc;Lcom/ironsource/Tg;Lcom/ironsource/H;)V
    .locals 1

    const-string v0, "adTools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outcomeReporter"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "waterfallInstances"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adInstanceLoadStrategy"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/ironsource/Zg;-><init>(Lcom/ironsource/q0;Lcom/ironsource/Zc;)V

    .line 2
    iput-object p2, p0, Lcom/ironsource/Df;->d:Lcom/ironsource/Zc;

    .line 3
    iput-object p3, p0, Lcom/ironsource/Df;->e:Lcom/ironsource/Tg;

    .line 4
    iput-object p4, p0, Lcom/ironsource/Df;->f:Lcom/ironsource/H;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 7
    iget-object v0, p0, Lcom/ironsource/Df;->f:Lcom/ironsource/H;

    invoke-virtual {v0}, Lcom/ironsource/H;->c()Lcom/ironsource/H$c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/H$c;->a()Lcom/ironsource/B;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9
    iget-object v1, p0, Lcom/ironsource/Df;->d:Lcom/ironsource/Zc;

    iget-object v2, p0, Lcom/ironsource/Df;->e:Lcom/ironsource/Tg;

    invoke-virtual {v2}, Lcom/ironsource/Tg;->b()Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Lcom/ironsource/Zc;->a(Ljava/util/List;Lcom/ironsource/B;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/ironsource/B;)V
    .locals 2

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/Df;->f:Lcom/ironsource/H;

    invoke-virtual {v0, p1}, Lcom/ironsource/H;->a(Lcom/ironsource/B;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/ironsource/Df;->d:Lcom/ironsource/Zc;

    iget-object v1, p0, Lcom/ironsource/Df;->e:Lcom/ironsource/Tg;

    invoke-virtual {v1}, Lcom/ironsource/Tg;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/ironsource/Zc;->a(Ljava/util/List;Lcom/ironsource/B;)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/ironsource/Df;->f:Lcom/ironsource/H;

    invoke-virtual {p1}, Lcom/ironsource/H;->a()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 4
    iget-object p1, p0, Lcom/ironsource/Df;->f:Lcom/ironsource/H;

    invoke-virtual {p1}, Lcom/ironsource/H;->c()Lcom/ironsource/H$c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/H$c;->a()Lcom/ironsource/B;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 6
    iget-object v0, p0, Lcom/ironsource/Df;->d:Lcom/ironsource/Zc;

    iget-object v1, p0, Lcom/ironsource/Df;->e:Lcom/ironsource/Tg;

    invoke-virtual {v1}, Lcom/ironsource/Tg;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/ironsource/Zc;->a(Ljava/util/List;Lcom/ironsource/B;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public b(Lcom/ironsource/B;)V
    .locals 1

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public c(Lcom/ironsource/B;)V
    .locals 2

    const-string v0, "instanceToShow"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/Df;->d:Lcom/ironsource/Zc;

    iget-object v1, p0, Lcom/ironsource/Df;->e:Lcom/ironsource/Tg;

    invoke-virtual {v1}, Lcom/ironsource/Tg;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/ironsource/Zc;->a(Ljava/util/List;Lcom/ironsource/B;)V

    return-void
.end method
