.class public final Lcom/ironsource/u;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ironsource/u$a;,
        Lcom/ironsource/u$b;
    }
.end annotation


# static fields
.field public static final d:Lcom/ironsource/u$a;

.field public static final e:Ljava/lang/String; = "capping"

.field public static final f:Ljava/lang/String; = "pacing"

.field public static final g:Ljava/lang/String; = "delivery"

.field public static final h:Ljava/lang/String; = "progressiveLoadingConfig"

.field public static final i:Ljava/lang/String; = "expiredDurationInMinutes"

.field public static final j:Ljava/lang/String; = "reward"

.field public static final k:Ljava/lang/String; = "name"

.field public static final l:Ljava/lang/String; = "amount"

.field public static final m:Ljava/lang/String; = "virtualItemName"

.field public static final n:Ljava/lang/String; = "virtualItemCount"

.field public static final o:J = 0x3cL


# instance fields
.field private final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/u$b;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Lcom/ironsource/u$b;

.field private final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/u$b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$lkI6JCu68Pkm9GBddHMJ17S0Rjw(Lorg/json/JSONObject;)Lcom/ironsource/u$b;
    .locals 0

    invoke-static {p0}, Lcom/ironsource/u;->a(Lorg/json/JSONObject;)Lcom/ironsource/u$b;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t32vS1b57HokXG7BlMqMCE1d2vg(Lorg/json/JSONObject;)Lcom/ironsource/u$b;
    .locals 0

    invoke-static {p0}, Lcom/ironsource/u;->b(Lorg/json/JSONObject;)Lcom/ironsource/u$b;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/ironsource/u$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ironsource/u$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ironsource/u;->d:Lcom/ironsource/u$a;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 2

    const-string v0, "configurations"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Lcom/ironsource/td;

    invoke-direct {v0, p1}, Lcom/ironsource/td;-><init>(Lorg/json/JSONObject;)V

    new-instance v1, Lcom/ironsource/u$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/ironsource/u$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Lcom/ironsource/td;->a(Lkotlin/jvm/functions/Function1;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/ironsource/u;->a:Ljava/util/Map;

    .line 56
    new-instance v0, Lcom/ironsource/u$b;

    invoke-direct {v0, p1}, Lcom/ironsource/u$b;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/ironsource/u;->b:Lcom/ironsource/u$b;

    .line 58
    new-instance v0, Lcom/ironsource/Z0;

    invoke-direct {v0, p1}, Lcom/ironsource/Z0;-><init>(Lorg/json/JSONObject;)V

    new-instance p1, Lcom/ironsource/u$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lcom/ironsource/u$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, p1}, Lcom/ironsource/Z0;->a(Lkotlin/jvm/functions/Function1;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/ironsource/u;->c:Ljava/util/Map;

    return-void
.end method

.method private static final a(Lorg/json/JSONObject;)Lcom/ironsource/u$b;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lcom/ironsource/u$b;

    invoke-direct {v0, p0}, Lcom/ironsource/u$b;-><init>(Lorg/json/JSONObject;)V

    return-object v0
.end method

.method private static final b(Lorg/json/JSONObject;)Lcom/ironsource/u$b;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lcom/ironsource/u$b;

    invoke-direct {v0, p0}, Lcom/ironsource/u$b;-><init>(Lorg/json/JSONObject;)V

    return-object v0
.end method


# virtual methods
.method public final a()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/u$b;",
            ">;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/ironsource/u;->c:Ljava/util/Map;

    return-object v0
.end method

.method public final b()Lcom/ironsource/u$b;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/ironsource/u;->b:Lcom/ironsource/u$b;

    return-object v0
.end method

.method public final c()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ironsource/u$b;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/ironsource/u;->a:Ljava/util/Map;

    return-object v0
.end method
