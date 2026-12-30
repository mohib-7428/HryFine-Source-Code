.class public Lme/panpf/sketch/viewfun/ShowPressedFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "ShowPressedFunction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;
    }
.end annotation


# static fields
.field static final DEFAULT_MASK_COLOR:I = 0x33000000

.field private static final NAME:Ljava/lang/String; = "ShowPressedFunction"


# instance fields
.field private bounds:Landroid/graphics/Rect;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private maskColor:I

.field private maskPaint:Landroid/graphics/Paint;

.field private maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

.field private showProcessed:Z

.field private singleTapUp:Z

.field private view:Lme/panpf/sketch/viewfun/FunctionPropertyView;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/viewfun/FunctionPropertyView;)V
    .locals 3

    .line 52
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    const/high16 v0, 0x33000000

    .line 44
    iput v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskColor:I

    .line 53
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    .line 55
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lme/panpf/sketch/viewfun/ShowPressedFunction$PressedStatusManager;-><init>(Lme/panpf/sketch/viewfun/ShowPressedFunction;Lme/panpf/sketch/viewfun/ShowPressedFunction$1;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->gestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method static synthetic access$100(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->showProcessed:Z

    return p0
.end method

.method static synthetic access$102(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->showProcessed:Z

    return p1
.end method

.method static synthetic access$200(Lme/panpf/sketch/viewfun/ShowPressedFunction;)Lme/panpf/sketch/viewfun/FunctionPropertyView;
    .locals 0

    .line 38
    iget-object p0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    return-object p0
.end method

.method static synthetic access$302(Lme/panpf/sketch/viewfun/ShowPressedFunction;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->singleTapUp:Z

    return p1
.end method

.method private getMaskShaper()Lme/panpf/sketch/shaper/ImageShaper;
    .locals 2

    .line 128
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

    if-eqz v0, :cond_0

    return-object v0

    .line 132
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getDisplayCache()Lme/panpf/sketch/request/DisplayCache;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 133
    iget-object v0, v0, Lme/panpf/sketch/request/DisplayCache;->options:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_2

    return-object v0

    .line 138
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getOptions()Lme/panpf/sketch/request/DisplayOptions;

    move-result-object v0

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    :cond_3
    return-object v1
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 78
    iget-boolean v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->showProcessed:Z

    if-nez v0, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ShowPressedFunction;->getMaskShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 84
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 86
    :try_start_0
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->bounds:Landroid/graphics/Rect;

    if-nez v2, :cond_1

    .line 87
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->bounds:Landroid/graphics/Rect;

    .line 89
    :cond_1
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->bounds:Landroid/graphics/Rect;

    iget-object v3, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v3}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingLeft()I

    move-result v3

    iget-object v4, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v4}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingTop()I

    move-result v4

    iget-object v5, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v5}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getWidth()I

    move-result v5

    iget-object v6, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v6}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingRight()I

    move-result v6

    sub-int/2addr v5, v6

    iget-object v6, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v6}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getHeight()I

    move-result v6

    iget-object v7, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v7}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingBottom()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 90
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->bounds:Landroid/graphics/Rect;

    invoke-interface {v0, v2}, Lme/panpf/sketch/shaper/ImageShaper;->getPath(Landroid/graphics/Rect;)Landroid/graphics/Path;

    move-result-object v2

    .line 91
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 93
    const-string v3, "ShowPressedFunction"

    const-string v4, "The current environment doesn\'t support clipPath has shut down automatically hardware acceleration"

    invoke-static {v3, v4}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object v3, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 97
    invoke-virtual {v2}, Ljava/lang/UnsupportedOperationException;->printStackTrace()V

    .line 101
    :cond_2
    :goto_0
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskPaint:Landroid/graphics/Paint;

    if-nez v2, :cond_3

    .line 102
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskPaint:Landroid/graphics/Paint;

    .line 103
    iget v3, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 107
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingLeft()I

    move-result v1

    int-to-float v3, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingTop()I

    move-result v1

    int-to-float v4, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v5, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    .line 108
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getHeight()I

    move-result v1

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v6, v1

    iget-object v7, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskPaint:Landroid/graphics/Paint;

    move-object v2, p1

    .line 107
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    if-eqz v0, :cond_4

    .line 111
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_4
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 60
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->isClickable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 61
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 62
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    iget-boolean p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->showProcessed:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->singleTapUp:Z

    if-nez p1, :cond_1

    .line 67
    iput-boolean v1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->showProcessed:Z

    .line 68
    iget-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {p1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->invalidate()V

    :cond_1
    :goto_0
    return v1
.end method

.method public setMaskColor(I)Z
    .locals 1

    .line 116
    iget v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskColor:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 120
    :cond_0
    iput p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskColor:I

    .line 121
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_1

    .line 122
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public setMaskShaper(Lme/panpf/sketch/shaper/ImageShaper;)Z
    .locals 1

    .line 147
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 151
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowPressedFunction;->maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

    const/4 p1, 0x1

    return p1
.end method
