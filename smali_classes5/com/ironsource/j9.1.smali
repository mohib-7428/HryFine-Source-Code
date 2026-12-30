.class public final Lcom/ironsource/j9;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final a:Lcom/ironsource/Le;

.field private final b:Ljava/lang/Runnable;

.field private final c:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/ironsource/se;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final d:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/ironsource/ue;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Lcom/ironsource/Kf;

.field private final f:Lcom/ironsource/k9;

.field private final g:Landroid/content/Context;

.field private h:Lcom/ironsource/Kf$a;

.field private i:Lcom/ironsource/environment/NetworkStateReceiver;

.field private j:Z

.field private k:Z


# direct methods
.method public static synthetic $r8$lambda$isYoCm4dmxEmxvgry5xM_OczuNY(Lcom/ironsource/j9;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/j9;->a(Lcom/ironsource/j9;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$uLcRZsm3BTIH7_ajbotTT66Ej3A(Lcom/ironsource/j9;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/ironsource/j9;->a(Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/ironsource/Le;Ljava/lang/Runnable;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/ironsource/Kf;Lcom/ironsource/k9;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/ironsource/Le;",
            "Ljava/lang/Runnable;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/ironsource/se;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/ironsource/ue;",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/ironsource/Kf;",
            "Lcom/ironsource/k9;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "tools"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attempt"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSucceeded"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onExhausted"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "taskScheduler"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "policy"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, Lcom/ironsource/j9;->a:Lcom/ironsource/Le;

    .line 4
    iput-object p3, p0, Lcom/ironsource/j9;->b:Ljava/lang/Runnable;

    .line 5
    iput-object p4, p0, Lcom/ironsource/j9;->c:Lkotlin/jvm/functions/Function1;

    .line 6
    iput-object p5, p0, Lcom/ironsource/j9;->d:Lkotlin/jvm/functions/Function1;

    .line 7
    iput-object p6, p0, Lcom/ironsource/j9;->e:Lcom/ironsource/Kf;

    .line 8
    iput-object p7, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    .line 10
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/j9;->g:Landroid/content/Context;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/ironsource/Le;Ljava/lang/Runnable;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/ironsource/Kf;Lcom/ironsource/k9;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 15

    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_0

    .line 11
    new-instance v0, Lcom/ironsource/k9;

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/ironsource/k9;-><init>(IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v14, v0

    goto :goto_0

    :cond_0
    move-object/from16 v14, p7

    :goto_0
    move-object v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    move-object/from16 v13, p6

    .line 12
    invoke-direct/range {v7 .. v14}, Lcom/ironsource/j9;-><init>(Landroid/content/Context;Lcom/ironsource/Le;Ljava/lang/Runnable;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/ironsource/Kf;Lcom/ironsource/k9;)V

    return-void
.end method

.method private static final a(Lcom/ironsource/j9;Z)V
    .locals 1

    .line 24
    iget-boolean v0, p0, Lcom/ironsource/j9;->j:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 27
    iput-boolean p1, p0, Lcom/ironsource/j9;->j:Z

    .line 28
    invoke-direct {p0}, Lcom/ironsource/j9;->f()V

    .line 29
    iget-object p1, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    invoke-virtual {p1}, Lcom/ironsource/k9;->e()V

    .line 30
    iget-object p1, p0, Lcom/ironsource/j9;->a:Lcom/ironsource/Le;

    invoke-interface {p1}, Lcom/ironsource/Le;->e()V

    .line 31
    iget-object p0, p0, Lcom/ironsource/j9;->b:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_1
    :goto_0
    return-void
.end method

.method private final a(Z)V
    .locals 2

    .line 23
    iget-object v0, p0, Lcom/ironsource/j9;->a:Lcom/ironsource/Le;

    new-instance v1, Lcom/ironsource/j9$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/ironsource/j9$$ExternalSyntheticLambda1;-><init>(Lcom/ironsource/j9;Z)V

    invoke-interface {v0, v1}, Lcom/ironsource/Le;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method private final c()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/ironsource/j9;->k:Z

    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/ironsource/j9;->j:Z

    .line 3
    iget-object v0, p0, Lcom/ironsource/j9;->h:Lcom/ironsource/Kf$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Kf$a;->a()V

    :cond_0
    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lcom/ironsource/j9;->h:Lcom/ironsource/Kf$a;

    .line 5
    invoke-direct {p0}, Lcom/ironsource/j9;->f()V

    return-void
.end method

.method private final f()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/ironsource/j9;->i:Lcom/ironsource/environment/NetworkStateReceiver;

    if-eqz v0, :cond_0

    .line 2
    iget-object v1, p0, Lcom/ironsource/j9;->a:Lcom/ironsource/Le;

    iget-object v2, p0, Lcom/ironsource/j9;->g:Landroid/content/Context;

    const-string v3, "appContext"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v2, v0}, Lcom/ironsource/Le;->a(Landroid/content/Context;Lcom/ironsource/environment/NetworkStateReceiver;)V

    const/4 v0, 0x0

    .line 3
    iput-object v0, p0, Lcom/ironsource/j9;->i:Lcom/ironsource/environment/NetworkStateReceiver;

    :cond_0
    return-void
.end method

.method private final g()V
    .locals 3

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lcom/ironsource/j9;->j:Z

    .line 2
    iget-object v0, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    const-string v1, "noInternetConnection"

    invoke-virtual {v0, v1}, Lcom/ironsource/k9;->a(Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Lcom/ironsource/j9;->a:Lcom/ironsource/Le;

    iget-object v1, p0, Lcom/ironsource/j9;->g:Landroid/content/Context;

    const-string v2, "appContext"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lcom/ironsource/j9$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/ironsource/j9$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/j9;)V

    invoke-interface {v0, v1, v2}, Lcom/ironsource/Le;->a(Landroid/content/Context;Lcom/ironsource/Gc;)Lcom/ironsource/environment/NetworkStateReceiver;

    move-result-object v0

    .line 5
    iput-object v0, p0, Lcom/ironsource/j9;->i:Lcom/ironsource/environment/NetworkStateReceiver;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Lcom/ironsource/j9;->j:Z

    .line 9
    iget-object v0, p0, Lcom/ironsource/j9;->b:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    invoke-virtual {v0}, Lcom/ironsource/k9;->c()I

    move-result v0

    return v0
.end method

.method public final a(Lcom/ironsource/se;)V
    .locals 1

    const-string v0, "sdkConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-boolean v0, p0, Lcom/ironsource/j9;->k:Z

    if-eqz v0, :cond_0

    return-void

    .line 5
    :cond_0
    invoke-direct {p0}, Lcom/ironsource/j9;->c()V

    .line 6
    iget-object v0, p0, Lcom/ironsource/j9;->c:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final a(Lcom/ironsource/ue;)V
    .locals 4

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iget-boolean v0, p0, Lcom/ironsource/j9;->k:Z

    if-eqz v0, :cond_0

    return-void

    .line 10
    :cond_0
    iget-object v0, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    invoke-virtual {v0, p1}, Lcom/ironsource/k9;->a(Lcom/ironsource/ue;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 11
    invoke-direct {p0}, Lcom/ironsource/j9;->c()V

    .line 12
    iget-object v0, p0, Lcom/ironsource/j9;->d:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 15
    :cond_1
    iget-object v0, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    invoke-virtual {v0, p1}, Lcom/ironsource/k9;->b(Lcom/ironsource/ue;)Lcom/ironsource/Ud;

    move-result-object v0

    .line 16
    instance-of v1, v0, Lcom/ironsource/Ud$b;

    if-eqz v1, :cond_2

    .line 17
    iget-object p1, p0, Lcom/ironsource/j9;->e:Lcom/ironsource/Kf;

    iget-object v1, p0, Lcom/ironsource/j9;->b:Ljava/lang/Runnable;

    check-cast v0, Lcom/ironsource/Ud$b;

    invoke-virtual {v0}, Lcom/ironsource/Ud$b;->b()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Lcom/ironsource/Kf;->b(Ljava/lang/Runnable;J)Lcom/ironsource/Kf$a;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/j9;->h:Lcom/ironsource/Kf$a;

    goto :goto_0

    .line 19
    :cond_2
    sget-object v1, Lcom/ironsource/Ud$a;->a:Lcom/ironsource/Ud$a;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 20
    invoke-direct {p0}, Lcom/ironsource/j9;->c()V

    .line 21
    iget-object v0, p0, Lcom/ironsource/j9;->d:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void

    .line 22
    :cond_3
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1
.end method

.method public final b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    invoke-virtual {v0}, Lcom/ironsource/k9;->d()Z

    move-result v0

    return v0
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/j9;->f:Lcom/ironsource/k9;

    invoke-virtual {v0}, Lcom/ironsource/k9;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final e()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/ironsource/j9;->a:Lcom/ironsource/Le;

    iget-object v1, p0, Lcom/ironsource/j9;->g:Landroid/content/Context;

    const-string v2, "appContext"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/ironsource/Le;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/ironsource/j9;->b:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 4
    :cond_0
    invoke-direct {p0}, Lcom/ironsource/j9;->g()V

    :goto_0
    return-void
.end method
