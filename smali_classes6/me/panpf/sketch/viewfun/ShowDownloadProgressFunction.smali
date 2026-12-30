.class public Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;
.super Lme/panpf/sketch/viewfun/ViewFunction;
.source "ShowDownloadProgressFunction.java"


# static fields
.field static final DEFAULT_MASK_COLOR:I = 0x22000000

.field private static final NAME:Ljava/lang/String; = "ShowProgressFunction"

.field private static final NONE:I = -0x1


# instance fields
.field private bounds:Landroid/graphics/Rect;

.field private maskColor:I

.field private maskPaint:Landroid/graphics/Paint;

.field private maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

.field private progress:F

.field private view:Lme/panpf/sketch/viewfun/FunctionPropertyView;


# direct methods
.method public constructor <init>(Lme/panpf/sketch/viewfun/FunctionPropertyView;)V
    .locals 1

    .line 56
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ViewFunction;-><init>()V

    const/high16 v0, 0x22000000

    .line 49
    iput v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskColor:I

    const/high16 v0, -0x40800000    # -1.0f

    .line 53
    iput v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    .line 57
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    return-void
.end method

.method private getMaskShaper()Lme/panpf/sketch/shaper/ImageShaper;
    .locals 2

    .line 147
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

    if-eqz v0, :cond_0

    return-object v0

    .line 151
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v0}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getDisplayCache()Lme/panpf/sketch/request/DisplayCache;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 152
    iget-object v0, v0, Lme/panpf/sketch/request/DisplayCache;->options:Lme/panpf/sketch/request/DisplayOptions;

    invoke-virtual {v0}, Lme/panpf/sketch/request/DisplayOptions;->getShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_2

    return-object v0

    .line 157
    :cond_2
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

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
.method public onDisplayCanceled(Lme/panpf/sketch/request/CancelCause;)Z
    .locals 0

    const/high16 p1, -0x40800000    # -1.0f

    .line 130
    iput p1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    const/4 p1, 0x0

    return p1
.end method

.method public onDisplayCompleted(Landroid/graphics/drawable/Drawable;Lme/panpf/sketch/request/ImageFrom;Lme/panpf/sketch/decode/ImageAttrs;)Z
    .locals 0

    const/high16 p1, -0x40800000    # -1.0f

    .line 118
    iput p1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    const/4 p1, 0x1

    return p1
.end method

.method public onDisplayError(Lme/panpf/sketch/request/ErrorCause;)Z
    .locals 0

    const/high16 p1, -0x40800000    # -1.0f

    .line 124
    iput p1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    const/4 p1, 0x1

    return p1
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 70
    iget v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    return-void

    .line 74
    :cond_0
    invoke-direct {p0}, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->getMaskShaper()Lme/panpf/sketch/shaper/ImageShaper;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 76
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 78
    :try_start_0
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->bounds:Landroid/graphics/Rect;

    if-nez v2, :cond_1

    .line 79
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->bounds:Landroid/graphics/Rect;

    .line 81
    :cond_1
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->bounds:Landroid/graphics/Rect;

    iget-object v3, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v3}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingLeft()I

    move-result v3

    iget-object v4, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v4}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingTop()I

    move-result v4

    iget-object v5, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v5}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getWidth()I

    move-result v5

    iget-object v6, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v6}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingRight()I

    move-result v6

    sub-int/2addr v5, v6

    iget-object v6, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v6}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getHeight()I

    move-result v6

    iget-object v7, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v7}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingBottom()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;->set(IIII)V

    .line 82
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->bounds:Landroid/graphics/Rect;

    invoke-interface {v0, v2}, Lme/panpf/sketch/shaper/ImageShaper;->getPath(Landroid/graphics/Rect;)Landroid/graphics/Path;

    move-result-object v2

    .line 83
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 85
    const-string v3, "ShowProgressFunction"

    const-string v4, "The current environment doesn\'t support clipPath has shut down automatically hardware acceleration"

    invoke-static {v3, v4}, Lme/panpf/sketch/SLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    iget-object v3, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v4}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 89
    invoke-virtual {v2}, Ljava/lang/UnsupportedOperationException;->printStackTrace()V

    .line 93
    :cond_2
    :goto_0
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskPaint:Landroid/graphics/Paint;

    if-nez v2, :cond_3

    .line 94
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskPaint:Landroid/graphics/Paint;

    .line 95
    iget v3, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 96
    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 98
    :cond_3
    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    .line 99
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingLeft()I

    move-result v1

    int-to-float v3, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    .line 100
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    iget-object v4, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v4}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    add-float v4, v1, v2

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    .line 101
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v5, v1

    iget-object v1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    .line 102
    invoke-virtual {v1}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getHeight()I

    move-result v1

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->view:Lme/panpf/sketch/viewfun/FunctionPropertyView;

    invoke-virtual {v2}, Lme/panpf/sketch/viewfun/FunctionPropertyView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v6, v1

    iget-object v7, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskPaint:Landroid/graphics/Paint;

    move-object v2, p1

    .line 98
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    if-eqz v0, :cond_4

    .line 106
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_4
    return-void
.end method

.method public onReadyDisplay(Lme/panpf/sketch/uri/UriModel;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 62
    invoke-virtual {p1}, Lme/panpf/sketch/uri/UriModel;->isFromNet()Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    .line 63
    :goto_0
    iget p1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    long-to-float v0, v0

    cmpl-float p1, p1, v0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 64
    :goto_1
    iput v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    return p1
.end method

.method public onUpdateDownloadProgress(II)Z
    .locals 0

    int-to-float p2, p2

    int-to-float p1, p1

    div-float/2addr p2, p1

    .line 112
    iput p2, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->progress:F

    const/4 p1, 0x1

    return p1
.end method

.method public setMaskColor(I)Z
    .locals 1

    .line 135
    iget v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskColor:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 139
    :cond_0
    iput p1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskColor:I

    .line 140
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_1

    .line 141
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public setMaskShaper(Lme/panpf/sketch/shaper/ImageShaper;)Z
    .locals 1

    .line 166
    iget-object v0, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 170
    :cond_0
    iput-object p1, p0, Lme/panpf/sketch/viewfun/ShowDownloadProgressFunction;->maskShaper:Lme/panpf/sketch/shaper/ImageShaper;

    const/4 p1, 0x1

    return p1
.end method
