.class public final Lcom/zhpan/bannerview/transform/OverlapPageTransformer;
.super Ljava/lang/Object;
.source "OverlapPageTransformer.kt"

# interfaces
.implements Landroidx/viewpager2/widget/ViewPager2$PageTransformer;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOverlapPageTransformer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OverlapPageTransformer.kt\ncom/zhpan/bannerview/transform/OverlapPageTransformer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,113:1\n1#2:114\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0018\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0005H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/zhpan/bannerview/transform/OverlapPageTransformer;",
        "Landroidx/viewpager2/widget/ViewPager2$PageTransformer;",
        "orientation",
        "",
        "minScale",
        "",
        "unSelectedItemRotation",
        "unSelectedItemAlpha",
        "itemGap",
        "<init>",
        "(IFFFF)V",
        "scalingValue",
        "transformPage",
        "",
        "page",
        "Landroid/view/View;",
        "position",
        "bannerview_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final itemGap:F

.field private final minScale:F

.field private final orientation:I

.field private scalingValue:F

.field private final unSelectedItemAlpha:F

.field private final unSelectedItemRotation:F


# direct methods
.method public constructor <init>(IFFFF)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput p1, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->orientation:I

    .line 33
    iput p2, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->minScale:F

    .line 34
    iput p3, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->unSelectedItemRotation:F

    .line 35
    iput p4, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->unSelectedItemAlpha:F

    .line 36
    iput p5, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->itemGap:F

    const/4 p1, 0x0

    cmpg-float p3, p1, p2

    if-gtz p3, :cond_1

    const/high16 p3, 0x3f800000    # 1.0f

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_1

    cmpg-float p1, p1, p4

    if-gtz p1, :cond_0

    cmpg-float p1, p4, p3

    if-gtz p1, :cond_0

    const p1, 0x3e4ccccd    # 0.2f

    .line 46
    iput p1, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->scalingValue:F

    return-void

    .line 41
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "unSelectedItemAlpha value should be between 1.0 to 0.0"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 40
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "minScale value should be between 1.0 to 0.0"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(IFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    and-int/lit8 p7, p6, 0x2

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move v3, p2

    :goto_0
    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_1

    move v4, v0

    goto :goto_1

    :cond_1
    move v4, p3

    :goto_1
    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_2

    move v5, v0

    goto :goto_2

    :cond_2
    move v5, p4

    :goto_2
    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_3

    move v6, v0

    goto :goto_3

    :cond_3
    move v6, p5

    :goto_3
    move-object v1, p0

    move v2, p1

    .line 31
    invoke-direct/range {v1 .. v6}, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;-><init>(IFFFF)V

    return-void
.end method


# virtual methods
.method public transformPage(Landroid/view/View;F)V
    .locals 7

    const-string v0, "page"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    iget v0, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->minScale:F

    float-to-double v1, v0

    const-wide v3, 0x3fe999999999999aL    # 0.8

    cmpl-double v1, v1, v3

    if-ltz v1, :cond_0

    const v0, 0x3e4ccccd    # 0.2f

    goto :goto_0

    :cond_0
    float-to-double v0, v0

    const-wide v2, 0x3fe3333333333333L    # 0.6

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_1

    const v0, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_1
    const v0, 0x3ecccccd    # 0.4f

    :goto_0
    iput v0, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->scalingValue:F

    .line 60
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    neg-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v1, p2, v0

    .line 61
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v1, v2, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 63
    iget v3, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->unSelectedItemRotation:F

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    const/4 v6, 0x1

    if-nez v5, :cond_2

    goto :goto_2

    :cond_2
    int-to-float v5, v6

    sub-float/2addr v5, v1

    cmpl-float v1, p2, v4

    if-lez v1, :cond_3

    goto :goto_1

    :cond_3
    neg-float v3, v3

    :goto_1
    mul-float/2addr v5, v3

    .line 67
    invoke-virtual {p1, v5}, Landroid/view/View;->setRotationY(F)V

    .line 70
    :goto_2
    iget v1, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->scalingValue:F

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    sub-float v1, v2, v1

    .line 71
    iget v3, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->minScale:F

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 73
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 74
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    .line 76
    iget v3, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->itemGap:F

    float-to-int v3, v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    invoke-static {v3}, Lcom/zhpan/indicator/utils/IndicatorUtils;->dp2px(F)I

    move-result v3

    .line 77
    iget v5, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->orientation:I

    if-eqz v5, :cond_6

    if-ne v5, v6, :cond_5

    int-to-float v3, v3

    mul-float/2addr v3, p2

    cmpl-float v4, p2, v4

    if-lez v4, :cond_4

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    neg-int v4, v4

    goto :goto_3

    .line 92
    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    :goto_3
    int-to-float v4, v4

    sub-float v1, v2, v1

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    .line 88
    invoke-virtual {p1, v3}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_5

    .line 95
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 96
    const-string p2, "Gives correct orientation value, ViewPager2.ORIENTATION_HORIZONTAL or ViewPager2.ORIENTATION_VERTICAL"

    .line 95
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    int-to-float v3, v3

    mul-float/2addr v3, p2

    cmpl-float v4, p2, v4

    if-lez v4, :cond_7

    .line 82
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    neg-int v4, v4

    goto :goto_4

    .line 84
    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    :goto_4
    int-to-float v4, v4

    sub-float v1, v2, v1

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    .line 79
    invoke-virtual {p1, v3}, Landroid/view/View;->setTranslationX(F)V

    .line 100
    :goto_5
    iget v1, p0, Lcom/zhpan/bannerview/transform/OverlapPageTransformer;->unSelectedItemAlpha:F

    cmpg-float v1, v1, v2

    if-nez v1, :cond_8

    goto :goto_7

    :cond_8
    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_9

    cmpg-float v1, p2, v2

    if-gtz v1, :cond_9

    int-to-float v1, v6

    .line 104
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    sub-float/2addr v1, p2

    mul-float/2addr v1, v0

    add-float/2addr v1, v0

    goto :goto_6

    :cond_9
    mul-float/2addr p2, p2

    .line 107
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    div-float v1, v0, p2

    .line 101
    :goto_6
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    :goto_7
    return-void
.end method
