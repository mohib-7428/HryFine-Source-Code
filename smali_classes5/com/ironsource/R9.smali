.class public final Lcom/ironsource/R9;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lcom/ironsource/R9;

.field private static final b:Lcom/ironsource/m9;


# direct methods
.method public static synthetic $r8$lambda$UYIivgGD__RDq4mp5pJ7W7nAVuw(Lcom/ironsource/ue;Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/ue;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ironsource/R9;->a(Lcom/ironsource/ue;Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/ue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$l51t53TJ1iPeAtskfSXbQUl5u78(Lcom/unity3d/ironsourceads/InitRequest;Landroid/content/Context;Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/ironsource/R9;->a(Lcom/unity3d/ironsourceads/InitRequest;Landroid/content/Context;Lcom/unity3d/ironsourceads/InitListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nQXmD3t0SNhmdKA_zg-aR1fLd1Q(Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 0

    invoke-static {p0}, Lcom/ironsource/R9;->a(Lcom/unity3d/ironsourceads/InitListener;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/ironsource/R9;

    invoke-direct {v0}, Lcom/ironsource/R9;-><init>()V

    sput-object v0, Lcom/ironsource/R9;->a:Lcom/ironsource/R9;

    .line 1
    new-instance v0, Lcom/ironsource/m9;

    invoke-direct {v0}, Lcom/ironsource/m9;-><init>()V

    sput-object v0, Lcom/ironsource/R9;->b:Lcom/ironsource/m9;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Landroid/content/Context;Lcom/ironsource/af;Lcom/ironsource/g5;Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 5

    .line 29
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/mediationsdk/p;->n()Ljava/lang/String;

    move-result-object v0

    .line 30
    invoke-virtual {p2}, Lcom/ironsource/af;->g()Lcom/ironsource/a9;

    move-result-object v1

    const-string v2, "getInitialConfiguration(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-virtual {p2}, Lcom/ironsource/af;->l()Lcom/ironsource/Pd;

    move-result-object v2

    const-string v3, "IronSource"

    invoke-virtual {v2, v3}, Lcom/ironsource/Pd;->b(Ljava/lang/String;)Lcom/ironsource/mediationsdk/model/NetworkSettings;

    move-result-object v2

    const-string v3, "getProviderSettings(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    new-instance v3, Lcom/ironsource/X$a;

    invoke-virtual {v2}, Lcom/ironsource/mediationsdk/model/NetworkSettings;->getInterstitialSettings()Lorg/json/JSONObject;

    move-result-object v2

    const-string v4, "getInterstitialSettings(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v4}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v4

    invoke-interface {v4}, Lcom/ironsource/H7;->h()Lcom/ironsource/y7;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lcom/ironsource/X$a;-><init>(Lorg/json/JSONObject;Lcom/ironsource/y7;)V

    .line 37
    invoke-virtual {v1, v3}, Lcom/ironsource/a9;->a(Lcom/ironsource/X;)V

    .line 39
    invoke-static {}, Lcom/ironsource/mediationsdk/config/ConfigFile;->getConfigFile()Lcom/ironsource/mediationsdk/config/ConfigFile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/ironsource/mediationsdk/config/ConfigFile;->getPluginType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ironsource/a9;->a(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v1, v0}, Lcom/ironsource/a9;->b(Ljava/lang/String;)V

    .line 41
    new-instance v0, Lcom/ironsource/Z;

    new-instance v2, Lcom/ironsource/tc;

    invoke-direct {v2}, Lcom/ironsource/tc;-><init>()V

    invoke-direct {v0, v2}, Lcom/ironsource/Z;-><init>(Lcom/ironsource/sc;)V

    .line 45
    new-instance v2, Lcom/ironsource/R9$a;

    invoke-direct {v2}, Lcom/ironsource/R9$a;-><init>()V

    .line 46
    invoke-interface {v0, p1, v1, v2}, Lcom/ironsource/Y;->a(Landroid/content/Context;Lcom/ironsource/a9;Lcom/unity3d/ironsourceads/InitListener;)V

    .line 54
    invoke-direct {p0, p2, p3, p4}, Lcom/ironsource/R9;->a(Lcom/ironsource/af;Lcom/ironsource/g5;Lcom/unity3d/ironsourceads/InitListener;)V

    return-void
.end method

.method public static final synthetic a(Lcom/ironsource/R9;Landroid/content/Context;Lcom/ironsource/af;Lcom/ironsource/g5;Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ironsource/R9;->a(Landroid/content/Context;Lcom/ironsource/af;Lcom/ironsource/g5;Lcom/unity3d/ironsourceads/InitListener;)V

    return-void
.end method

.method public static final synthetic a(Lcom/ironsource/R9;Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/g5;Lcom/ironsource/ue;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2, p3}, Lcom/ironsource/R9;->a(Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/g5;Lcom/ironsource/ue;)V

    return-void
.end method

.method private final a(Lcom/ironsource/af;Lcom/ironsource/g5;Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 3

    .line 55
    invoke-virtual {p1}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/M3;->b()Lcom/ironsource/C1;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {v0}, Lcom/ironsource/C1;->e()Lcom/ironsource/L1;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {v0}, Lcom/ironsource/L1;->b()Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 59
    :goto_0
    new-instance v1, Lcom/ironsource/Nb;

    invoke-direct {v1}, Lcom/ironsource/Nb;-><init>()V

    const/4 v2, 0x1

    .line 60
    invoke-virtual {v1, v0, v2}, Lcom/ironsource/Nb;->a(Ljava/util/Map;Z)V

    .line 61
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ironsource/mediationsdk/p;->n()Ljava/lang/String;

    move-result-object v0

    .line 62
    sget-object v1, Lcom/ironsource/mc;->e:Lcom/ironsource/mc$a;

    invoke-virtual {v1}, Lcom/ironsource/mc$a;->a()Lcom/ironsource/mc;

    move-result-object v1

    .line 63
    invoke-virtual {p1}, Lcom/ironsource/af;->l()Lcom/ironsource/Pd;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ironsource/mc;->a(Lcom/ironsource/Pd;)V

    .line 64
    invoke-virtual {p1}, Lcom/ironsource/af;->c()Lcom/ironsource/M3;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/ironsource/mc;->a(Lcom/ironsource/M3;)V

    .line 65
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lcom/ironsource/mc;->a(Ljava/lang/String;)V

    .line 66
    invoke-virtual {v1}, Lcom/ironsource/mc;->g()V

    .line 68
    invoke-static {p2}, Lcom/ironsource/g5;->a(Lcom/ironsource/g5;)J

    move-result-wide v0

    .line 69
    sget-object p2, Lcom/ironsource/R9;->b:Lcom/ironsource/m9;

    invoke-virtual {p1}, Lcom/ironsource/af;->i()Lcom/ironsource/af$a;

    move-result-object p1

    const-string v2, "getOrigin(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0, v1, p1}, Lcom/ironsource/m9;->a(JLcom/ironsource/af$a;)V

    .line 70
    new-instance p1, Lcom/ironsource/R9$$ExternalSyntheticLambda1;

    invoke-direct {p1, p3}, Lcom/ironsource/R9$$ExternalSyntheticLambda1;-><init>(Lcom/unity3d/ironsourceads/InitListener;)V

    invoke-virtual {p2, p1}, Lcom/ironsource/m9;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final a(Lcom/ironsource/ue;Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/ue;)V
    .locals 3

    .line 77
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->CALLBACK:Lcom/ironsource/mediationsdk/logger/IronLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "InitListener.onInitFailed() error "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/ironsource/mediationsdk/logger/IronLog;->info(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 78
    sget-object p0, Lcom/ironsource/R9;->b:Lcom/ironsource/m9;

    invoke-virtual {p0, p2}, Lcom/ironsource/m9;->a(Lcom/ironsource/ue;)Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/unity3d/ironsourceads/InitListener;->onInitFailed(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    :cond_0
    return-void
.end method

.method private static final a(Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 2

    .line 71
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->CALLBACK:Lcom/ironsource/mediationsdk/logger/IronLog;

    const-string v1, "InitListener.onInitSuccess()"

    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->info(Ljava/lang/String;)V

    if-eqz p0, :cond_0

    .line 72
    invoke-interface {p0}, Lcom/unity3d/ironsourceads/InitListener;->onInitSuccess()V

    :cond_0
    return-void
.end method

.method private final a(Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/g5;Lcom/ironsource/ue;)V
    .locals 3

    .line 73
    invoke-static {p2}, Lcom/ironsource/g5;->a(Lcom/ironsource/g5;)J

    move-result-wide v0

    .line 74
    sget-object p2, Lcom/ironsource/R9;->b:Lcom/ironsource/m9;

    invoke-virtual {p2, p3}, Lcom/ironsource/m9;->b(Lcom/ironsource/ue;)Lcom/ironsource/ue;

    move-result-object v2

    .line 75
    invoke-virtual {p2, v2, v0, v1}, Lcom/ironsource/m9;->a(Lcom/ironsource/ue;J)V

    .line 76
    new-instance v0, Lcom/ironsource/R9$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3, p1, v2}, Lcom/ironsource/R9$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/ue;Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/ue;)V

    invoke-virtual {p2, v0}, Lcom/ironsource/m9;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final a(Lcom/unity3d/ironsourceads/InitRequest;Landroid/content/Context;Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 8

    .line 14
    new-instance v0, Lcom/ironsource/g5;

    invoke-direct {v0}, Lcom/ironsource/g5;-><init>()V

    .line 16
    new-instance v7, Lcom/ironsource/Ae;

    .line 17
    invoke-virtual {p0}, Lcom/unity3d/ironsourceads/InitRequest;->getAppKey()Ljava/lang/String;

    move-result-object v2

    .line 19
    sget-object v1, Lcom/ironsource/R9;->b:Lcom/ironsource/m9;

    invoke-virtual {p0}, Lcom/unity3d/ironsourceads/InitRequest;->getLegacyAdFormats()Ljava/util/List;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/ironsource/m9;->a(Ljava/util/List;)[Lcom/ironsource/mediationsdk/IronSource$a;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/ArraysKt;->toMutableList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, v7

    .line 20
    invoke-direct/range {v1 .. v6}, Lcom/ironsource/Ae;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 24
    sget-object p0, Lcom/ironsource/He;->a:Lcom/ironsource/He;

    .line 27
    new-instance v1, Lcom/ironsource/R9$b;

    invoke-direct {v1, p1, v0, p2}, Lcom/ironsource/R9$b;-><init>(Landroid/content/Context;Lcom/ironsource/g5;Lcom/unity3d/ironsourceads/InitListener;)V

    .line 28
    invoke-virtual {p0, p1, v7, v1}, Lcom/ironsource/He;->c(Landroid/content/Context;Lcom/ironsource/Ae;Lcom/ironsource/ye;)V

    return-void
.end method

.method private final a(Z)V
    .locals 2

    .line 79
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 80
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    const-string v1, "ext1"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 81
    new-instance p1, Lcom/ironsource/x5;

    sget-object v1, Lcom/ironsource/y5;->f:Lcom/ironsource/y5;

    invoke-direct {p1, v1, v0}, Lcom/ironsource/x5;-><init>(Lcom/ironsource/y5;Lorg/json/JSONObject;)V

    .line 82
    sget-object v0, Lcom/ironsource/Mb;->v:Lcom/ironsource/Mb$a;

    invoke-virtual {v0}, Lcom/ironsource/Mb$a;->d()Lcom/ironsource/H7;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/H7;->q()Lcom/ironsource/y1;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/ironsource/k3;->a(Lcom/ironsource/x5;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lcom/unity3d/ironsourceads/InitRequest;Lcom/unity3d/ironsourceads/InitListener;)V
    .locals 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initRequest"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initializationListener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    sget-object v0, Lcom/ironsource/mediationsdk/logger/IronLog;->API:Lcom/ironsource/mediationsdk/logger/IronLog;

    .line 5
    invoke-virtual {p2}, Lcom/unity3d/ironsourceads/InitRequest;->getAppKey()Ljava/lang/String;

    move-result-object v1

    .line 6
    invoke-virtual {p2}, Lcom/unity3d/ironsourceads/InitRequest;->getLegacyAdFormats()Ljava/util/List;

    move-result-object v2

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IronSourceAds.init() appkey: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", legacyAdFormats: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", context: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 8
    invoke-virtual {v0, v1}, Lcom/ironsource/mediationsdk/logger/IronLog;->info(Ljava/lang/String;)V

    .line 13
    sget-object v0, Lcom/ironsource/R9;->b:Lcom/ironsource/m9;

    new-instance v1, Lcom/ironsource/R9$$ExternalSyntheticLambda2;

    invoke-direct {v1, p2, p1, p3}, Lcom/ironsource/R9$$ExternalSyntheticLambda2;-><init>(Lcom/unity3d/ironsourceads/InitRequest;Landroid/content/Context;Lcom/unity3d/ironsourceads/InitListener;)V

    invoke-virtual {v0, v1}, Lcom/ironsource/m9;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "value"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 84
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-static {}, Lcom/ironsource/mediationsdk/p;->g()Lcom/ironsource/mediationsdk/p;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Lcom/ironsource/mediationsdk/p;->a(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final b(Z)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, Lcom/ironsource/R9;->a(Z)V

    .line 2
    new-instance v0, Lcom/ironsource/rc;

    invoke-direct {v0}, Lcom/ironsource/rc;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ironsource/rc;->a(Z)V

    return-void
.end method
