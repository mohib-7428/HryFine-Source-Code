.class public final Lcom/five_corp/ad/internal/layouter/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Boolean;

.field public final b:Lcom/five_corp/ad/internal/ad/fullscreen/e;

.field public final c:Lcom/five_corp/ad/internal/ad/custom_layout/c;

.field public final d:Lcom/five_corp/ad/internal/ad/custom_layout/c;

.field public final e:Lcom/five_corp/ad/internal/ad/h;

.field public final f:Lcom/five_corp/ad/internal/ad/h;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/ad/fullscreen/g;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/g;->b:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->a:Ljava/lang/Boolean;

    iget-object v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/g;->c:Lcom/five_corp/ad/internal/ad/fullscreen/e;

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->b:Lcom/five_corp/ad/internal/ad/fullscreen/e;

    iget-object v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/g;->e:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->c:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    iget-object v1, p1, Lcom/five_corp/ad/internal/ad/fullscreen/g;->g:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    if-eqz v1, :cond_0

    move-object v0, v1

    :cond_0
    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->d:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    iget-object v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/g;->d:Lcom/five_corp/ad/internal/ad/h;

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->e:Lcom/five_corp/ad/internal/ad/h;

    iget-object p1, p1, Lcom/five_corp/ad/internal/ad/fullscreen/g;->f:Lcom/five_corp/ad/internal/ad/h;

    if-eqz p1, :cond_1

    move-object v0, p1

    :cond_1
    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->f:Lcom/five_corp/ad/internal/ad/h;

    return-void
.end method

.method public constructor <init>(Lcom/five_corp/ad/internal/ad/fullscreen/k;)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/k;->a:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->a:Ljava/lang/Boolean;

    iget-object v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/k;->c:Lcom/five_corp/ad/internal/ad/fullscreen/e;

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->b:Lcom/five_corp/ad/internal/ad/fullscreen/e;

    iget-object v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/k;->e:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->c:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    iget-object v1, p1, Lcom/five_corp/ad/internal/ad/fullscreen/k;->g:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    if-eqz v1, :cond_0

    move-object v0, v1

    :cond_0
    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->d:Lcom/five_corp/ad/internal/ad/custom_layout/c;

    iget-object v0, p1, Lcom/five_corp/ad/internal/ad/fullscreen/k;->d:Lcom/five_corp/ad/internal/ad/h;

    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->e:Lcom/five_corp/ad/internal/ad/h;

    iget-object p1, p1, Lcom/five_corp/ad/internal/ad/fullscreen/k;->f:Lcom/five_corp/ad/internal/ad/h;

    if-eqz p1, :cond_1

    move-object v0, p1

    :cond_1
    iput-object v0, p0, Lcom/five_corp/ad/internal/layouter/e;->f:Lcom/five_corp/ad/internal/ad/h;

    return-void
.end method
