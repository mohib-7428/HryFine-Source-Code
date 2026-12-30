.class public final synthetic Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/five_corp/ad/internal/q;

.field public final synthetic f$1:J

.field public final synthetic f$2:D


# direct methods
.method public synthetic constructor <init>(Lcom/five_corp/ad/internal/q;JD)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;->f$0:Lcom/five_corp/ad/internal/q;

    iput-wide p2, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;->f$1:J

    iput-wide p4, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;->f$2:D

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;->f$0:Lcom/five_corp/ad/internal/q;

    iget-wide v1, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;->f$1:J

    iget-wide v3, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda11;->f$2:D

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/five_corp/ad/internal/q;->g(JD)V

    return-void
.end method
