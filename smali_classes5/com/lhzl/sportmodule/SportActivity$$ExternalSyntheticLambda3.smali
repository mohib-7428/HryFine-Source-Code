.class public final synthetic Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/lhzl/sportmodule/SportActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/lhzl/sportmodule/SportActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda3;->f$0:Lcom/lhzl/sportmodule/SportActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/lhzl/sportmodule/SportActivity$$ExternalSyntheticLambda3;->f$0:Lcom/lhzl/sportmodule/SportActivity;

    invoke-virtual {v0}, Lcom/lhzl/sportmodule/SportActivity;->lambda$onLocationUpdate$0$com-lhzl-sportmodule-SportActivity()V

    return-void
.end method
