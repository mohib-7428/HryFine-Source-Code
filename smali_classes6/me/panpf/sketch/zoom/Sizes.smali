.class Lme/panpf/sketch/zoom/Sizes;
.super Ljava/lang/Object;
.source "Sizes.java"


# instance fields
.field drawableSize:Lme/panpf/sketch/zoom/Size;

.field imageSize:Lme/panpf/sketch/zoom/Size;

.field viewSize:Lme/panpf/sketch/zoom/Size;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lme/panpf/sketch/zoom/Size;

    invoke-direct {v0}, Lme/panpf/sketch/zoom/Size;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    .line 28
    new-instance v0, Lme/panpf/sketch/zoom/Size;

    invoke-direct {v0}, Lme/panpf/sketch/zoom/Size;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    .line 29
    new-instance v0, Lme/panpf/sketch/zoom/Size;

    invoke-direct {v0}, Lme/panpf/sketch/zoom/Size;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->drawableSize:Lme/panpf/sketch/zoom/Size;

    return-void
.end method


# virtual methods
.method clean()V
    .locals 2

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lme/panpf/sketch/zoom/Size;->set(II)V

    .line 61
    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v0, v1, v1}, Lme/panpf/sketch/zoom/Size;->set(II)V

    .line 62
    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->drawableSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v0, v1, v1}, Lme/panpf/sketch/zoom/Size;->set(II)V

    return-void
.end method

.method isEmpty()Z
    .locals 1

    .line 66
    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->drawableSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Size;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method resetSizes(Landroid/widget/ImageView;)V
    .locals 5

    .line 32
    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 33
    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    if-eqz v0, :cond_4

    if-nez v1, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lme/panpf/sketch/util/SketchUtils;->getLastDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 43
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 44
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    if-eqz v2, :cond_4

    if-nez v3, :cond_2

    goto :goto_0

    .line 49
    :cond_2
    iget-object v4, p0, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v4, v0, v1}, Lme/panpf/sketch/zoom/Size;->set(II)V

    .line 50
    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->drawableSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {v0, v2, v3}, Lme/panpf/sketch/zoom/Size;->set(II)V

    .line 51
    instance-of v0, p1, Lme/panpf/sketch/drawable/SketchDrawable;

    if-eqz v0, :cond_3

    instance-of v0, p1, Lme/panpf/sketch/drawable/SketchLoadingDrawable;

    if-nez v0, :cond_3

    .line 52
    check-cast p1, Lme/panpf/sketch/drawable/SketchDrawable;

    .line 53
    iget-object v0, p0, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    invoke-interface {p1}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginWidth()I

    move-result v1

    invoke-interface {p1}, Lme/panpf/sketch/drawable/SketchDrawable;->getOriginHeight()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lme/panpf/sketch/zoom/Size;->set(II)V

    goto :goto_0

    .line 55
    :cond_3
    iget-object p1, p0, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    invoke-virtual {p1, v2, v3}, Lme/panpf/sketch/zoom/Size;->set(II)V

    :cond_4
    :goto_0
    return-void
.end method
