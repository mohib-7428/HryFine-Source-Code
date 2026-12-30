.class public final synthetic Lcom/ironsource/R9$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/ue;

.field public final synthetic f$1:Lcom/unity3d/ironsourceads/InitListener;

.field public final synthetic f$2:Lcom/ironsource/ue;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/ue;Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/ue;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/R9$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/ue;

    iput-object p2, p0, Lcom/ironsource/R9$$ExternalSyntheticLambda0;->f$1:Lcom/unity3d/ironsourceads/InitListener;

    iput-object p3, p0, Lcom/ironsource/R9$$ExternalSyntheticLambda0;->f$2:Lcom/ironsource/ue;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ironsource/R9$$ExternalSyntheticLambda0;->f$0:Lcom/ironsource/ue;

    iget-object v1, p0, Lcom/ironsource/R9$$ExternalSyntheticLambda0;->f$1:Lcom/unity3d/ironsourceads/InitListener;

    iget-object v2, p0, Lcom/ironsource/R9$$ExternalSyntheticLambda0;->f$2:Lcom/ironsource/ue;

    invoke-static {v0, v1, v2}, Lcom/ironsource/R9;->$r8$lambda$UYIivgGD__RDq4mp5pJ7W7nAVuw(Lcom/ironsource/ue;Lcom/unity3d/ironsourceads/InitListener;Lcom/ironsource/ue;)V

    return-void
.end method
