.class public Lcom/zhpan/bannerview/transform/ScaleInTransformer;
.super Ljava/lang/Object;
.source "ScaleInTransformer.java"

# interfaces
.implements Landroidx/viewpager2/widget/ViewPager2$PageTransformer;


# static fields
.field private static final DEFAULT_CENTER:F = 0.5f

.field public static final DEFAULT_MIN_SCALE:F = 0.85f


# instance fields
.field private final mIsRtl:Z

.field private final mMinScale:F


# direct methods
.method public constructor <init>(FZ)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mMinScale:F

    .line 32
    iput-boolean p2, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mIsRtl:Z

    return-void
.end method


# virtual methods
.method public transformPage(Landroid/view/View;F)V
    .locals 5

    .line 37
    iget-boolean v0, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mIsRtl:Z

    if-eqz v0, :cond_0

    neg-float p2, p2

    .line 40
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 41
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 43
    invoke-virtual {p1, v1}, Landroid/view/View;->setPivotY(F)V

    int-to-float v0, v0

    div-float v1, v0, v2

    .line 44
    invoke-virtual {p1, v1}, Landroid/view/View;->setPivotX(F)V

    const/high16 v1, -0x40800000    # -1.0f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_1

    .line 47
    iget p2, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mMinScale:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 48
    iget p2, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mMinScale:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    .line 49
    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotX(F)V

    goto :goto_0

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p2, v1

    const/4 v3, 0x0

    if-gtz v2, :cond_3

    cmpg-float v2, p2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    if-gez v2, :cond_2

    add-float v2, p2, v1

    .line 53
    iget v4, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mMinScale:F

    sub-float/2addr v1, v4

    mul-float/2addr v2, v1

    add-float/2addr v2, v4

    .line 54
    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleX(F)V

    .line 55
    invoke-virtual {p1, v2}, Landroid/view/View;->setScaleY(F)V

    neg-float p2, p2

    mul-float/2addr p2, v3

    add-float/2addr p2, v3

    mul-float/2addr v0, p2

    .line 56
    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotX(F)V

    goto :goto_0

    :cond_2
    sub-float p2, v1, p2

    .line 58
    iget v2, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mMinScale:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, p2

    add-float/2addr v1, v2

    .line 59
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 60
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    mul-float/2addr p2, v3

    mul-float/2addr v0, p2

    .line 61
    invoke-virtual {p1, v0}, Landroid/view/View;->setPivotX(F)V

    goto :goto_0

    .line 64
    :cond_3
    invoke-virtual {p1, v3}, Landroid/view/View;->setPivotX(F)V

    .line 65
    iget p2, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mMinScale:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleX(F)V

    .line 66
    iget p2, p0, Lcom/zhpan/bannerview/transform/ScaleInTransformer;->mMinScale:F

    invoke-virtual {p1, p2}, Landroid/view/View;->setScaleY(F)V

    :goto_0
    return-void
.end method
