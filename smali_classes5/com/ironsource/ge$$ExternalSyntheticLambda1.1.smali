.class public final synthetic Lcom/ironsource/ge$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/ge;

.field public final synthetic f$1:Lcom/ironsource/mediationsdk/logger/IronSourceError;


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/ge;Lcom/ironsource/mediationsdk/logger/IronSourceError;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/ge$$ExternalSyntheticLambda1;->f$0:Lcom/ironsource/ge;

    iput-object p2, p0, Lcom/ironsource/ge$$ExternalSyntheticLambda1;->f$1:Lcom/ironsource/mediationsdk/logger/IronSourceError;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/ironsource/ge$$ExternalSyntheticLambda1;->f$0:Lcom/ironsource/ge;

    iget-object v1, p0, Lcom/ironsource/ge$$ExternalSyntheticLambda1;->f$1:Lcom/ironsource/mediationsdk/logger/IronSourceError;

    invoke-static {v0, v1}, Lcom/ironsource/ge;->$r8$lambda$9bQkkEFUX5e0d1GXHbvLK5MXt0Y(Lcom/ironsource/ge;Lcom/ironsource/mediationsdk/logger/IronSourceError;)V

    return-void
.end method
