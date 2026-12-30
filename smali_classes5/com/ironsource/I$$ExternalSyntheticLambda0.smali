.class public final synthetic Lcom/ironsource/I$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/U0;

.field public final synthetic f$1:Lcom/ironsource/I;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/U0;Lcom/ironsource/I;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/I$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/U0;

    iput-object p2, p0, Lcom/ironsource/I$$ExternalSyntheticLambda0;->f$1:Lcom/ironsource/I;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ironsource/I$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/U0;

    iget-object v1, p0, Lcom/ironsource/I$$ExternalSyntheticLambda0;->f$1:Lcom/ironsource/I;

    invoke-static {v0, v1}, Lcom/ironsource/I;->$r8$lambda$55vWkPMgcOeigkUtRK5Q6b-N1Kg(Lcom/ironsource/U0;Lcom/ironsource/I;)Lcom/ironsource/mediationsdk/adunit/adapter/internal/BaseAdAdapter;

    move-result-object v0

    return-object v0
.end method
