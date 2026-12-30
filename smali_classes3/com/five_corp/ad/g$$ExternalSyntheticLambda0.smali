.class public final synthetic Lcom/five_corp/ad/g$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/five_corp/ad/i;

.field public final synthetic f$1:Lcom/five_corp/ad/FiveAdErrorCode;


# direct methods
.method public synthetic constructor <init>(Lcom/five_corp/ad/i;Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/five_corp/ad/g$$ExternalSyntheticLambda0;->f$0:Lcom/five_corp/ad/i;

    iput-object p2, p0, Lcom/five_corp/ad/g$$ExternalSyntheticLambda0;->f$1:Lcom/five_corp/ad/FiveAdErrorCode;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/five_corp/ad/g$$ExternalSyntheticLambda0;->f$0:Lcom/five_corp/ad/i;

    iget-object v1, p0, Lcom/five_corp/ad/g$$ExternalSyntheticLambda0;->f$1:Lcom/five_corp/ad/FiveAdErrorCode;

    invoke-static {v0, v1}, Lcom/five_corp/ad/g;->a(Lcom/five_corp/ad/i;Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void
.end method
