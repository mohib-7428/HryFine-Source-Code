.class Lme/panpf/sketch/zoom/ScrollBarHelper;
.super Ljava/lang/Object;
.source "ScrollBarHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;,
        Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;
    }
.end annotation


# instance fields
.field private fadeScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;

.field private handler:Landroid/os/Handler;

.field private hiddenScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;

.field private imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

.field private scrollBarAlpha:I

.field private scrollBarMargin:I

.field private scrollBarPaint:Landroid/graphics/Paint;

.field private scrollBarRadius:I

.field private scrollBarRectF:Landroid/graphics/RectF;

.field private scrollBarSize:I

.field private tempDisplayRectF:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;Lme/panpf/sketch/zoom/ImageZoomer;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x33

    .line 41
    iput v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarAlpha:I

    .line 42
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarRectF:Landroid/graphics/RectF;

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->tempDisplayRectF:Landroid/graphics/RectF;

    .line 50
    iput-object p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    .line 52
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarPaint:Landroid/graphics/Paint;

    .line 53
    const-string v0, "#000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    iget-object p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarPaint:Landroid/graphics/Paint;

    iget v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarAlpha:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 p2, 0x3

    .line 55
    invoke-static {p1, p2}, Lme/panpf/sketch/util/SketchUtils;->dp2px(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarSize:I

    .line 56
    invoke-static {p1, p2}, Lme/panpf/sketch/util/SketchUtils;->dp2px(Landroid/content/Context;I)I

    move-result p2

    iput p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarMargin:I

    .line 57
    iget p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarSize:I

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarRadius:I

    .line 59
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->handler:Landroid/os/Handler;

    .line 60
    new-instance p2, Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;-><init>(Lme/panpf/sketch/zoom/ScrollBarHelper;Lme/panpf/sketch/zoom/ScrollBarHelper$1;)V

    iput-object p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->hiddenScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;

    .line 61
    new-instance p2, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;

    invoke-direct {p2, p0, p1}, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;-><init>(Lme/panpf/sketch/zoom/ScrollBarHelper;Landroid/content/Context;)V

    iput-object p2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->fadeScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;

    return-void
.end method

.method static synthetic access$100(Lme/panpf/sketch/zoom/ScrollBarHelper;)Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;
    .locals 0

    .line 33
    iget-object p0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->fadeScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;

    return-object p0
.end method

.method static synthetic access$200(Lme/panpf/sketch/zoom/ScrollBarHelper;)I
    .locals 0

    .line 33
    iget p0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarAlpha:I

    return p0
.end method

.method static synthetic access$300(Lme/panpf/sketch/zoom/ScrollBarHelper;)Landroid/os/Handler;
    .locals 0

    .line 33
    iget-object p0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lme/panpf/sketch/zoom/ScrollBarHelper;)Landroid/graphics/Paint;
    .locals 0

    .line 33
    iget-object p0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$500(Lme/panpf/sketch/zoom/ScrollBarHelper;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lme/panpf/sketch/zoom/ScrollBarHelper;->invalidateView()V

    return-void
.end method

.method private invalidateView()V
    .locals 1

    .line 134
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v0}, Landroid/widget/ImageView;->invalidate()V

    :cond_0
    return-void
.end method


# virtual methods
.method onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 65
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->tempDisplayRectF:Landroid/graphics/RectF;

    .line 66
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1, v0}, Lme/panpf/sketch/zoom/ImageZoomer;->getDrawRect(Landroid/graphics/RectF;)V

    .line 67
    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v1

    const-string v2, "ImageZoomer"

    const v3, 0x80002

    if-eqz v1, :cond_1

    .line 68
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 69
    invoke-virtual {v0}, Landroid/graphics/RectF;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "displayRectF is empty. drawScrollBar. drawRectF=%s"

    invoke-static {v2, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 74
    :cond_1
    iget-object v1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v1}, Lme/panpf/sketch/zoom/ImageZoomer;->getViewSize()Lme/panpf/sketch/zoom/Size;

    move-result-object v1

    .line 75
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getWidth()I

    move-result v4

    .line 76
    invoke-virtual {v1}, Lme/panpf/sketch/zoom/Size;->getHeight()I

    move-result v1

    .line 77
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v5

    .line 78
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v6

    if-lez v4, :cond_7

    if-lez v1, :cond_7

    const/4 v7, 0x0

    cmpl-float v8, v5, v7

    if-eqz v8, :cond_7

    cmpl-float v8, v6, v7

    if-nez v8, :cond_2

    goto/16 :goto_1

    .line 88
    :cond_2
    iget-object v2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->imageZoomer:Lme/panpf/sketch/zoom/ImageZoomer;

    invoke-virtual {v2}, Lme/panpf/sketch/zoom/ImageZoomer;->getImageView()Landroid/widget/ImageView;

    move-result-object v2

    .line 89
    iget v3, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarMargin:I

    mul-int/lit8 v8, v3, 0x2

    sub-int v8, v4, v8

    mul-int/lit8 v3, v3, 0x2

    sub-int v3, v1, v3

    float-to-int v9, v5

    const/4 v10, 0x0

    if-le v9, v4, :cond_4

    int-to-float v4, v4

    div-float/2addr v4, v5

    int-to-float v5, v8

    mul-float/2addr v4, v5

    float-to-int v4, v4

    .line 96
    iget-object v9, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarRectF:Landroid/graphics/RectF;

    .line 97
    invoke-virtual {v9}, Landroid/graphics/RectF;->setEmpty()V

    .line 98
    invoke-virtual {v2}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v11

    iget v12, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarMargin:I

    add-int/2addr v11, v12

    iget v12, v0, Landroid/graphics/RectF;->left:F

    cmpg-float v12, v12, v7

    if-gez v12, :cond_3

    iget v12, v0, Landroid/graphics/RectF;->left:F

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v13

    div-float/2addr v12, v13

    mul-float/2addr v12, v5

    float-to-int v5, v12

    goto :goto_0

    :cond_3
    move v5, v10

    :goto_0
    add-int/2addr v11, v5

    int-to-float v5, v11

    iput v5, v9, Landroid/graphics/RectF;->left:F

    .line 99
    invoke-virtual {v2}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v5

    iget v11, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarMargin:I

    add-int/2addr v5, v11

    add-int/2addr v5, v3

    iget v11, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarSize:I

    sub-int/2addr v5, v11

    int-to-float v5, v5

    iput v5, v9, Landroid/graphics/RectF;->top:F

    .line 100
    iget v5, v9, Landroid/graphics/RectF;->left:F

    int-to-float v4, v4

    add-float/2addr v5, v4

    iput v5, v9, Landroid/graphics/RectF;->right:F

    .line 101
    iget v4, v9, Landroid/graphics/RectF;->top:F

    iget v5, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarSize:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    iput v4, v9, Landroid/graphics/RectF;->bottom:F

    .line 102
    iget v4, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarRadius:I

    int-to-float v5, v4

    int-to-float v4, v4

    iget-object v11, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v5, v4, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_4
    float-to-int v4, v6

    if-le v4, v1, :cond_6

    int-to-float v1, v1

    div-float/2addr v1, v6

    int-to-float v3, v3

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 109
    iget-object v4, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarRectF:Landroid/graphics/RectF;

    .line 110
    invoke-virtual {v4}, Landroid/graphics/RectF;->setEmpty()V

    .line 111
    invoke-virtual {v2}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v5

    iget v6, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarMargin:I

    add-int/2addr v5, v6

    add-int/2addr v5, v8

    iget v6, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarSize:I

    sub-int/2addr v5, v6

    int-to-float v5, v5

    iput v5, v4, Landroid/graphics/RectF;->left:F

    .line 112
    invoke-virtual {v2}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v2

    iget v5, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarMargin:I

    add-int/2addr v2, v5

    iget v5, v0, Landroid/graphics/RectF;->top:F

    cmpg-float v5, v5, v7

    if-gez v5, :cond_5

    iget v5, v0, Landroid/graphics/RectF;->top:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr v5, v0

    mul-float/2addr v5, v3

    float-to-int v10, v5

    :cond_5
    add-int/2addr v2, v10

    int-to-float v0, v2

    iput v0, v4, Landroid/graphics/RectF;->top:F

    .line 113
    iget v0, v4, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarSize:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iput v0, v4, Landroid/graphics/RectF;->right:F

    .line 114
    iget v0, v4, Landroid/graphics/RectF;->top:F

    int-to-float v1, v1

    add-float/2addr v0, v1

    iput v0, v4, Landroid/graphics/RectF;->bottom:F

    .line 115
    iget v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarRadius:I

    int-to-float v1, v0

    int-to-float v0, v0

    iget-object v2, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_6
    return-void

    .line 81
    :cond_7
    :goto_1
    invoke-static {v3}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 83
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {p1, v0, v1, v3}, [Ljava/lang/Object;

    move-result-object p1

    .line 82
    const-string v0, "size is 0. drawScrollBar. viewSize=%dx%d, displaySize=%sx%s"

    invoke-static {v2, v0, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_8
    return-void
.end method

.method onMatrixChanged()V
    .locals 4

    .line 123
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarPaint:Landroid/graphics/Paint;

    iget v1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->scrollBarAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 125
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->fadeScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->fadeScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;

    invoke-virtual {v0}, Lme/panpf/sketch/zoom/ScrollBarHelper$FadeScrollBarRunner;->abort()V

    .line 128
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->hiddenScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 130
    iget-object v0, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lme/panpf/sketch/zoom/ScrollBarHelper;->hiddenScrollBarRunner:Lme/panpf/sketch/zoom/ScrollBarHelper$HiddenScrollBarRunner;

    const-wide/16 v2, 0x320

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
