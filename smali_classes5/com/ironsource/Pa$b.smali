.class public final Lcom/ironsource/Pa$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/M0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/Pa;-><init>(Lcom/ironsource/q0;Lcom/ironsource/W2;Lcom/ironsource/N2;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/Pa;


# direct methods
.method constructor <init>(Lcom/ironsource/Pa;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/Pa$b;->a:Lcom/ironsource/Pa;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/ironsource/v0;)V
    .locals 1

    const-string v0, "adUnitCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa$b;->a:Lcom/ironsource/Pa;

    invoke-virtual {v0}, Lcom/ironsource/Pa;->l()Lcom/ironsource/Ua;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ironsource/Ua;->a(Lcom/ironsource/v0;)V

    return-void
.end method

.method public b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Pa$b;->a:Lcom/ironsource/Pa;

    invoke-virtual {v0}, Lcom/ironsource/Pa;->l()Lcom/ironsource/Ua;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ironsource/Ua;->b(Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-void
.end method
