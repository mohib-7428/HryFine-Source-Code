.class public final Lcom/five_corp/ad/internal/movie/exoplayer/h;
.super Lcom/five_corp/ad/internal/movie/exoplayer/f;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/movie/exoplayer/l;Lcom/five_corp/ad/internal/movie/exoplayer/n;Lcom/five_corp/ad/internal/movie/exoplayer/a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/five_corp/ad/internal/movie/exoplayer/f;-><init>(Lcom/five_corp/ad/internal/movie/exoplayer/l;Lcom/five_corp/ad/internal/movie/exoplayer/n;Lcom/five_corp/ad/internal/movie/exoplayer/a;)V

    return-void
.end method


# virtual methods
.method public final a()Lcom/five_corp/ad/internal/movie/exoplayer/k;
    .locals 0

    return-object p0
.end method

.method public final a(J)Lcom/five_corp/ad/internal/movie/exoplayer/k;
    .locals 3

    iget-object v0, p0, Lcom/five_corp/ad/internal/movie/exoplayer/f;->b:Lcom/five_corp/ad/internal/movie/exoplayer/n;

    .line 2
    invoke-virtual {v0}, Lcom/five_corp/ad/internal/movie/exoplayer/n;->a()V

    .line 3
    iget-object v0, v0, Lcom/five_corp/ad/internal/movie/exoplayer/n;->c:Lcom/five_corp/ad/internal/view/E;

    .line 4
    iget-object v1, v0, Lcom/five_corp/ad/internal/view/E;->d:Landroid/os/Handler;

    .line 5
    new-instance v2, Lcom/five_corp/ad/internal/view/y;

    invoke-direct {v2, v0}, Lcom/five_corp/ad/internal/view/y;-><init>(Lcom/five_corp/ad/internal/view/E;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 6
    iget-object v0, p0, Lcom/five_corp/ad/internal/movie/exoplayer/f;->c:Lcom/five_corp/ad/internal/movie/exoplayer/a;

    invoke-virtual {v0, p1, p2}, Lcom/five_corp/ad/internal/movie/exoplayer/a;->d(J)V

    new-instance p1, Lcom/five_corp/ad/internal/movie/exoplayer/e;

    iget-object p2, p0, Lcom/five_corp/ad/internal/movie/exoplayer/f;->a:Lcom/five_corp/ad/internal/movie/exoplayer/l;

    iget-object v0, p0, Lcom/five_corp/ad/internal/movie/exoplayer/f;->b:Lcom/five_corp/ad/internal/movie/exoplayer/n;

    iget-object v1, p0, Lcom/five_corp/ad/internal/movie/exoplayer/f;->c:Lcom/five_corp/ad/internal/movie/exoplayer/a;

    invoke-direct {p1, p2, v0, v1}, Lcom/five_corp/ad/internal/movie/exoplayer/e;-><init>(Lcom/five_corp/ad/internal/movie/exoplayer/l;Lcom/five_corp/ad/internal/movie/exoplayer/n;Lcom/five_corp/ad/internal/movie/exoplayer/a;)V

    return-object p1
.end method
