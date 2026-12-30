.class public final Lcom/ironsource/b3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Dg;


# instance fields
.field private final a:Lcom/ironsource/Eb;

.field private final b:Lcom/unity3d/ironsourceads/AdSize;


# direct methods
.method public static synthetic $r8$lambda$fxzYa-4a5F5eik0KZfzmS1y-H5E()Lcom/ironsource/mediationsdk/logger/IronSourceError;
    .locals 1

    invoke-static {}, Lcom/ironsource/b3;->c()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$maeqAHBrXfDP5CCeITxprsQeoew()Lcom/ironsource/mediationsdk/logger/IronSourceError;
    .locals 1

    invoke-static {}, Lcom/ironsource/b3;->b()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>(Lcom/ironsource/Eb;Lcom/unity3d/ironsourceads/AdSize;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/b3;->a:Lcom/ironsource/Eb;

    .line 3
    iput-object p2, p0, Lcom/ironsource/b3;->b:Lcom/unity3d/ironsourceads/AdSize;

    return-void
.end method

.method private static final b()Lcom/ironsource/mediationsdk/logger/IronSourceError;
    .locals 2

    .line 1
    sget-object v0, Lcom/ironsource/u5;->a:Lcom/ironsource/u5;

    const-string v1, "Load task config is null"

    invoke-virtual {v0, v1}, Lcom/ironsource/u5;->a(Ljava/lang/String;)Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v0

    return-object v0
.end method

.method private static final c()Lcom/ironsource/mediationsdk/logger/IronSourceError;
    .locals 1

    .line 1
    sget-object v0, Lcom/ironsource/u5;->a:Lcom/ironsource/u5;

    invoke-virtual {v0}, Lcom/ironsource/u5;->l()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/ironsource/b3;->a:Lcom/ironsource/Eb;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    new-instance v3, Lcom/ironsource/b3$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/ironsource/b3$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0, v3}, Lcom/ironsource/Dg;->a(ZLkotlin/jvm/functions/Function0;)V

    .line 5
    iget-object v0, p0, Lcom/ironsource/b3;->b:Lcom/unity3d/ironsourceads/AdSize;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    new-instance v0, Lcom/ironsource/b3$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/ironsource/b3$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v1, v0}, Lcom/ironsource/Dg;->a(ZLkotlin/jvm/functions/Function0;)V

    return-void
.end method
