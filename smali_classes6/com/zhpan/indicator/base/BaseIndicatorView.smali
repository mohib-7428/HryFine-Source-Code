.class public Lcom/zhpan/indicator/base/BaseIndicatorView;
.super Landroid/view/View;
.source "BaseIndicatorView.kt"

# interfaces
.implements Lcom/zhpan/indicator/base/IIndicator;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBaseIndicatorView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BaseIndicatorView.kt\ncom/zhpan/indicator/base/BaseIndicatorView\n*L\n1#1,293:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000U\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008*\n\u0002\u0010\u000b\n\u0000*\u0001\u0015\u0008\u0016\u0018\u00002\u00020\u00012\u00020\u0002B\u001f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0006\u0010\u001b\u001a\u00020\u0008J\u0006\u0010\u001c\u001a\u00020\u000bJ\u0006\u0010\u001d\u001a\u00020\u0008J\u0006\u0010\u001e\u001a\u00020\u000bJ\u0006\u0010\u001f\u001a\u00020\u000bJ\u0006\u0010 \u001a\u00020\u0008J\u0006\u0010!\u001a\u00020\u0008J\u0006\u0010\"\u001a\u00020\u000bJ\u0008\u0010#\u001a\u00020$H\u0016J\u0010\u0010%\u001a\u00020$2\u0006\u0010&\u001a\u00020\u0008H\u0016J \u0010\'\u001a\u00020$2\u0006\u0010(\u001a\u00020\u00082\u0006\u0010)\u001a\u00020\u000b2\u0006\u0010*\u001a\u00020\u0008H\u0016J\u0010\u0010+\u001a\u00020$2\u0006\u0010(\u001a\u00020\u0008H\u0016J\u0018\u0010,\u001a\u00020$2\u0006\u0010(\u001a\u00020\u00082\u0006\u0010)\u001a\u00020\u000bH\u0002J\u0010\u0010-\u001a\u00020$2\u0008\u0008\u0001\u0010.\u001a\u00020\u0008J\u0010\u0010/\u001a\u00020$2\u0008\u0008\u0001\u0010\n\u001a\u00020\u000bJ\u000e\u00100\u001a\u00020$2\u0006\u00101\u001a\u00020\u0008J\u000e\u00102\u001a\u00020$2\u0006\u00103\u001a\u00020\u000bJ\u0010\u00104\u001a\u00020$2\u0006\u00105\u001a\u00020\u000fH\u0016J\u000e\u00106\u001a\u00020\u00002\u0006\u00107\u001a\u00020\u0008J\u0010\u00108\u001a\u00020$2\u0008\u0008\u0001\u0010.\u001a\u00020\u0008J\u000e\u00109\u001a\u00020$2\u0006\u0010:\u001a\u00020\u000bJ\u000e\u0010;\u001a\u00020\u00002\u0006\u0010<\u001a\u00020\u0008J\u000e\u0010=\u001a\u00020\u00002\u0006\u0010>\u001a\u00020\u0008J\u000e\u0010?\u001a\u00020$2\u0006\u0010@\u001a\u00020\u000bJ\u001a\u0010A\u001a\u00020\u00002\u0008\u0008\u0001\u0010.\u001a\u00020\u00082\u0008\u0008\u0001\u0010B\u001a\u00020\u0008J\u000e\u0010C\u001a\u00020\u00002\u0006\u0010D\u001a\u00020\u000bJ\u000e\u0010E\u001a\u00020\u00002\u0006\u0010F\u001a\u00020\u000bJ\u0010\u0010G\u001a\u00020\u00002\u0008\u0008\u0001\u0010H\u001a\u00020\u000bJ\u001a\u0010G\u001a\u00020\u00002\u0008\u0008\u0001\u0010:\u001a\u00020\u000b2\u0008\u0008\u0001\u0010I\u001a\u00020\u000bJ\u0008\u0010J\u001a\u00020$H\u0002J\u000e\u0010K\u001a\u00020$2\u0006\u0010L\u001a\u00020\u0018J\u000e\u0010K\u001a\u00020$2\u0006\u0010M\u001a\u00020\u001aJ\u000e\u0010N\u001a\u00020$2\u0006\u0010N\u001a\u00020OR\u0011\u0010\n\u001a\u00020\u000b8F\u00a2\u0006\u0006\u001a\u0004\u0008\u000c\u0010\rR\u001a\u0010\u000e\u001a\u00020\u000fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u0010\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0016R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006P"
    }
    d2 = {
        "Lcom/zhpan/indicator/base/BaseIndicatorView;",
        "Landroid/view/View;",
        "Lcom/zhpan/indicator/base/IIndicator;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "defStyleAttr",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "checkedSliderWidth",
        "",
        "getCheckedSliderWidth",
        "()F",
        "mIndicatorOptions",
        "Lcom/zhpan/indicator/option/IndicatorOptions;",
        "getMIndicatorOptions",
        "()Lcom/zhpan/indicator/option/IndicatorOptions;",
        "setMIndicatorOptions",
        "(Lcom/zhpan/indicator/option/IndicatorOptions;)V",
        "mOnPageChangeCallback",
        "com/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1",
        "Lcom/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1;",
        "mViewPager",
        "Landroidx/viewpager/widget/ViewPager;",
        "mViewPager2",
        "Landroidx/viewpager2/widget/ViewPager2;",
        "getCheckedColor",
        "getCheckedSlideWidth",
        "getCurrentPosition",
        "getIndicatorGap",
        "getNormalSlideWidth",
        "getPageSize",
        "getSlideMode",
        "getSlideProgress",
        "notifyDataChanged",
        "",
        "onPageScrollStateChanged",
        "state",
        "onPageScrolled",
        "position",
        "positionOffset",
        "positionOffsetPixels",
        "onPageSelected",
        "scrollSlider",
        "setCheckedColor",
        "normalColor",
        "setCheckedSlideWidth",
        "setCurrentPosition",
        "currentPosition",
        "setIndicatorGap",
        "indicatorGap",
        "setIndicatorOptions",
        "options",
        "setIndicatorStyle",
        "indicatorStyle",
        "setNormalColor",
        "setNormalSlideWidth",
        "normalSliderWidth",
        "setPageSize",
        "pageSize",
        "setSlideMode",
        "slideMode",
        "setSlideProgress",
        "slideProgress",
        "setSliderColor",
        "selectedColor",
        "setSliderGap",
        "sliderGap",
        "setSliderHeight",
        "sliderHeight",
        "setSliderWidth",
        "sliderWidth",
        "selectedSliderWidth",
        "setupViewPager",
        "setupWithViewPager",
        "viewPager",
        "viewPager2",
        "showIndicatorWhenOneItem",
        "",
        "indicator_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

.field private final mOnPageChangeCallback:Lcom/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private mViewPager2:Landroidx/viewpager2/widget/ViewPager2;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 62
    new-instance p1, Lcom/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1;

    invoke-direct {p1, p0}, Lcom/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1;-><init>(Lcom/zhpan/indicator/base/BaseIndicatorView;)V

    iput-object p1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mOnPageChangeCallback:Lcom/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1;

    .line 81
    new-instance p1, Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-direct {p1}, Lcom/zhpan/indicator/option/IndicatorOptions;-><init>()V

    iput-object p1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    return-void
.end method

.method private final scrollSlider(IF)V
    .locals 4

    .line 108
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getSlideMode()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getSlideMode()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->getPageSize()I

    move-result v0

    rem-int v0, p1, v0

    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->getPageSize()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_2

    float-to-double v0, p2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double p2, v0, v2

    const/4 v0, 0x0

    if-gez p2, :cond_1

    .line 115
    invoke-virtual {p0, p1}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setCurrentPosition(I)V

    .line 116
    invoke-virtual {p0, v0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setSlideProgress(F)V

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 118
    invoke-virtual {p0, p1}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setCurrentPosition(I)V

    .line 119
    invoke-virtual {p0, v0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setSlideProgress(F)V

    goto :goto_1

    .line 122
    :cond_2
    invoke-virtual {p0, p1}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setCurrentPosition(I)V

    .line 123
    invoke-virtual {p0, p2}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setSlideProgress(F)V

    goto :goto_1

    .line 110
    :cond_3
    :goto_0
    invoke-virtual {p0, p1}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setCurrentPosition(I)V

    .line 111
    invoke-virtual {p0, p2}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setSlideProgress(F)V

    :goto_1
    return-void
.end method

.method private final setupViewPager()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_4

    if-eqz v0, :cond_0

    .line 136
    move-object v1, p0

    check-cast v1, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_1

    move-object v1, p0

    check-cast v1, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 138
    :cond_1
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 139
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-nez v0, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    const-string v1, "mViewPager!!.adapter!!"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setPageSize(I)Lcom/zhpan/indicator/base/BaseIndicatorView;

    .line 143
    :cond_4
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v0, :cond_9

    if-eqz v0, :cond_5

    .line 144
    iget-object v1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mOnPageChangeCallback:Lcom/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1;

    check-cast v1, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;

    invoke-virtual {v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->unregisterOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    .line 145
    :cond_5
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mOnPageChangeCallback:Lcom/zhpan/indicator/base/BaseIndicatorView$mOnPageChangeCallback$1;

    check-cast v1, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;

    invoke-virtual {v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->registerOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V

    .line 146
    :cond_6
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 147
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    if-nez v0, :cond_7

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_7
    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-nez v0, :cond_8

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_8
    const-string v1, "mViewPager2!!.adapter!!"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setPageSize(I)Lcom/zhpan/indicator/base/BaseIndicatorView;

    :cond_9
    return-void
.end method


# virtual methods
.method public final getCheckedColor()I
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getCheckedSliderColor()I

    move-result v0

    return v0
.end method

.method public final getCheckedSlideWidth()F
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getCheckedSliderWidth()F

    move-result v0

    return v0
.end method

.method public final getCheckedSliderWidth()F
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getCheckedSliderWidth()F

    move-result v0

    return v0
.end method

.method public final getCurrentPosition()I
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getCurrentPosition()I

    move-result v0

    return v0
.end method

.method public final getIndicatorGap()F
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getSliderGap()F

    move-result v0

    return v0
.end method

.method public final getMIndicatorOptions()Lcom/zhpan/indicator/option/IndicatorOptions;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    return-object v0
.end method

.method public final getNormalSlideWidth()F
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getNormalSliderWidth()F

    move-result v0

    return v0
.end method

.method public final getPageSize()I
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getPageSize()I

    move-result v0

    return v0
.end method

.method public final getSlideMode()I
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getSlideMode()I

    move-result v0

    return v0
.end method

.method public final getSlideProgress()F
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0}, Lcom/zhpan/indicator/option/IndicatorOptions;->getSlideProgress()F

    move-result v0

    return v0
.end method

.method public notifyDataChanged()V
    .locals 0

    .line 129
    invoke-direct {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setupViewPager()V

    .line 130
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->requestLayout()V

    .line 131
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->invalidate()V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->getSlideMode()I

    move-result p3

    if-eqz p3, :cond_0

    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->getPageSize()I

    move-result p3

    const/4 v0, 0x1

    if-le p3, v0, :cond_0

    .line 98
    invoke-direct {p0, p1, p2}, Lcom/zhpan/indicator/base/BaseIndicatorView;->scrollSlider(IF)V

    .line 99
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->invalidate()V

    :cond_0
    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 85
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->getSlideMode()I

    move-result v0

    if-nez v0, :cond_0

    .line 86
    invoke-virtual {p0, p1}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setCurrentPosition(I)V

    const/4 p1, 0x0

    .line 87
    invoke-virtual {p0, p1}, Lcom/zhpan/indicator/base/BaseIndicatorView;->setSlideProgress(F)V

    .line 88
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->invalidate()V

    :cond_0
    return-void
.end method

.method public final setCheckedColor(I)V
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setCheckedSliderColor(I)V

    return-void
.end method

.method public final setCheckedSlideWidth(F)V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setCheckedSliderWidth(F)V

    return-void
.end method

.method public final setCurrentPosition(I)V
    .locals 1

    .line 172
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setCurrentPosition(I)V

    return-void
.end method

.method public final setIndicatorGap(F)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSliderGap(F)V

    return-void
.end method

.method public setIndicatorOptions(Lcom/zhpan/indicator/option/IndicatorOptions;)V
    .locals 1

    const-string v0, "options"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 290
    iput-object p1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    return-void
.end method

.method public final setIndicatorStyle(I)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setIndicatorStyle(I)V

    return-object p0
.end method

.method public final setMIndicatorOptions(Lcom/zhpan/indicator/option/IndicatorOptions;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    iput-object p1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    return-void
.end method

.method public final setNormalColor(I)V
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setNormalSliderColor(I)V

    return-void
.end method

.method public final setNormalSlideWidth(F)V
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setNormalSliderWidth(F)V

    return-void
.end method

.method public final setPageSize(I)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setPageSize(I)V

    return-object p0
.end method

.method public final setSlideMode(I)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSlideMode(I)V

    return-object p0
.end method

.method public final setSlideProgress(F)V
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSlideProgress(F)V

    return-void
.end method

.method public final setSliderColor(II)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1, p2}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSliderColor(II)V

    return-object p0
.end method

.method public final setSliderGap(F)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSliderGap(F)V

    return-object p0
.end method

.method public final setSliderHeight(F)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 268
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSliderHeight(F)V

    return-object p0
.end method

.method public final setSliderWidth(F)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSliderWidth(F)V

    return-object p0
.end method

.method public final setSliderWidth(FF)Lcom/zhpan/indicator/base/BaseIndicatorView;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1, p2}, Lcom/zhpan/indicator/option/IndicatorOptions;->setSliderWidth(FF)V

    return-object p0
.end method

.method public final setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    const-string v0, "viewPager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 273
    iput-object p1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 274
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->notifyDataChanged()V

    return-void
.end method

.method public final setupWithViewPager(Landroidx/viewpager2/widget/ViewPager2;)V
    .locals 1

    const-string v0, "viewPager2"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 278
    iput-object p1, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mViewPager2:Landroidx/viewpager2/widget/ViewPager2;

    .line 279
    invoke-virtual {p0}, Lcom/zhpan/indicator/base/BaseIndicatorView;->notifyDataChanged()V

    return-void
.end method

.method public final showIndicatorWhenOneItem(Z)V
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/zhpan/indicator/base/BaseIndicatorView;->mIndicatorOptions:Lcom/zhpan/indicator/option/IndicatorOptions;

    invoke-virtual {v0, p1}, Lcom/zhpan/indicator/option/IndicatorOptions;->setShowIndicatorOneItem(Z)V

    return-void
.end method
