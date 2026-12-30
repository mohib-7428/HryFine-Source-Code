.class public final Lcom/ironsource/Fa$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ironsource/O2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ironsource/Fa;-><init>(Lcom/ironsource/q0;Lcom/ironsource/W2;JJLcom/ironsource/Ca;Lcom/ironsource/N2;Lcom/ironsource/Kf;Lcom/ironsource/o4;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ironsource/Fa;


# direct methods
.method constructor <init>(Lcom/ironsource/Fa;)V
    .locals 0

    iput-object p1, p0, Lcom/ironsource/Fa$a;->a:Lcom/ironsource/Fa;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Fa$a;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->m()Lcom/ironsource/Ca;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/Ca;->onAdLeftApplication()V

    return-void
.end method

.method public b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Fa$a;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->m()Lcom/ironsource/Ca;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/Ca;->k()V

    return-void
.end method

.method public c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Fa$a;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->m()Lcom/ironsource/Ca;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/Ca;->i()V

    return-void
.end method

.method public e()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/ironsource/Fa$a;->a:Lcom/ironsource/Fa;

    invoke-virtual {v0}, Lcom/ironsource/Fa;->m()Lcom/ironsource/Ca;

    move-result-object v0

    invoke-interface {v0}, Lcom/ironsource/Ca;->onAdClicked()V

    return-void
.end method

.method public bridge synthetic g()Lkotlin/Unit;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Fa$a;->a()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public bridge synthetic h()Lkotlin/Unit;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Fa$a;->c()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public bridge synthetic j()Lkotlin/Unit;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/ironsource/Fa$a;->b()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
