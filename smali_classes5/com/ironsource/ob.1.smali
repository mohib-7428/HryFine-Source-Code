.class public final Lcom/ironsource/ob;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/ob$a;
    }
.end annotation


# static fields
.field public static final d:Lcom/ironsource/ob$a;

.field private static e:Lcom/ironsource/ob;


# instance fields
.field private final a:Lcom/ironsource/xb;

.field private final b:Lcom/ironsource/mediationsdk/c;

.field private final c:Lcom/ironsource/Qb;


# direct methods
.method public static synthetic $r8$lambda$3WY0Kd0ikMDz_C4_c4fffwRn0ek(Lcom/ironsource/ob;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/ob;->b(Lcom/ironsource/ob;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZOO0rzKMw39O_vjBbzRexZIE1QE(Lcom/ironsource/ob;Ljava/util/Map;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/ob;->a(Lcom/ironsource/ob;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_kwRcMI0EUjkywFcEQjHBxs2q5o(Lcom/ironsource/ob;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/ob;->a(Lcom/ironsource/ob;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$yrXYMI_5sUA1lU2d4TY_pxKf8qc(Lcom/ironsource/ob;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/ironsource/ob;->c(Lcom/ironsource/ob;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 12

    new-instance v0, Lcom/ironsource/ob$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ironsource/ob$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ironsource/ob;->d:Lcom/ironsource/ob$a;

    .line 1
    new-instance v0, Lcom/ironsource/ob;

    .line 2
    new-instance v1, Lcom/ironsource/xb;

    invoke-direct {v1}, Lcom/ironsource/xb;-><init>()V

    invoke-static {}, Lcom/ironsource/mediationsdk/c;->d()Lcom/ironsource/mediationsdk/c;

    move-result-object v2

    const-string v3, "getInstance(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/ironsource/Qb;

    const/16 v10, 0x1f

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Lcom/ironsource/Qb;-><init>(Lcom/ironsource/mediationsdk/c;Lcom/ironsource/pa;Lcom/ironsource/X9;Lcom/ironsource/S6;Lcom/ironsource/m4;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 3
    invoke-direct {v0, v1, v2, v3}, Lcom/ironsource/ob;-><init>(Lcom/ironsource/xb;Lcom/ironsource/mediationsdk/c;Lcom/ironsource/Qb;)V

    sput-object v0, Lcom/ironsource/ob;->e:Lcom/ironsource/ob;

    return-void
.end method

.method public constructor <init>(Lcom/ironsource/xb;Lcom/ironsource/mediationsdk/c;Lcom/ironsource/Qb;)V
    .locals 1

    const-string/jumbo v0, "tools"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adapterRepository"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metaDataManager"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    .line 3
    iput-object p2, p0, Lcom/ironsource/ob;->b:Lcom/ironsource/mediationsdk/c;

    .line 4
    iput-object p3, p0, Lcom/ironsource/ob;->c:Lcom/ironsource/Qb;

    return-void
.end method

.method public static final synthetic a()Lcom/ironsource/ob;
    .locals 1

    .line 1
    sget-object v0, Lcom/ironsource/ob;->e:Lcom/ironsource/ob;

    return-object v0
.end method

.method public static final synthetic a(Lcom/ironsource/ob;)V
    .locals 0

    .line 2
    sput-object p0, Lcom/ironsource/ob;->e:Lcom/ironsource/ob;

    return-void
.end method

.method private static final a(Lcom/ironsource/ob;Ljava/util/Map;)V
    .locals 1

    .line 4
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    invoke-virtual {v0, p1}, Lcom/ironsource/xb;->a(Ljava/util/Map;)V

    .line 5
    iget-object p0, p0, Lcom/ironsource/ob;->b:Lcom/ironsource/mediationsdk/c;

    invoke-virtual {p0, p1}, Lcom/ironsource/mediationsdk/c;->a(Ljava/util/Map;)V

    return-void
.end method

.method private static final a(Lcom/ironsource/ob;Z)V
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    invoke-virtual {v0, p1}, Lcom/ironsource/xb;->a(Z)V

    .line 8
    iget-object p0, p0, Lcom/ironsource/ob;->c:Lcom/ironsource/Qb;

    invoke-virtual {p0, p1}, Lcom/ironsource/Qb;->a(Z)V

    return-void
.end method

.method private static final b(Lcom/ironsource/ob;Z)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    invoke-virtual {v0, p1}, Lcom/ironsource/xb;->b(Z)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    invoke-virtual {v0}, Lcom/ironsource/xb;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4
    iget-object p0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    invoke-virtual {p0}, Lcom/ironsource/xb;->b()V

    .line 5
    sget-object p0, Lcom/ironsource/mediationsdk/logger/IronLog;->API:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string p1, "LevelPlayPrivacySettings.setCOPPA() must be called before LevelPlay.init()"

    invoke-virtual {p0, p1}, Lcom/ironsource/mediationsdk/logger/IronLog;->error(Ljava/lang/String;)V

    return-void

    .line 10
    :cond_0
    iget-object p0, p0, Lcom/ironsource/ob;->c:Lcom/ironsource/Qb;

    invoke-virtual {p0, p1}, Lcom/ironsource/Qb;->b(Z)V

    return-void
.end method

.method private static final c(Lcom/ironsource/ob;Z)V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    invoke-virtual {v0, p1}, Lcom/ironsource/xb;->c(Z)V

    .line 3
    iget-object p0, p0, Lcom/ironsource/ob;->b:Lcom/ironsource/mediationsdk/c;

    invoke-virtual {p0, p1}, Lcom/ironsource/mediationsdk/c;->d(Z)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "networkConsents"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    new-instance v1, Lcom/ironsource/ob$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/ironsource/ob$$ExternalSyntheticLambda1;-><init>(Lcom/ironsource/ob;Ljava/util/Map;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Z)V
    .locals 2

    .line 6
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    new-instance v1, Lcom/ironsource/ob$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ironsource/ob$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/ob;Z)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final b(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    new-instance v1, Lcom/ironsource/ob$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/ironsource/ob$$ExternalSyntheticLambda2;-><init>(Lcom/ironsource/ob;Z)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final c(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/ob;->a:Lcom/ironsource/xb;

    new-instance v1, Lcom/ironsource/ob$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/ironsource/ob$$ExternalSyntheticLambda3;-><init>(Lcom/ironsource/ob;Z)V

    invoke-virtual {v0, v1}, Lcom/ironsource/xb;->a(Ljava/lang/Runnable;)V

    return-void
.end method
