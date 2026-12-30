.class public final synthetic Lcom/ironsource/Ge$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/Ge;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/Ge;Landroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/Ge$$ExternalSyntheticLambda7;->f$0:Lcom/ironsource/Ge;

    iput-object p2, p0, Lcom/ironsource/Ge$$ExternalSyntheticLambda7;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ironsource/Ge$$ExternalSyntheticLambda7;->f$0:Lcom/ironsource/Ge;

    iget-object v1, p0, Lcom/ironsource/Ge$$ExternalSyntheticLambda7;->f$1:Landroid/content/Context;

    check-cast p1, Lcom/ironsource/se;

    invoke-static {v0, v1, p1}, Lcom/ironsource/Ge;->$r8$lambda$4Ktl2fa6DIq-8dd6W3HuwkZ-CbE(Lcom/ironsource/Ge;Landroid/content/Context;Lcom/ironsource/se;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
