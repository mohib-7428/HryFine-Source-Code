.class public final synthetic Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/five_corp/ad/internal/q;

.field public final synthetic f$1:J

.field public final synthetic f$2:D

.field public final synthetic f$3:Lcom/five_corp/ad/internal/ad/beacon/a;


# direct methods
.method public synthetic constructor <init>(Lcom/five_corp/ad/internal/q;JDLcom/five_corp/ad/internal/ad/beacon/a;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$0:Lcom/five_corp/ad/internal/q;

    iput-wide p2, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$1:J

    iput-wide p4, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$2:D

    iput-object p6, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$3:Lcom/five_corp/ad/internal/ad/beacon/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$0:Lcom/five_corp/ad/internal/q;

    iget-wide v1, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$1:J

    iget-wide v3, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$2:D

    iget-object v5, p0, Lcom/five_corp/ad/internal/q$$ExternalSyntheticLambda6;->f$3:Lcom/five_corp/ad/internal/ad/beacon/a;

    invoke-virtual/range {v0 .. v5}, Lcom/five_corp/ad/internal/q;->a(JDLcom/five_corp/ad/internal/ad/beacon/a;)V

    return-void
.end method
