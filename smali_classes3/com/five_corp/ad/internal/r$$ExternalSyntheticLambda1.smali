.class public final synthetic Lcom/five_corp/ad/internal/r$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/five_corp/ad/internal/r;

.field public final synthetic f$1:Lcom/five_corp/ad/FiveAdErrorCode;


# direct methods
.method public synthetic constructor <init>(Lcom/five_corp/ad/internal/r;Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/internal/r$$ExternalSyntheticLambda1;->f$0:Lcom/five_corp/ad/internal/r;

    iput-object p2, p0, Lcom/five_corp/ad/internal/r$$ExternalSyntheticLambda1;->f$1:Lcom/five_corp/ad/FiveAdErrorCode;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/five_corp/ad/internal/r$$ExternalSyntheticLambda1;->f$0:Lcom/five_corp/ad/internal/r;

    iget-object v1, p0, Lcom/five_corp/ad/internal/r$$ExternalSyntheticLambda1;->f$1:Lcom/five_corp/ad/FiveAdErrorCode;

    invoke-virtual {v0, v1}, Lcom/five_corp/ad/internal/r;->b(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void
.end method
