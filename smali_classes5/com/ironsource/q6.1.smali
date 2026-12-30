.class public final Lcom/ironsource/q6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/j6;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/q6$a;,
        Lcom/ironsource/q6$b;,
        Lcom/ironsource/q6$c;
    }
.end annotation


# instance fields
.field private final a:Lcom/ironsource/Mb;

.field private final b:Lcom/ironsource/U0;

.field private final c:Lcom/ironsource/y0;

.field private d:Lcom/ironsource/t6;

.field private final e:Lcom/ironsource/Y8;

.field private final f:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/ironsource/C;",
            "Lcom/ironsource/I;",
            "Lcom/ironsource/i6;",
            ">;"
        }
    .end annotation
.end field

.field private final g:Lcom/ironsource/Kf;

.field private final h:Lcom/ironsource/o4;

.field private i:Lcom/ironsource/k6;

.field private j:Lcom/ironsource/q6$b;

.field private k:Lcom/ironsource/q6$a;

.field private final l:Lcom/ironsource/Og;

.field private m:Lcom/ironsource/Kf$a;

.field private n:Ljava/lang/Long;


# direct methods
.method public static synthetic $r8$lambda$NFB4-zBOwvt2MGTSn9XRQYay-ro(JLcom/ironsource/q6;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ironsource/q6;->a(JLcom/ironsource/q6;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pwf8eRgfHeVmzmvoYO-YrXvJ2wQ(Lcom/ironsource/q6;Lcom/ironsource/C;Lcom/ironsource/I;)Lcom/ironsource/B;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ironsource/q6;->b(Lcom/ironsource/q6;Lcom/ironsource/C;Lcom/ironsource/I;)Lcom/ironsource/B;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/ironsource/Mb;Lcom/ironsource/U0;Lcom/ironsource/y0;Lcom/ironsource/t6;Lcom/ironsource/Y8;Lcom/ironsource/Qg;Lkotlin/jvm/functions/Function2;Lcom/ironsource/Kf;Lcom/ironsource/o4;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ironsource/Mb;",
            "Lcom/ironsource/U0;",
            "Lcom/ironsource/y0;",
            "Lcom/ironsource/t6;",
            "Lcom/ironsource/Y8;",
            "Lcom/ironsource/Qg;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/ironsource/C;",
            "-",
            "Lcom/ironsource/I;",
            "Lcom/ironsource/i6;",
            ">;",
            "Lcom/ironsource/Kf;",
            "Lcom/ironsource/o4;",
            ")V"
        }
    .end annotation

    const-string v0, "mediationServices"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitTools"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitData"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fullscreenListener"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "impressionDataListenerHolder"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "taskScheduler"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentTimeProvider"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    .line 3
    iput-object p2, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    .line 4
    iput-object p3, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    .line 5
    iput-object p4, p0, Lcom/ironsource/q6;->d:Lcom/ironsource/t6;

    .line 6
    iput-object p5, p0, Lcom/ironsource/q6;->e:Lcom/ironsource/Y8;

    .line 8
    iput-object p7, p0, Lcom/ironsource/q6;->f:Lkotlin/jvm/functions/Function2;

    .line 9
    iput-object p8, p0, Lcom/ironsource/q6;->g:Lcom/ironsource/Kf;

    .line 10
    iput-object p9, p0, Lcom/ironsource/q6;->h:Lcom/ironsource/o4;

    .line 15
    invoke-direct {p0, p6}, Lcom/ironsource/q6;->a(Lcom/ironsource/Qg;)Lcom/ironsource/Og;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ironsource/Mb;Lcom/ironsource/U0;Lcom/ironsource/y0;Lcom/ironsource/t6;Lcom/ironsource/Y8;Lcom/ironsource/Qg;Lkotlin/jvm/functions/Function2;Lcom/ironsource/Kf;Lcom/ironsource/o4;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 13

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v9, v2

    goto :goto_0

    :cond_0
    move-object/from16 v9, p6

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    move-object v10, v2

    goto :goto_1

    :cond_1
    move-object/from16 v10, p7

    :goto_1
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_2

    .line 16
    new-instance v1, Lcom/ironsource/Jf;

    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lcom/ironsource/Jf;-><init>(Lcom/ironsource/Mf;Lcom/ironsource/kg;Lcom/ironsource/kg;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v11, v1

    goto :goto_2

    :cond_2
    move-object/from16 v11, p8

    :goto_2
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_3

    .line 17
    new-instance v0, Lcom/ironsource/o4$a;

    invoke-direct {v0}, Lcom/ironsource/o4$a;-><init>()V

    move-object v12, v0

    goto :goto_3

    :cond_3
    move-object/from16 v12, p9

    :goto_3
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    .line 18
    invoke-direct/range {v3 .. v12}, Lcom/ironsource/q6;-><init>(Lcom/ironsource/Mb;Lcom/ironsource/U0;Lcom/ironsource/y0;Lcom/ironsource/t6;Lcom/ironsource/Y8;Lcom/ironsource/Qg;Lkotlin/jvm/functions/Function2;Lcom/ironsource/Kf;Lcom/ironsource/o4;)V

    return-void
.end method

.method private final a(Lcom/ironsource/Qg;)Lcom/ironsource/Og;
    .locals 7

    .line 42
    invoke-direct {p0}, Lcom/ironsource/q6;->a()Lcom/ironsource/Wg;

    move-result-object v4

    if-eqz p1, :cond_0

    .line 44
    invoke-interface {p1, v4, p0}, Lcom/ironsource/Qg;->a(Lcom/ironsource/Wg;Lcom/ironsource/F;)Lcom/ironsource/Og;

    move-result-object p1

    return-object p1

    .line 46
    :cond_0
    sget-object p1, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {p1}, Lcom/ironsource/Mb$a;->c()Lcom/ironsource/Mb;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/Mb;->h()Lcom/ironsource/y7;

    move-result-object p1

    invoke-interface {p1}, Lcom/ironsource/p5;->v()Z

    move-result v3

    .line 47
    new-instance p1, Lcom/ironsource/Og;

    .line 48
    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    .line 49
    iget-object v2, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    .line 52
    invoke-direct {p0}, Lcom/ironsource/q6;->f()Lcom/ironsource/Ad;

    move-result-object v5

    move-object v0, p1

    move-object v6, p0

    .line 53
    invoke-direct/range {v0 .. v6}, Lcom/ironsource/Og;-><init>(Lcom/ironsource/U0;Lcom/ironsource/y0;ZLcom/ironsource/Wg;Lcom/ironsource/Ad;Lcom/ironsource/F;)V

    return-object p1
.end method

.method private final a()Lcom/ironsource/Wg;
    .locals 1

    .line 54
    new-instance v0, Lcom/ironsource/q6$d;

    invoke-direct {v0, p0}, Lcom/ironsource/q6$d;-><init>(Lcom/ironsource/q6;)V

    return-object v0
.end method

.method private final a(Lcom/ironsource/C;Lcom/ironsource/I;)Lcom/ironsource/i6;
    .locals 4

    .line 39
    new-instance v0, Lcom/ironsource/i6;

    .line 40
    new-instance v1, Lcom/ironsource/U0;

    iget-object v2, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    sget-object v3, Lcom/ironsource/F0$b;->b:Lcom/ironsource/F0$b;

    invoke-direct {v1, v2, v3}, Lcom/ironsource/U0;-><init>(Lcom/ironsource/U0;Lcom/ironsource/F0$b;)V

    .line 41
    invoke-direct {v0, v1, p1, p2}, Lcom/ironsource/i6;-><init>(Lcom/ironsource/U0;Lcom/ironsource/C;Lcom/ironsource/I;)V

    return-object v0
.end method

.method public static final synthetic a(Lcom/ironsource/q6;Lcom/ironsource/C;Lcom/ironsource/I;)Lcom/ironsource/i6;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/ironsource/q6;->a(Lcom/ironsource/C;Lcom/ironsource/I;)Lcom/ironsource/i6;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic a(Lcom/ironsource/q6;)Lcom/ironsource/y0;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    return-object p0
.end method

.method private static final a(JLcom/ironsource/q6;)Lkotlin/Unit;
    .locals 1

    const-string v0, "$this$weakScheduleOnLevelPlay"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    iget-object v0, p2, Lcom/ironsource/q6;->j:Lcom/ironsource/q6$b;

    if-eqz v0, :cond_0

    invoke-interface {v0, p2}, Lcom/ironsource/q6$b;->a(Lcom/ironsource/q6;)V

    .line 56
    :cond_0
    iget-object p2, p2, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    new-instance v0, Lcom/ironsource/U4$a;

    invoke-direct {v0, p0, p1}, Lcom/ironsource/U4$a;-><init>(J)V

    invoke-virtual {p2, v0}, Lcom/ironsource/Og;->a(Lcom/ironsource/U4;)V

    .line 57
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final a(Lcom/ironsource/Rd;)V
    .locals 1

    .line 82
    sget-object v0, Lcom/ironsource/Rd;->b:Lcom/ironsource/Rd;

    if-eq p1, v0, :cond_0

    .line 83
    sget-object v0, Lcom/ironsource/Rd;->c:Lcom/ironsource/Rd;

    if-ne p1, v0, :cond_1

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {v0}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/z5;->h()Lcom/ironsource/ug;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ironsource/ug;->a(Lcom/ironsource/Rd;)V

    :cond_1
    return-void
.end method

.method private static final b(Lcom/ironsource/q6;Lcom/ironsource/C;Lcom/ironsource/I;)Lcom/ironsource/B;
    .locals 1

    const-string v0, "instanceData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adInstancePayload"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/q6;->f:Lkotlin/jvm/functions/Function2;

    if-nez v0, :cond_0

    new-instance v0, Lcom/ironsource/q6$e;

    invoke-direct {v0, p0}, Lcom/ironsource/q6$e;-><init>(Ljava/lang/Object;)V

    .line 3
    :cond_0
    invoke-interface {v0, p1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ironsource/i6;

    .line 4
    invoke-virtual {p1, p0}, Lcom/ironsource/B;->a(Lcom/ironsource/F;)V

    return-object p1
.end method

.method public static final synthetic b(Lcom/ironsource/q6;)Lcom/ironsource/U0;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    return-object p0
.end method

.method private final b()Lcom/unity3d/mediation/LevelPlay$AdFormat;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v0}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/h0;->e()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v0

    return-object v0
.end method

.method private final c()Ljava/lang/String;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v0}, Lcom/ironsource/y0;->l()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic c(Lcom/ironsource/q6;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic d(Lcom/ironsource/q6;)Lcom/ironsource/o4;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/ironsource/q6;->h:Lcom/ironsource/o4;

    return-object p0
.end method

.method public static final synthetic e(Lcom/ironsource/q6;)Lcom/ironsource/q6$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/ironsource/q6;->j:Lcom/ironsource/q6$b;

    return-object p0
.end method

.method private final f()Lcom/ironsource/Ad;
    .locals 2

    .line 2
    invoke-direct {p0}, Lcom/ironsource/q6;->b()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v0

    sget-object v1, Lcom/ironsource/q6$c;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    invoke-virtual {v0}, Lcom/ironsource/Mb;->G()Lcom/ironsource/zd;

    move-result-object v0

    goto :goto_0

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    invoke-virtual {v0}, Lcom/ironsource/Mb;->B()Lcom/ironsource/zd;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static final synthetic f(Lcom/ironsource/q6;)Ljava/lang/Long;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/ironsource/q6;->n:Ljava/lang/Long;

    return-object p0
.end method

.method private final g()Lcom/ironsource/pb;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/ironsource/pb<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {v0}, Lcom/ironsource/Og;->g()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lcom/ironsource/pb$a;

    .line 4
    new-instance v1, Lcom/ironsource/mediationsdk/logger/IronSourceError;

    const/16 v2, 0x1fd

    const-string/jumbo v3, "show called while ad unit is not ready to show"

    invoke-direct {v1, v2, v3}, Lcom/ironsource/mediationsdk/logger/IronSourceError;-><init>(ILjava/lang/String;)V

    .line 5
    invoke-direct {v0, v1}, Lcom/ironsource/pb$a;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-object v0

    .line 12
    :cond_0
    iget-object v0, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    invoke-virtual {v0}, Lcom/ironsource/Mb;->p()Lcom/ironsource/J7;

    move-result-object v0

    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/ironsource/q6;->b()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/ironsource/J7;->a(Ljava/lang/String;Lcom/unity3d/mediation/LevelPlay$AdFormat;)Lcom/ironsource/F3;

    move-result-object v0

    .line 13
    invoke-virtual {v0}, Lcom/ironsource/F3;->d()Z

    move-result v0

    const-string v1, " is capped"

    if-eqz v0, :cond_1

    .line 14
    new-instance v0, Lcom/ironsource/pb$a;

    .line 15
    new-instance v2, Lcom/ironsource/mediationsdk/logger/IronSourceError;

    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "placement "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x20c

    invoke-direct {v2, v3, v1}, Lcom/ironsource/mediationsdk/logger/IronSourceError;-><init>(ILjava/lang/String;)V

    .line 16
    invoke-direct {v0, v2}, Lcom/ironsource/pb$a;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-object v0

    .line 21
    :cond_1
    iget-object v0, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    invoke-virtual {v0}, Lcom/ironsource/Mb;->g()Lcom/ironsource/o7;

    move-result-object v0

    iget-object v2, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v2}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/ironsource/o7;->a(Ljava/lang/String;)Lcom/ironsource/F3;

    move-result-object v0

    .line 22
    invoke-virtual {v0}, Lcom/ironsource/F3;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 23
    new-instance v0, Lcom/ironsource/pb$a;

    .line 24
    new-instance v2, Lcom/ironsource/mediationsdk/logger/IronSourceError;

    .line 25
    iget-object v3, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v3}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v3

    invoke-virtual {v3}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "adUnitId "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x212

    .line 26
    invoke-direct {v2, v3, v1}, Lcom/ironsource/mediationsdk/logger/IronSourceError;-><init>(ILjava/lang/String;)V

    .line 27
    invoke-direct {v0, v2}, Lcom/ironsource/pb$a;-><init>(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-object v0

    .line 32
    :cond_2
    new-instance v0, Lcom/ironsource/pb$b;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-direct {v0, v1}, Lcom/ironsource/pb$b;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static final synthetic g(Lcom/ironsource/q6;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/ironsource/q6;->h()V

    return-void
.end method

.method private final h()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/ironsource/q6;->m:Lcom/ironsource/Kf$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Kf$a;->a()V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-direct {p0}, Lcom/ironsource/q6;->b()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/q0;->b(Lcom/unity3d/mediation/LevelPlay$AdFormat;)J

    move-result-wide v0

    .line 3
    sget-object v2, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    .line 4
    iget-object v3, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-direct {p0}, Lcom/ironsource/q6;->b()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "scheduling load expiration for "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ms"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v3, v4, v6, v5, v6}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 5
    invoke-virtual {v2, v3}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 8
    iget-object v2, p0, Lcom/ironsource/q6;->g:Lcom/ironsource/Kf;

    .line 10
    sget-object v3, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;

    sget-object v3, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;

    invoke-static {v0, v1, v3}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide v3

    .line 11
    new-instance v5, Lcom/ironsource/q6$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0, v1}, Lcom/ironsource/q6$$ExternalSyntheticLambda0;-><init>(J)V

    invoke-interface {v2, p0, v3, v4, v5}, Lcom/ironsource/Kf;->a(Ljava/lang/Object;JLkotlin/jvm/functions/Function1;)Lcom/ironsource/Kf$a;

    move-result-object v0

    .line 12
    iput-object v0, p0, Lcom/ironsource/q6;->m:Lcom/ironsource/Kf$a;

    return-void
.end method

.method private final i()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 3
    iget-object v1, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    .line 4
    invoke-virtual {v1}, Lcom/ironsource/Mb;->b()Lcom/ironsource/J7$a;

    move-result-object v1

    .line 5
    invoke-direct {p0}, Lcom/ironsource/q6;->b()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/ironsource/J7$a;->b(Ljava/lang/String;Lcom/unity3d/mediation/LevelPlay$AdFormat;)V

    .line 8
    iget-object v1, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    invoke-virtual {v1}, Lcom/ironsource/Mb;->p()Lcom/ironsource/J7;

    move-result-object v1

    invoke-direct {p0}, Lcom/ironsource/q6;->b()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lcom/ironsource/J7;->a(Ljava/lang/String;Lcom/unity3d/mediation/LevelPlay$AdFormat;)Lcom/ironsource/F3;

    move-result-object v1

    .line 9
    invoke-virtual {v1}, Lcom/ironsource/F3;->d()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 10
    iget-object v2, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {v2}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ironsource/z5;->a()Lcom/ironsource/O;

    move-result-object v2

    invoke-virtual {v1}, Lcom/ironsource/F3;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lcom/ironsource/O;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Landroid/app/Activity;Lcom/ironsource/q6$a;)V
    .locals 5

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayListener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {v1, v3, v3, v2, v3}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 20
    iput-object p2, p0, Lcom/ironsource/q6;->k:Lcom/ironsource/q6$a;

    .line 21
    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {v1}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/z5;->a()Lcom/ironsource/O;

    move-result-object v1

    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/ironsource/O;->a(Landroid/app/Activity;Ljava/lang/String;)V

    .line 23
    invoke-direct {p0}, Lcom/ironsource/q6;->g()Lcom/ironsource/pb;

    move-result-object v1

    .line 24
    instance-of v2, v1, Lcom/ironsource/pb$a;

    if-eqz v2, :cond_0

    .line 25
    check-cast v1, Lcom/ironsource/pb$a;

    invoke-virtual {v1}, Lcom/ironsource/pb$a;->b()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object p1

    .line 26
    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {p1}, Lcom/ironsource/mediationsdk/logger/IronSourceError;->getErrorMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    invoke-static {v1, v2, v3, v4, v3}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 27
    iget-object v0, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {v0}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/z5;->a()Lcom/ironsource/O;

    move-result-object v0

    .line 28
    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ironsource/mediationsdk/logger/IronSourceError;->getErrorCode()I

    move-result v2

    invoke-virtual {p1}, Lcom/ironsource/mediationsdk/logger/IronSourceError;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {v4}, Lcom/ironsource/Og;->f()Lcom/ironsource/Rd;

    move-result-object v4

    .line 29
    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ironsource/O;->a(Ljava/lang/String;ILjava/lang/String;Lcom/ironsource/Rd;)V

    .line 31
    invoke-interface {p2, p0, p1}, Lcom/ironsource/q6$a;->a(Lcom/ironsource/q6;Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-void

    .line 35
    :cond_0
    iget-object p2, p0, Lcom/ironsource/q6;->m:Lcom/ironsource/Kf$a;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/ironsource/Kf$a;->a()V

    .line 36
    :cond_1
    new-instance p2, Lcom/ironsource/k6;

    invoke-direct {p2, p1}, Lcom/ironsource/k6;-><init>(Landroid/app/Activity;)V

    .line 37
    iput-object p2, p0, Lcom/ironsource/q6;->i:Lcom/ironsource/k6;

    .line 38
    iget-object p1, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/ironsource/Og;->a(Lcom/ironsource/K;Z)V

    return-void
.end method

.method public a(Lcom/ironsource/B;)V
    .locals 1

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    iget-object p1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {p1}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/z5;->a()Lcom/ironsource/O;

    move-result-object p1

    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ironsource/O;->a(Ljava/lang/String;)V

    .line 88
    iget-object p1, p0, Lcom/ironsource/q6;->d:Lcom/ironsource/t6;

    invoke-interface {p1}, Lcom/ironsource/K0;->e()V

    return-void
.end method

.method public a(Lcom/ironsource/B;Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 5

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "error"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {p2}, Lcom/ironsource/mediationsdk/logger/IronSourceError;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v1, v2, v4, v3, v4}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p1}, Lcom/ironsource/B;->A()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 67
    invoke-direct {p0}, Lcom/ironsource/q6;->f()Lcom/ironsource/Ad;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v1}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Lcom/ironsource/Ad;->a(Ljava/lang/String;Z)V

    .line 69
    :cond_0
    iget-object p1, p0, Lcom/ironsource/q6;->i:Lcom/ironsource/k6;

    .line 70
    iget-object v1, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {v1}, Lcom/ironsource/Og;->f()Lcom/ironsource/Rd;

    move-result-object v1

    .line 71
    invoke-direct {p0, v1}, Lcom/ironsource/q6;->a(Lcom/ironsource/Rd;)V

    .line 72
    sget-object v2, Lcom/ironsource/Rd;->b:Lcom/ironsource/Rd;

    if-ne v1, v2, :cond_1

    if-eqz p1, :cond_1

    .line 73
    iget-object p2, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {p2, p1, v0}, Lcom/ironsource/Og;->a(Lcom/ironsource/K;Z)V

    goto :goto_0

    .line 75
    :cond_1
    iget-object p1, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {p1}, Lcom/ironsource/Og;->b()V

    .line 76
    iput-object v4, p0, Lcom/ironsource/q6;->i:Lcom/ironsource/k6;

    .line 77
    iget-object p1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {p1}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/z5;->a()Lcom/ironsource/O;

    move-result-object p1

    .line 78
    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/ironsource/mediationsdk/logger/IronSourceError;->getErrorCode()I

    move-result v2

    invoke-virtual {p2}, Lcom/ironsource/mediationsdk/logger/IronSourceError;->getErrorMessage()Ljava/lang/String;

    move-result-object v3

    .line 79
    invoke-virtual {p1, v0, v2, v3, v1}, Lcom/ironsource/O;->a(Ljava/lang/String;ILjava/lang/String;Lcom/ironsource/Rd;)V

    .line 81
    iget-object p1, p0, Lcom/ironsource/q6;->k:Lcom/ironsource/q6$a;

    if-eqz p1, :cond_2

    invoke-interface {p1, p0, p2}, Lcom/ironsource/q6$a;->a(Lcom/ironsource/q6;Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Lcom/ironsource/i6;)V
    .locals 1

    const-string v0, "fullscreenInstance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {v0}, Lcom/ironsource/Og;->b()V

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lcom/ironsource/q6;->i:Lcom/ironsource/k6;

    .line 60
    iget-object v0, p0, Lcom/ironsource/q6;->k:Lcom/ironsource/q6$a;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/ironsource/B;->e()Lcom/unity3d/mediation/LevelPlayAdInfo;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Lcom/ironsource/q6$a;->a(Lcom/ironsource/q6;Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    .line 61
    :cond_0
    invoke-direct {p0}, Lcom/ironsource/q6;->i()V

    .line 62
    iget-object p1, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    .line 63
    invoke-virtual {p1}, Lcom/ironsource/Mb;->l()Lcom/ironsource/o7$a;

    move-result-object p1

    .line 64
    iget-object v0, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v0}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/ironsource/o7$a;->b(Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/ironsource/i6;Lcom/unity3d/mediation/rewarded/LevelPlayReward;)V
    .locals 4

    const-string v0, "fullscreenInstance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reward"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {p1}, Lcom/ironsource/B;->q()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v1, p1, v2, v3, v2}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 86
    iget-object p1, p0, Lcom/ironsource/q6;->d:Lcom/ironsource/t6;

    invoke-interface {p1, p2}, Lcom/ironsource/t6;->a(Lcom/unity3d/mediation/rewarded/LevelPlayReward;)V

    return-void
.end method

.method public final a(Lcom/ironsource/q6$b;)V
    .locals 4

    const-string v0, "loadListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v1, v2, v2, v3, v2}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 5
    iput-object p1, p0, Lcom/ironsource/q6;->j:Lcom/ironsource/q6$b;

    .line 6
    iget-object p1, p0, Lcom/ironsource/q6;->h:Lcom/ironsource/o4;

    invoke-interface {p1}, Lcom/ironsource/o4;->a()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/q6;->n:Ljava/lang/Long;

    .line 7
    iget-object p1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    .line 8
    new-instance v0, Lcom/ironsource/t0;

    iget-object v1, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v1}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/ironsource/t0;-><init>(Lcom/ironsource/h0;)V

    .line 9
    invoke-virtual {p1, v0}, Lcom/ironsource/U0;->a(Lcom/ironsource/k2;)V

    .line 11
    new-instance p1, Lcom/ironsource/q6$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/ironsource/q6$$ExternalSyntheticLambda1;-><init>(Lcom/ironsource/q6;)V

    .line 17
    iget-object v0, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {v0}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/z5;->e()Lcom/ironsource/Bb;

    move-result-object v0

    iget-object v1, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v1}, Lcom/ironsource/y0;->u()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/ironsource/Bb;->a(Z)V

    .line 18
    iget-object v0, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {v0, p1}, Lcom/ironsource/Og;->a(Lcom/ironsource/E;)V

    return-void
.end method

.method public final a(Lcom/ironsource/t6;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iput-object p1, p0, Lcom/ironsource/q6;->d:Lcom/ironsource/t6;

    return-void
.end method

.method public b(Lcom/ironsource/B;)V
    .locals 1

    const-string v0, "instance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {v0, p1}, Lcom/ironsource/Og;->d(Lcom/ironsource/B;)V

    .line 6
    iget-object v0, p0, Lcom/ironsource/q6;->e:Lcom/ironsource/Y8;

    invoke-virtual {p1}, Lcom/ironsource/B;->e()Lcom/unity3d/mediation/LevelPlayAdInfo;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ironsource/Y8;->a(Lcom/unity3d/mediation/LevelPlayAdInfo;)V

    .line 7
    iget-object p1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {p1}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/z5;->a()Lcom/ironsource/O;

    move-result-object p1

    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ironsource/O;->g(Ljava/lang/String;)V

    .line 9
    iget-object p1, p0, Lcom/ironsource/q6;->a:Lcom/ironsource/Mb;

    invoke-virtual {p1}, Lcom/ironsource/Mb;->i()Lcom/ironsource/L8$a;

    move-result-object p1

    invoke-direct {p0}, Lcom/ironsource/q6;->b()Lcom/unity3d/mediation/LevelPlay$AdFormat;

    move-result-object v0

    invoke-static {v0}, Lcom/unity3d/mediation/a;->a(Lcom/unity3d/mediation/LevelPlay$AdFormat;)Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/ironsource/L8$a;->b(Lcom/ironsource/mediationsdk/IronSource$a;)V

    return-void
.end method

.method public b(Lcom/ironsource/i6;)V
    .locals 2

    const-string v0, "fullscreenInstance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-virtual {p1}, Lcom/ironsource/B;->A()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 11
    invoke-direct {p0}, Lcom/ironsource/q6;->f()Lcom/ironsource/Ad;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/ironsource/q6;->c:Lcom/ironsource/y0;

    invoke-virtual {v0}, Lcom/ironsource/y0;->b()Lcom/ironsource/h0;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/h0;->c()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/ironsource/Ad;->a(Ljava/lang/String;Z)V

    .line 13
    :cond_0
    iget-object p1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    invoke-virtual {p1}, Lcom/ironsource/q0;->f()Lcom/ironsource/z5;

    move-result-object p1

    invoke-virtual {p1}, Lcom/ironsource/z5;->a()Lcom/ironsource/O;

    move-result-object p1

    invoke-direct {p0}, Lcom/ironsource/q6;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ironsource/O;->b(Ljava/lang/String;)V

    .line 14
    iget-object p1, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {p1}, Lcom/ironsource/Og;->b()V

    const/4 p1, 0x0

    .line 15
    iput-object p1, p0, Lcom/ironsource/q6;->i:Lcom/ironsource/k6;

    .line 16
    iget-object p1, p0, Lcom/ironsource/q6;->d:Lcom/ironsource/t6;

    invoke-interface {p1}, Lcom/ironsource/t6;->onClosed()V

    return-void
.end method

.method public final d()Lcom/ironsource/t6;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/q6;->d:Lcom/ironsource/t6;

    return-object v0
.end method

.method public final e()Lcom/unity3d/mediation/LevelPlayAdInfo;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/q6;->l:Lcom/ironsource/Og;

    invoke-virtual {v0}, Lcom/ironsource/Og;->d()Lcom/ironsource/B;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/B;->e()Lcom/unity3d/mediation/LevelPlayAdInfo;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method protected final finalize()V
    .locals 5

    .line 1
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->INTERNAL:Lcom/ironsource/mediationsdk/logger/IronLog;

    iget-object v1, p0, Lcom/ironsource/q6;->b:Lcom/ironsource/U0;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const-string v4, "finalizing ad unit"

    invoke-static {v1, v4, v2, v3, v2}, Lcom/ironsource/q0;->a(Lcom/ironsource/q0;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->verbose(Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/ironsource/q6;->m:Lcom/ironsource/Kf$a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ironsource/Kf$a;->a()V

    :cond_0
    return-void
.end method
