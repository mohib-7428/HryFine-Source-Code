.class public final Lcom/five_corp/ad/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/five_corp/ad/internal/adselector/b;


# instance fields
.field public final synthetic a:Lcom/five_corp/ad/h;

.field public final synthetic b:Lcom/five_corp/ad/i;

.field public final synthetic c:Lcom/five_corp/ad/AdLoader;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/AdLoader;Lcom/five_corp/ad/h;Lcom/five_corp/ad/i;)V
    .locals 0

    iput-object p1, p0, Lcom/five_corp/ad/g;->c:Lcom/five_corp/ad/AdLoader;

    iput-object p2, p0, Lcom/five_corp/ad/g;->a:Lcom/five_corp/ad/h;

    iput-object p3, p0, Lcom/five_corp/ad/g;->b:Lcom/five_corp/ad/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/five_corp/ad/i;Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 0

    .line 1
    invoke-interface {p0, p1}, Lcom/five_corp/ad/i;->onError(Lcom/five_corp/ad/FiveAdErrorCode;)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/five_corp/ad/FiveAdErrorCode;)V
    .locals 3

    .line 3
    iget-object v0, p0, Lcom/five_corp/ad/g;->c:Lcom/five_corp/ad/AdLoader;

    iget-object v0, v0, Lcom/five_corp/ad/AdLoader;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/five_corp/ad/g;->b:Lcom/five_corp/ad/i;

    new-instance v2, Lcom/five_corp/ad/g$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/five_corp/ad/g$$ExternalSyntheticLambda0;-><init>(Lcom/five_corp/ad/i;Lcom/five_corp/ad/FiveAdErrorCode;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/context/h;)V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/five_corp/ad/g;->c:Lcom/five_corp/ad/AdLoader;

    iget-object v1, p0, Lcom/five_corp/ad/g;->a:Lcom/five_corp/ad/h;

    invoke-virtual {v0, v1, p1}, Lcom/five_corp/ad/AdLoader;->c(Lcom/five_corp/ad/h;Lcom/five_corp/ad/internal/context/h;)V

    return-void
.end method
