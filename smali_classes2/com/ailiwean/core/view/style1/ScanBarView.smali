.class public final Lcom/ailiwean/core/view/style1/ScanBarView;
.super Landroid/widget/FrameLayout;
.source "ScanBarView.kt"

# interfaces
.implements Lcom/ailiwean/core/view/ScanBarCallBack;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nScanBarView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ScanBarView.kt\ncom/ailiwean/core/view/style1/ScanBarView\n*L\n1#1,87:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u00012\u00020\u0002B%\u0008\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\u0008\u0010\u0015\u001a\u00020\u0016H\u0016J\u0006\u0010\u0017\u001a\u00020\u0016J\u0008\u0010\u0018\u001a\u00020\u0016H\u0016J\u0006\u0010\u0019\u001a\u00020\u0016J\u0008\u0010\u001a\u001a\u00020\u0016H\u0016R\u000e\u0010\n\u001a\u00020\u000bX\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000f\u001a\u00020\u00108BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0013\u0010\u0014\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/ailiwean/core/view/style1/ScanBarView;",
        "Landroid/widget/FrameLayout;",
        "Lcom/ailiwean/core/view/ScanBarCallBack;",
        "context",
        "Landroid/content/Context;",
        "attributeSet",
        "Landroid/util/AttributeSet;",
        "def",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "ALPHA_LENGHT",
        "",
        "BAR_HEIGHT",
        "animator",
        "Landroid/animation/ValueAnimator;",
        "barView",
        "Landroid/widget/ImageView;",
        "getBarView",
        "()Landroid/widget/ImageView;",
        "barView$delegate",
        "Lkotlin/Lazy;",
        "cameraStartLaterInit",
        "",
        "startAnim",
        "startScanAnimator",
        "stopAnim",
        "stopScanAnimator",
        "module_camera_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lkotlin/reflect/KProperty;


# instance fields
.field private final ALPHA_LENGHT:F

.field private final BAR_HEIGHT:I

.field private _$_findViewCache:Ljava/util/HashMap;

.field private animator:Landroid/animation/ValueAnimator;

.field private final barView$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x1

    new-array v0, v0, [Lkotlin/reflect/KProperty;

    new-instance v1, Lkotlin/jvm/internal/PropertyReference1Impl;

    const-class v2, Lcom/ailiwean/core/view/style1/ScanBarView;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    const-string v3, "barView"

    const-string v4, "getBarView()Landroid/widget/ImageView;"

    invoke-direct {v1, v2, v3, v4}, Lkotlin/jvm/internal/PropertyReference1Impl;-><init>(Lkotlin/reflect/KDeclarationContainer;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lkotlin/jvm/internal/Reflection;->property1(Lkotlin/jvm/internal/PropertyReference1;)Lkotlin/reflect/KProperty1;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/ailiwean/core/view/style1/ScanBarView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/ailiwean/core/view/style1/ScanBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/ailiwean/core/view/style1/ScanBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 24
    sget-object p2, Lcom/ailiwean/core/Utils;->INSTANCE:Lcom/ailiwean/core/Utils;

    const/high16 p3, 0x41a00000    # 20.0f

    invoke-virtual {p2, p3}, Lcom/ailiwean/core/Utils;->dp2px(F)I

    move-result p2

    iput p2, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->BAR_HEIGHT:I

    const p2, 0x3e4ccccd    # 0.2f

    .line 26
    iput p2, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->ALPHA_LENGHT:F

    .line 28
    new-instance p2, Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;

    invoke-direct {p2, p0, p1}, Lcom/ailiwean/core/view/style1/ScanBarView$barView$2;-><init>(Lcom/ailiwean/core/view/style1/ScanBarView;Landroid/content/Context;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->barView$delegate:Lkotlin/Lazy;

    .line 36
    new-instance p1, Lcom/ailiwean/core/view/style1/ScanBarView$1;

    invoke-direct {p1, p0}, Lcom/ailiwean/core/view/style1/ScanBarView$1;-><init>(Lcom/ailiwean/core/view/style1/ScanBarView;)V

    check-cast p1, Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/ailiwean/core/view/style1/ScanBarView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    .line 21
    move-object p5, p2

    check-cast p5, Landroid/util/AttributeSet;

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/ailiwean/core/view/style1/ScanBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$getBAR_HEIGHT$p(Lcom/ailiwean/core/view/style1/ScanBarView;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->BAR_HEIGHT:I

    return p0
.end method

.method public static final synthetic access$getBarView$p(Lcom/ailiwean/core/view/style1/ScanBarView;)Landroid/widget/ImageView;
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/ailiwean/core/view/style1/ScanBarView;->getBarView()Landroid/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method private final getBarView()Landroid/widget/ImageView;
    .locals 3

    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->barView$delegate:Lkotlin/Lazy;

    sget-object v1, Lcom/ailiwean/core/view/style1/ScanBarView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    return-object v0
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public cameraStartLaterInit()V
    .locals 0

    return-void
.end method

.method public final startAnim()V
    .locals 5

    .line 45
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 49
    :cond_2
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanBarView;->getMeasuredHeight()I

    move-result v0

    if-nez v0, :cond_3

    return-void

    .line 52
    :cond_3
    iget v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->ALPHA_LENGHT:F

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanBarView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    .line 54
    invoke-virtual {p0, v1}, Lcom/ailiwean/core/view/style1/ScanBarView;->setVisibility(I)V

    .line 55
    iget v2, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->BAR_HEIGHT:I

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanBarView;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x2

    new-array v4, v4, [F

    aput v2, v4, v1

    const/4 v1, 0x1

    aput v3, v4, v1

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    const-wide/16 v3, 0xfa0

    .line 56
    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_4

    .line 57
    new-instance v3, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;

    invoke-direct {v3, p0, v0}, Lcom/ailiwean/core/view/style1/ScanBarView$startAnim$1;-><init>(Lcom/ailiwean/core/view/style1/ScanBarView;F)V

    check-cast v3, Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 66
    :cond_4
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_5

    const v2, 0x7ffffffe

    invoke-virtual {v0, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 67
    :cond_5
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_6

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 68
    :cond_6
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_7
    return-void
.end method

.method public startScanAnimator()V
    .locals 0

    .line 77
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanBarView;->startAnim()V

    return-void
.end method

.method public final stopAnim()V
    .locals 1

    const/4 v0, 0x4

    .line 72
    invoke-virtual {p0, v0}, Lcom/ailiwean/core/view/style1/ScanBarView;->setVisibility(I)V

    .line 73
    iget-object v0, p0, Lcom/ailiwean/core/view/style1/ScanBarView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method public stopScanAnimator()V
    .locals 0

    .line 85
    invoke-virtual {p0}, Lcom/ailiwean/core/view/style1/ScanBarView;->stopAnim()V

    return-void
.end method
