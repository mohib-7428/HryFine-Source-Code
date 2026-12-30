.class public Lme/panpf/sketch/zoom/ImageZoomer;
.super Ljava/lang/Object;
.source "ImageZoomer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/ImageZoomer$OnRotateChangeListener;,
        Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;,
        Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;,
        Lme/panpf/sketch/zoom/ImageZoomer$OnMatrixChangeListener;,
        Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;,
        Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;
    }
.end annotation


# static fields
.field public static final NAME:Ljava/lang/String; = "ImageZoomer"


# instance fields
.field private allowParentInterceptOnEdge:Z

.field private blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

.field private imageView:Landroid/widget/ImageView;

.field private onDragFlingListener:Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;

.field private onMatrixChangeListenerList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lme/panpf/sketch/zoom/ImageZoomer$OnMatrixChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private onRotateChangeListener:Lme/panpf/sketch/zoom/ImageZoomer$OnRotateChangeListener;

.field private onScaleChangeListener:Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;

.field private onViewLongPressListener:Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;

.field private onViewTapListener:Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;

.field private readMode:Z

.field private rotateDegrees:I

.field private scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

.field private scaleType:Landroid/widget/ImageView$ScaleType;

.field private scales:Lme/panpf/sketch/zoom/Scales;

.field private scrollBarHelper:Lme/panpf/sketch/zoom/ScrollBarHelper;

.field private sizes:Lme/panpf/sketch/zoom/Sizes;

.field private tapHelper:Lme/panpf/sketch/zoom/TapHelper;

.field private zoomDuration:I

.field private zoomInterpolator:Landroid/view/animation/Interpolator;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lme/panpf/sketch/zoom/Sizes;

    invoke-direct {v0}, Lme/panpf/sketch/zoom/Sizes;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    .line 49
    new-instance v0, Lme/panpf/sketch/zoom/Scales;

    invoke-direct {v0}, Lme/panpf/sketch/zoom/Scales;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    const/16 v0, 0xc8

    .line 52
    iput v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->zoomDuration:I

    .line 54
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->zoomInterpolator:Landroid/view/animation/Interpolator;

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->allowParentInterceptOnEdge:Z

    .line 69
    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 71
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    .line 73
    new-instance p1, Lme/panpf/sketch/zoom/TapHelper;

    invoke-direct {p1, v0, p0}, Lme/panpf/sketch/zoom/TapHelper;-><init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->tapHelper:Lme/panpf/sketch/zoom/TapHelper;

    .line 74
    new-instance p1, Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-direct {p1, v0, p0}, Lme/panpf/sketch/zoom/ScaleDragHelper;-><init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    .line 75
    new-instance p1, Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-direct {p1, v0, p0}, Lme/panpf/sketch/zoom/ScrollBarHelper;-><init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scrollBarHelper:Lme/panpf/sketch/zoom/ScrollBarHelper;

    .line 76
    new-instance p1, Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-direct {p1, v0, p0}, Lme/panpf/sketch/zoom/BlockDisplayer;-><init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V

    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    return-void
.end method


# virtual methods
.method public addOnMatrixChangeListener(Lme/panpf/sketch/zoom/ImageZoomer$OnMatrixChangeListener;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 611
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 612
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    .line 614
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public getBaseZoomScale()F
    .locals 1

    .line 402
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDefaultZoomScale()F

    move-result v0

    return v0
.end method

.method public getBlockDisplayer()Lme/panpf/sketch/zoom/BlockDisplayer;
    .locals 1

    .line 342
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    return-object v0
.end method

.method public getDoubleClickZoomScales()[F
    .locals 1

    .line 459
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget-object v0, v0, Lme/panpf/sketch/zoom/Scales;->doubleClickZoomScales:[F

    return-object v0
.end method

.method public getDrawMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 373
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public getDrawRect(Landroid/graphics/RectF;)V
    .locals 1

    .line 380
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawRect(Landroid/graphics/RectF;)V

    return-void
.end method

.method public getDrawableSize()Lme/panpf/sketch/zoom/Size;
    .locals 1

    .line 366
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    iget-object v0, v0, Lme/panpf/sketch/zoom/Sizes;->drawableSize:Lme/panpf/sketch/zoom/Size;

    return-object v0
.end method

.method public getFillZoomScale()F
    .locals 1

    .line 426
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget v0, v0, Lme/panpf/sketch/zoom/Scales;->fillZoomScale:F

    return v0
.end method

.method public getFullZoomScale()F
    .locals 1

    .line 418
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget v0, v0, Lme/panpf/sketch/zoom/Scales;->fullZoomScale:F

    return v0
.end method

.method public getImageSize()Lme/panpf/sketch/zoom/Size;
    .locals 1

    .line 358
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    iget-object v0, v0, Lme/panpf/sketch/zoom/Sizes;->imageSize:Lme/panpf/sketch/zoom/Size;

    return-object v0
.end method

.method public getImageView()Landroid/widget/ImageView;
    .locals 1

    .line 333
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getMaxZoomScale()F
    .locals 1

    .line 450
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget v0, v0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    return v0
.end method

.method public getMinZoomScale()F
    .locals 1

    .line 442
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget v0, v0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    return v0
.end method

.method getOnDragFlingListener()Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;
    .locals 1

    .line 581
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onDragFlingListener:Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;

    return-object v0
.end method

.method getOnScaleChangeListener()Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;
    .locals 1

    .line 594
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onScaleChangeListener:Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;

    return-object v0
.end method

.method getOnViewLongPressListener()Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;
    .locals 1

    .line 634
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onViewLongPressListener:Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;

    return-object v0
.end method

.method getOnViewTapListener()Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;
    .locals 1

    .line 568
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onViewTapListener:Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;

    return-object v0
.end method

.method public getOriginZoomScale()F
    .locals 1

    .line 434
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget v0, v0, Lme/panpf/sketch/zoom/Scales;->originZoomScale:F

    return v0
.end method

.method public getRotateDegrees()I
    .locals 1

    .line 273
    iget v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->rotateDegrees:I

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 513
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public getSupportZoomScale()F
    .locals 1

    .line 410
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getSupportZoomScale()F

    move-result v0

    return v0
.end method

.method public getViewSize()Lme/panpf/sketch/zoom/Size;
    .locals 1

    .line 350
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    iget-object v0, v0, Lme/panpf/sketch/zoom/Sizes;->viewSize:Lme/panpf/sketch/zoom/Size;

    return-object v0
.end method

.method public getVisibleRect(Landroid/graphics/Rect;)V
    .locals 1

    .line 387
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getVisibleRect(Landroid/graphics/Rect;)V

    return-void
.end method

.method public getZoomDuration()I
    .locals 1

    .line 478
    iget v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->zoomDuration:I

    return v0
.end method

.method public getZoomInterpolator()Landroid/view/animation/Interpolator;
    .locals 1

    .line 497
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->zoomInterpolator:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public getZoomScale()F
    .locals 1

    .line 394
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getZoomScale()F

    move-result v0

    return v0
.end method

.method public isAllowParentInterceptOnEdge()Z
    .locals 1

    .line 555
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->allowParentInterceptOnEdge:Z

    return v0
.end method

.method public isReadMode()Z
    .locals 1

    .line 533
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->readMode:Z

    return v0
.end method

.method public isWorking()Z
    .locals 1

    .line 131
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Sizes;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isZooming()Z
    .locals 1

    .line 466
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->isZooming()Z

    move-result v0

    return v0
.end method

.method public location(FF)Z
    .locals 1

    const/4 v0, 0x0

    .line 213
    invoke-virtual {p0, p1, p2, v0}, Lme/panpf/sketch/zoom/ImageZoomer;->location(FFZ)Z

    move-result p1

    return p1
.end method

.method public location(FFZ)Z
    .locals 1

    .line 195
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_0

    .line 196
    const-string p1, "ImageZoomer"

    const-string p2, "not working. location"

    invoke-static {p1, p2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    .line 200
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0, p1, p2, p3}, Lme/panpf/sketch/zoom/ScaleDragHelper;->location(FFZ)V

    const/4 p1, 0x1

    return p1
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 142
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 146
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->onDraw(Landroid/graphics/Canvas;)V

    .line 147
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scrollBarHelper:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ScrollBarHelper;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method onMatrixChanged()V
    .locals 3

    .line 169
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scrollBarHelper:Lme/panpf/sketch/zoom/ScrollBarHelper;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper;->onMatrixChanged()V

    .line 170
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/BlockDisplayer;->onMatrixChanged()V

    .line 172
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 174
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 175
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 176
    iget-object v2, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lme/panpf/sketch/zoom/ImageZoomer$OnMatrixChangeListener;

    invoke-interface {v2, p0}, Lme/panpf/sketch/zoom/ImageZoomer$OnMatrixChangeListener;->onMatrixChanged(Lme/panpf/sketch/zoom/ImageZoomer;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 154
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 158
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 159
    iget-object v2, p0, Lme/panpf/sketch/zoom/ImageZoomer;->tapHelper:Lme/panpf/sketch/zoom/TapHelper;

    invoke-virtual {v2, p1}, Lme/panpf/sketch/zoom/TapHelper;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez v0, :cond_1

    if-eqz p1, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public recycle(Ljava/lang/String;)V
    .locals 2

    .line 110
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Sizes;->clean()V

    .line 115
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/Scales;->clean()V

    .line 116
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScaleDragHelper;->recycle()V

    .line 117
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {v0, p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->recycle(Ljava/lang/String;)V

    .line 120
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 123
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 124
    iput-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-void
.end method

.method public removeOnMatrixChangeListener(Lme/panpf/sketch/zoom/ImageZoomer$OnMatrixChangeListener;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 624
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 625
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onMatrixChangeListenerList:Ljava/util/ArrayList;

    .line 626
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public reset(Ljava/lang/String;)Z
    .locals 7

    .line 89
    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->recycle(Ljava/lang/String;)V

    .line 91
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Lme/panpf/sketch/zoom/Sizes;->resetSizes(Landroid/widget/ImageView;)V

    .line 92
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 97
    :cond_0
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object p1

    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleType:Landroid/widget/ImageView$ScaleType;

    .line 98
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 100
    iget-object v1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lme/panpf/sketch/zoom/ImageZoomer;->sizes:Lme/panpf/sketch/zoom/Sizes;

    iget-object v4, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleType:Landroid/widget/ImageView$ScaleType;

    iget p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->rotateDegrees:I

    int-to-float v5, p1

    iget-boolean v6, p0, Lme/panpf/sketch/zoom/ImageZoomer;->readMode:Z

    invoke-virtual/range {v1 .. v6}, Lme/panpf/sketch/zoom/Scales;->reset(Landroid/content/Context;Lme/panpf/sketch/zoom/Sizes;Landroid/widget/ImageView$ScaleType;FZ)V

    .line 101
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/ScaleDragHelper;->reset()V

    .line 102
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->blockDisplayer:Lme/panpf/sketch/zoom/BlockDisplayer;

    invoke-virtual {p1}, Lme/panpf/sketch/zoom/BlockDisplayer;->reset()V

    const/4 p1, 0x1

    return p1
.end method

.method public rotateBy(I)Z
    .locals 1

    .line 324
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->getRotateDegrees()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->rotateTo(I)Z

    move-result p1

    return p1
.end method

.method public rotateTo(I)Z
    .locals 3

    .line 287
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    const-string v1, "ImageZoomer"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 288
    const-string p1, "not working. rotateTo"

    invoke-static {v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 292
    :cond_0
    iget v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->rotateDegrees:I

    if-ne v0, p1, :cond_1

    return v2

    .line 296
    :cond_1
    rem-int/lit8 v0, p1, 0x5a

    if-eqz v0, :cond_2

    .line 297
    const-string p1, "rotate degrees must be in multiples of 90"

    invoke-static {v1, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 301
    :cond_2
    rem-int/lit16 p1, p1, 0x168

    if-gtz p1, :cond_3

    rsub-int p1, p1, 0x168

    .line 306
    :cond_3
    iput p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->rotateDegrees:I

    .line 307
    const-string p1, "rotateTo"

    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->reset(Ljava/lang/String;)Z

    .line 309
    iget-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onRotateChangeListener:Lme/panpf/sketch/zoom/ImageZoomer$OnRotateChangeListener;

    if-eqz p1, :cond_4

    .line 310
    invoke-interface {p1, p0}, Lme/panpf/sketch/zoom/ImageZoomer$OnRotateChangeListener;->onRotateChanged(Lme/panpf/sketch/zoom/ImageZoomer;)V

    :cond_4
    const/4 p1, 0x1

    return p1
.end method

.method public setAllowParentInterceptOnEdge(Z)V
    .locals 0

    .line 563
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->allowParentInterceptOnEdge:Z

    return-void
.end method

.method public setOnDragFlingListener(Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;)V
    .locals 0

    .line 589
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onDragFlingListener:Lme/panpf/sketch/zoom/ImageZoomer$OnDragFlingListener;

    return-void
.end method

.method public setOnRotateChangeListener(Lme/panpf/sketch/zoom/ImageZoomer$OnRotateChangeListener;)V
    .locals 0

    .line 650
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onRotateChangeListener:Lme/panpf/sketch/zoom/ImageZoomer$OnRotateChangeListener;

    return-void
.end method

.method public setOnScaleChangeListener(Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;)V
    .locals 0

    .line 602
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onScaleChangeListener:Lme/panpf/sketch/zoom/ImageZoomer$OnScaleChangeListener;

    return-void
.end method

.method public setOnViewLongPressListener(Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;)V
    .locals 0

    .line 642
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onViewLongPressListener:Lme/panpf/sketch/zoom/ImageZoomer$OnViewLongPressListener;

    return-void
.end method

.method public setOnViewTapListener(Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;)V
    .locals 0

    .line 576
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->onViewTapListener:Lme/panpf/sketch/zoom/ImageZoomer$OnViewTapListener;

    return-void
.end method

.method public setReadMode(Z)V
    .locals 1

    .line 541
    iget-boolean v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->readMode:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 545
    :cond_0
    iput-boolean p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->readMode:Z

    .line 546
    const-string p1, "setReadMode"

    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->reset(Ljava/lang/String;)Z

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 521
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleType:Landroid/widget/ImageView$ScaleType;

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 525
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleType:Landroid/widget/ImageView$ScaleType;

    .line 526
    const-string p1, "setScaleType"

    invoke-virtual {p0, p1}, Lme/panpf/sketch/zoom/ImageZoomer;->reset(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setZoomDuration(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 487
    iput p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->zoomDuration:I

    :cond_0
    return-void
.end method

.method public setZoomInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 0

    .line 505
    iput-object p1, p0, Lme/panpf/sketch/zoom/ImageZoomer;->zoomInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public zoom(F)Z
    .locals 1

    const/4 v0, 0x0

    .line 266
    invoke-virtual {p0, p1, v0}, Lme/panpf/sketch/zoom/ImageZoomer;->zoom(FZ)Z

    move-result p1

    return p1
.end method

.method public zoom(FFFZ)Z
    .locals 3

    .line 226
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "ImageZoomer"

    if-nez v0, :cond_0

    .line 227
    const-string p1, "not working. zoom(float, float, float, boolean)"

    invoke-static {v2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 231
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget v0, v0, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_2

    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget v0, v0, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    cmpl-float v0, p1, v0

    if-lez v0, :cond_1

    goto :goto_0

    .line 237
    :cond_1
    iget-object v0, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scaleDragHelper:Lme/panpf/sketch/zoom/ScaleDragHelper;

    invoke-virtual {v0, p1, p2, p3, p4}, Lme/panpf/sketch/zoom/ScaleDragHelper;->zoom(FFFZ)V

    const/4 p1, 0x1

    return p1

    .line 232
    :cond_2
    :goto_0
    iget-object p2, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget p2, p2, Lme/panpf/sketch/zoom/Scales;->minZoomScale:F

    .line 233
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iget-object p3, p0, Lme/panpf/sketch/zoom/ImageZoomer;->scales:Lme/panpf/sketch/zoom/Scales;

    iget p3, p3, Lme/panpf/sketch/zoom/Scales;->maxZoomScale:F

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p2, p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 232
    const-string p2, "Scale must be within the range of %s(minScale) and %s(maxScale). %s"

    invoke-static {v2, p2, p1}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return v1
.end method

.method public zoom(FZ)Z
    .locals 2

    .line 249
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->isWorking()Z

    move-result v0

    if-nez v0, :cond_0

    .line 250
    const-string p1, "ImageZoomer"

    const-string p2, "not working. zoom(float, boolean)"

    invoke-static {p1, p2}, Lme/panpf/sketch/SLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    .line 254
    :cond_0
    invoke-virtual {p0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    .line 255
    invoke-virtual {v0}, Landroid/widget/ImageView;->getRight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/widget/ImageView;->getBottom()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {p0, p1, v1, v0, p2}, Lme/panpf/sketch/zoom/ImageZoomer;->zoom(FFFZ)Z

    move-result p1

    return p1
.end method
