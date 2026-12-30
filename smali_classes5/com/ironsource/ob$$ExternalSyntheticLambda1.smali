.class public final synthetic Lcom/ironsource/ob$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/ob;

.field public final synthetic f$1:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/ob;Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/ob$$ExternalSyntheticLambda1;->f$0:Lcom/ironsource/ob;

    iput-object p2, p0, Lcom/ironsource/ob$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ironsource/ob$$ExternalSyntheticLambda1;->f$0:Lcom/ironsource/ob;

    iget-object v1, p0, Lcom/ironsource/ob$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/ironsource/ob;->$r8$lambda$ZOO0rzKMw39O_vjBbzRexZIE1QE(Lcom/ironsource/ob;Ljava/util/Map;)V

    return-void
.end method
