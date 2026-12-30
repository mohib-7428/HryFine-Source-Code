.class public final Lcom/five_corp/ad/internal/view/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/five_corp/ad/internal/cache/e;


# instance fields
.field public final synthetic a:Lcom/five_corp/ad/internal/view/s;


# direct methods
.method public constructor <init>(Lcom/five_corp/ad/internal/view/s;)V
    .locals 0

    iput-object p1, p0, Lcom/five_corp/ad/internal/view/r;->a:Lcom/five_corp/ad/internal/view/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Bitmap;)V
    .locals 3

    iget-object v0, p0, Lcom/five_corp/ad/internal/view/r;->a:Lcom/five_corp/ad/internal/view/s;

    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/five_corp/ad/internal/view/r;->a:Lcom/five_corp/ad/internal/view/s;

    iget-object v2, v2, Lcom/five_corp/ad/internal/view/u;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/five_corp/ad/internal/view/s;->k:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/five_corp/ad/internal/view/r;->a:Lcom/five_corp/ad/internal/view/s;

    iget-object v0, v0, Lcom/five_corp/ad/internal/view/s;->k:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/five_corp/ad/internal/view/r;->a:Lcom/five_corp/ad/internal/view/s;

    iget-object v0, p1, Lcom/five_corp/ad/internal/view/u;->c:Lcom/five_corp/ad/internal/view/h;

    iget-object p1, p1, Lcom/five_corp/ad/internal/view/s;->k:Landroid/widget/ImageView;

    .line 3
    iget-object v1, v0, Lcom/five_corp/ad/internal/view/h;->a:Landroid/widget/FrameLayout$LayoutParams;

    .line 4
    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5
    iget-object p1, p0, Lcom/five_corp/ad/internal/view/r;->a:Lcom/five_corp/ad/internal/view/s;

    iget-object p1, p1, Lcom/five_corp/ad/internal/view/u;->d:Lcom/five_corp/ad/f;

    const-wide/16 v0, -0x1

    invoke-virtual {p1, v0, v1}, Lcom/five_corp/ad/f;->a(J)V

    return-void
.end method

.method public final a(Lcom/five_corp/ad/internal/l;)V
    .locals 2

    iget-object v0, p0, Lcom/five_corp/ad/internal/view/r;->a:Lcom/five_corp/ad/internal/view/s;

    .line 1
    iget-object v0, v0, Lcom/five_corp/ad/internal/view/u;->d:Lcom/five_corp/ad/f;

    const/4 v1, 0x0

    .line 2
    invoke-virtual {v0, v1, p1}, Lcom/five_corp/ad/f;->a(ILcom/five_corp/ad/internal/l;)V

    return-void
.end method
