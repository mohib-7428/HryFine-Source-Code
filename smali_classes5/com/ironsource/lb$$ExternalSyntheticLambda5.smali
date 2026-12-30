.class public final synthetic Lcom/ironsource/lb$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/lb;

.field public final synthetic f$1:Lcom/ironsource/nb;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/lb;Lcom/ironsource/nb;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/lb$$ExternalSyntheticLambda5;->f$0:Lcom/ironsource/lb;

    iput-object p2, p0, Lcom/ironsource/lb$$ExternalSyntheticLambda5;->f$1:Lcom/ironsource/nb;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ironsource/lb$$ExternalSyntheticLambda5;->f$0:Lcom/ironsource/lb;

    iget-object v1, p0, Lcom/ironsource/lb$$ExternalSyntheticLambda5;->f$1:Lcom/ironsource/nb;

    invoke-static {v0, v1}, Lcom/ironsource/lb;->$r8$lambda$H_T0C5RZXQXGvUF7t3aZnDrt6ws(Lcom/ironsource/lb;Lcom/ironsource/nb;)V

    return-void
.end method
