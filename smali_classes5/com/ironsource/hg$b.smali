.class public final Lcom/ironsource/hg$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/R8;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/hg;->a(Lcom/ironsource/mediationsdk/testSuite/TestSuiteActivity;Lcom/ironsource/R8;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/hg;

.field final synthetic b:Lcom/ironsource/R8;


# direct methods
.method public static synthetic $r8$lambda$FkYUrZwc5VxxmA8Ts7JgeKS4V7g(Lcom/ironsource/hg$b;)V
    .locals 0

    invoke-static {p0}, Lcom/ironsource/hg$b;->a(Lcom/ironsource/hg$b;)V

    return-void
.end method

.method constructor <init>(Lcom/ironsource/hg;Lcom/ironsource/R8;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/hg$b;->a:Lcom/ironsource/hg;

    iput-object p2, p0, Lcom/ironsource/hg$b;->b:Lcom/ironsource/R8;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final a(Lcom/ironsource/hg$b;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/hg$b;->onUIReady()V

    return-void
.end method


# virtual methods
.method public onClosed()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/hg$b;->b:Lcom/ironsource/R8;

    invoke-interface {v0}, Lcom/ironsource/R8;->onClosed()V

    return-void
.end method

.method public onUIReady()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/ironsource/hg$b;->a:Lcom/ironsource/hg;

    invoke-static {v0}, Lcom/ironsource/hg;->d(Lcom/ironsource/hg;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/ironsource/hg$b;->b:Lcom/ironsource/R8;

    invoke-interface {v0}, Lcom/ironsource/R8;->onUIReady()V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/ironsource/hg$b;->a:Lcom/ironsource/hg;

    invoke-static {v0}, Lcom/ironsource/hg;->a(Lcom/ironsource/hg;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ironsource/hg$b$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ironsource/hg$b$$ExternalSyntheticLambda0;-><init>(Lcom/ironsource/hg$b;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_0
    return-void
.end method
