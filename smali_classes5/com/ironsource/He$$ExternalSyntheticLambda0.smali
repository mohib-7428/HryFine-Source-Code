.class public final synthetic Lcom/ironsource/He$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/af;

.field public final synthetic f$1:Lcom/ironsource/ye;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/af;Lcom/ironsource/ye;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/He$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/af;

    iput-object p2, p0, Lcom/ironsource/He$$ExternalSyntheticLambda0;->f$1:Lcom/ironsource/ye;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ironsource/He$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/af;

    iget-object v1, p0, Lcom/ironsource/He$$ExternalSyntheticLambda0;->f$1:Lcom/ironsource/ye;

    invoke-static {v0, v1}, Lcom/ironsource/He;->$r8$lambda$2pXFaWZnLd38mkdSW2oCzACPsBM(Lcom/ironsource/af;Lcom/ironsource/ye;)V

    return-void
.end method
