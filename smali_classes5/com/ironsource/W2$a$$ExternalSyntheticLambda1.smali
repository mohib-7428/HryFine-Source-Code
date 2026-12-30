.class public final synthetic Lcom/ironsource/W2$a$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ironsource/U0;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/ironsource/U0;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ironsource/W2$a$$ExternalSyntheticLambda1;->f$0:Lcom/ironsource/U0;

    iput-wide p2, p0, Lcom/ironsource/W2$a$$ExternalSyntheticLambda1;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/ironsource/W2$a$$ExternalSyntheticLambda1;->f$0:Lcom/ironsource/U0;

    iget-wide v1, p0, Lcom/ironsource/W2$a$$ExternalSyntheticLambda1;->f$1:J

    invoke-static {v0, v1, v2}, Lcom/ironsource/W2$a;->$r8$lambda$lknSSoWcK1b6l_WOaHk2MRF9lfM(Lcom/ironsource/U0;J)V

    return-void
.end method
