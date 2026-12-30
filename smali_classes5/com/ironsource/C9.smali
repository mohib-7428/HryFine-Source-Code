.class public final Lcom/ironsource/C9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/Dg;


# instance fields
.field private final a:Lcom/ironsource/Eb;


# direct methods
.method public static synthetic $r8$lambda$1k4co1lOc1cr1nMHlJvw0BjE8Ag()Lcom/ironsource/mediationsdk/logger/IronSourceError;
    .locals 1

    invoke-static {}, Lcom/ironsource/C9;->b()Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v0

    return-object v0
.end method

.method public constructor <init>(Lcom/ironsource/Eb;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/ironsource/C9;->a:Lcom/ironsource/Eb;

    return-void
.end method

.method private static final b()Lcom/ironsource/mediationsdk/logger/IronSourceError;
    .locals 2

    .line 1
    sget-object v0, Lcom/ironsource/u5;->a:Lcom/ironsource/u5;

    const-string v1, "Load task config is null"

    invoke-virtual {v0, v1}, Lcom/ironsource/u5;->b(Ljava/lang/String;)Lcom/ironsource/mediationsdk/logger/IronSourceError;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/ironsource/C9;->a:Lcom/ironsource/Eb;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Lcom/ironsource/C9$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/ironsource/C9$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0, v1}, Lcom/ironsource/Dg;->a(ZLkotlin/jvm/functions/Function0;)V

    return-void
.end method
