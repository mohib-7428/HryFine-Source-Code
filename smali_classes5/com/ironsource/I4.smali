.class public final Lcom/ironsource/I4;
.super Lcom/ironsource/Zg;
.source "SourceFile"


# instance fields
.field private final d:Lcom/ironsource/Zc;

.field private final e:Lcom/ironsource/Tg;


# direct methods
.method public constructor <init>(Lcom/ironsource/U0;Lcom/ironsource/Zc;Lcom/ironsource/Tg;)V
    .locals 1

    const-string v0, "adTools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outcomeReporter"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "waterfallInstances"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/ironsource/Zg;-><init>(Lcom/ironsource/q0;Lcom/ironsource/Zc;)V

    .line 2
    iput-object p2, p0, Lcom/ironsource/I4;->d:Lcom/ironsource/Zc;

    .line 3
    iput-object p3, p0, Lcom/ironsource/I4;->e:Lcom/ironsource/Tg;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public a(Lcom/ironsource/B;)V
    .locals 1

    .line 1
    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/ironsource/B;)V
    .locals 2

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/I4;->d:Lcom/ironsource/Zc;

    iget-object v1, p0, Lcom/ironsource/I4;->e:Lcom/ironsource/Tg;

    invoke-virtual {v1}, Lcom/ironsource/Tg;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Lcom/ironsource/Zc;->a(Ljava/util/List;Lcom/ironsource/B;)V

    return-void
.end method

.method public c(Lcom/ironsource/B;)V
    .locals 1

    const-string v0, "instanceToShow"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
