.class public Lcom/google/android/cameraview/CameraView;
.super Landroid/widget/FrameLayout;
.source "CameraView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/cameraview/CameraView$Callback;,
        Lcom/google/android/cameraview/CameraView$SavedState;,
        Lcom/google/android/cameraview/CameraView$CallbackBridge;,
        Lcom/google/android/cameraview/CameraView$Flash;,
        Lcom/google/android/cameraview/CameraView$Facing;
    }
.end annotation


# static fields
.field public static final FACING_BACK:I = 0x0

.field public static final FACING_FRONT:I = 0x1

.field public static final FLASH_AUTO:I = 0x3

.field public static final FLASH_OFF:I = 0x0

.field public static final FLASH_ON:I = 0x1

.field public static final FLASH_RED_EYE:I = 0x4

.field public static final FLASH_TORCH:I = 0x2


# instance fields
.field private cameraHandler:Landroid/os/Handler;

.field private mAdjustViewBounds:Z

.field private final mCallbacks:Lcom/google/android/cameraview/CameraView$CallbackBridge;

.field protected final mDisplayOrientationDetector:Lcom/google/android/cameraview/DisplayOrientationDetector;

.field mImpl:Lcom/google/android/cameraview/CameraViewImpl;

.field protected mainHand:Landroid/os/Handler;

.field private preview:Lcom/google/android/cameraview/PreviewImpl;


# direct methods
.method public static synthetic $r8$lambda$ruD85DsT5keoAoT5VFWN_v5GHWw(Lcom/google/android/cameraview/CameraView;)V
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 111
    invoke-direct {p0, p1, v0}, Lcom/google/android/cameraview/CameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 115
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/cameraview/CameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 120
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 100
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/google/android/cameraview/CameraView;->mainHand:Landroid/os/Handler;

    .line 121
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 122
    iput-object p1, p0, Lcom/google/android/cameraview/CameraView;->mCallbacks:Lcom/google/android/cameraview/CameraView$CallbackBridge;

    .line 123
    iput-object p1, p0, Lcom/google/android/cameraview/CameraView;->mDisplayOrientationDetector:Lcom/google/android/cameraview/DisplayOrientationDetector;

    return-void

    :cond_0
    const/high16 v0, -0x1000000

    .line 126
    invoke-virtual {p0, v0}, Lcom/google/android/cameraview/CameraView;->setBackgroundColor(I)V

    .line 128
    new-instance v0, Lcom/google/android/cameraview/CameraView$CallbackBridge;

    invoke-direct {v0, p0}, Lcom/google/android/cameraview/CameraView$CallbackBridge;-><init>(Lcom/google/android/cameraview/CameraView;)V

    iput-object v0, p0, Lcom/google/android/cameraview/CameraView;->mCallbacks:Lcom/google/android/cameraview/CameraView$CallbackBridge;

    .line 134
    new-instance v1, Lcom/google/android/cameraview/Camera1;

    invoke-direct {v1, v0}, Lcom/google/android/cameraview/Camera1;-><init>(Lcom/google/android/cameraview/CameraViewImpl$Callback;)V

    iput-object v1, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    .line 136
    sget-object v0, Lcom/google/android/cameraview/R$styleable;->CameraView:[I

    sget v1, Lcom/google/android/cameraview/R$style;->Widget_CameraView:I

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 138
    sget p3, Lcom/google/android/cameraview/R$styleable;->CameraView_android_adjustViewBounds:I

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/google/android/cameraview/CameraView;->mAdjustViewBounds:Z

    .line 139
    sget p3, Lcom/google/android/cameraview/R$styleable;->CameraView_facing:I

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    invoke-virtual {p0, p3}, Lcom/google/android/cameraview/CameraView;->setFacing(I)V

    .line 140
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->provideAspectRatio()Lcom/google/android/cameraview/AspectRatio;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/google/android/cameraview/CameraView;->setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)V

    .line 141
    sget p3, Lcom/google/android/cameraview/R$styleable;->CameraView_autoFocus:I

    const/4 v0, 0x1

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    invoke-virtual {p0, p3}, Lcom/google/android/cameraview/CameraView;->setAutoFocus(Z)V

    .line 142
    sget p3, Lcom/google/android/cameraview/R$styleable;->CameraView_flash:I

    const/4 v0, 0x3

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p3

    invoke-virtual {p0, p3}, Lcom/google/android/cameraview/CameraView;->setFlash(I)V

    .line 143
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 145
    new-instance p2, Lcom/google/android/cameraview/CameraView$1;

    invoke-direct {p2, p0, p1}, Lcom/google/android/cameraview/CameraView$1;-><init>(Lcom/google/android/cameraview/CameraView;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/google/android/cameraview/CameraView;->mDisplayOrientationDetector:Lcom/google/android/cameraview/DisplayOrientationDetector;

    return-void
.end method

.method private createPreviewImpl(Landroid/content/Context;)Lcom/google/android/cameraview/PreviewImpl;
    .locals 1

    .line 155
    new-instance v0, Lcom/google/android/cameraview/TextureViewPreview;

    invoke-direct {v0, p1, p0}, Lcom/google/android/cameraview/TextureViewPreview;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lcom/google/android/cameraview/CameraView;->preview:Lcom/google/android/cameraview/PreviewImpl;

    .line 156
    iget-object p1, p0, Lcom/google/android/cameraview/CameraView;->cameraHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/PreviewImpl;->setCameraHandle(Landroid/os/Handler;)V

    .line 157
    iget-object p1, p0, Lcom/google/android/cameraview/CameraView;->preview:Lcom/google/android/cameraview/PreviewImpl;

    return-object p1
.end method

.method private findEdgeRatio(Landroid/view/View;II)[F
    .locals 9

    const/4 v0, 0x2

    .line 308
    new-array v1, v0, [I

    .line 309
    invoke-virtual {p1, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v2, 0x4

    .line 311
    new-array v3, v2, [I

    const/4 v4, 0x0

    .line 312
    aget v5, v1, v4

    aput v5, v3, v4

    const/4 v6, 0x1

    .line 313
    aget v1, v1, v6

    aput v1, v3, v6

    .line 314
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    add-int/2addr v5, v1

    aput v5, v3, v0

    .line 315
    aget v1, v3, v6

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    add-int/2addr v1, p1

    const/4 p1, 0x3

    aput v1, v3, p1

    .line 317
    new-array v1, v0, [I

    .line 318
    invoke-virtual {p0, v1}, Lcom/google/android/cameraview/CameraView;->getLocationOnScreen([I)V

    .line 320
    new-array v5, v2, [F

    .line 321
    aget v7, v3, v4

    aget v8, v1, v4

    sub-int/2addr v7, v8

    int-to-float v7, v7

    int-to-float p2, p2

    div-float/2addr v7, p2

    aput v7, v5, v4

    .line 322
    aget v7, v3, v6

    aget v1, v1, v6

    sub-int/2addr v7, v1

    int-to-float v7, v7

    int-to-float p3, p3

    div-float/2addr v7, p3

    aput v7, v5, v6

    .line 323
    aget v6, v3, v0

    sub-int/2addr v6, v8

    int-to-float v6, v6

    div-float/2addr v6, p2

    aput v6, v5, v0

    .line 324
    aget p2, v3, p1

    sub-int/2addr p2, v1

    int-to-float p2, p2

    div-float/2addr p2, p3

    aput p2, v5, p1

    :goto_0
    if-ge v4, v2, :cond_2

    .line 327
    aget p1, v5, v4

    const/4 p2, 0x0

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    .line 328
    aput p2, v5, v4

    .line 329
    :cond_0
    aget p1, v5, v4

    const/high16 p2, 0x3f800000    # 1.0f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    .line 330
    aput p2, v5, v4

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v5
.end method

.method private initPreView()V
    .locals 2

    .line 370
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/google/android/cameraview/CameraView;->createPreviewImpl(Landroid/content/Context;)Lcom/google/android/cameraview/PreviewImpl;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/cameraview/CameraViewImpl;->updatePreView(Lcom/google/android/cameraview/PreviewImpl;)V

    return-void
.end method


# virtual methods
.method public addCallback(Lcom/google/android/cameraview/CameraView$Callback;)V
    .locals 1

    .line 420
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mCallbacks:Lcom/google/android/cameraview/CameraView$CallbackBridge;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraView$CallbackBridge;->add(Lcom/google/android/cameraview/CameraView$Callback;)V

    return-void
.end method

.method public closeCameraBefore()V
    .locals 0

    return-void
.end method

.method protected defineScanParseRect(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 284
    :cond_0
    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/CameraView;->preRect2RealDataRect(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/zxing/ScanRect;->setRect(Landroid/graphics/RectF;)V

    .line 285
    sget-object p1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/ailiwean/core/zxing/ScanRect;->setScanR(Landroid/graphics/Rect;)Lcom/ailiwean/core/zxing/ScanRect;

    .line 286
    sget-object p1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p1, v0}, Lcom/ailiwean/core/zxing/ScanRect;->setScanRR(Landroid/graphics/Rect;)Lcom/ailiwean/core/zxing/ScanRect;

    .line 287
    iget-object p1, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/ScanRect;->getRect()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/cameraview/CameraViewImpl;->rectMeteringWithFocus(Landroid/graphics/RectF;)V

    return-void
.end method

.method public getAdjustViewBounds()Z
    .locals 1

    .line 451
    iget-boolean v0, p0, Lcom/google/android/cameraview/CameraView;->mAdjustViewBounds:Z

    return v0
.end method

.method public getAspectRatio()Lcom/google/android/cameraview/AspectRatio;
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->getAspectRatio()Lcom/google/android/cameraview/AspectRatio;

    move-result-object v0

    return-object v0
.end method

.method public getAutoFocus()Z
    .locals 1

    .line 525
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->getAutoFocus()Z

    move-result v0

    return v0
.end method

.method public getFacing()I
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->getFacing()I

    move-result v0

    return v0
.end method

.method public getFlash()I
    .locals 1

    .line 545
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->getFlash()I

    move-result v0

    return v0
.end method

.method protected getPreviewImpl()Lcom/google/android/cameraview/PreviewImpl;
    .locals 1

    .line 342
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->preview:Lcom/google/android/cameraview/PreviewImpl;

    return-object v0
.end method

.method public getSupportedAspectRatios()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/google/android/cameraview/AspectRatio;",
            ">;"
        }
    .end annotation

    .line 483
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->getSupportedAspectRatios()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public isCameraOpened()Z
    .locals 1

    .line 410
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->isCameraOpened()Z

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 162
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 163
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mDisplayOrientationDetector:Lcom/google/android/cameraview/DisplayOrientationDetector;

    invoke-static {p0}, Landroidx/core/view/ViewCompat;->getDisplay(Landroid/view/View;)Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/cameraview/DisplayOrientationDetector;->enable(Landroid/view/Display;)V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 170
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 171
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mDisplayOrientationDetector:Lcom/google/android/cameraview/DisplayOrientationDetector;

    invoke-virtual {v0}, Lcom/google/android/cameraview/DisplayOrientationDetector;->disable()V

    .line 173
    :cond_0
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 5

    .line 178
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 179
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void

    .line 182
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 183
    iget-object p1, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {p1}, Lcom/google/android/cameraview/CameraViewImpl;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 186
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getAspectRatio()Lcom/google/android/cameraview/AspectRatio;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 189
    :cond_2
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p2, v0, :cond_3

    .line 191
    sput v1, Lcom/ailiwean/core/Config;->displayOrientation:I

    .line 192
    invoke-virtual {p1}, Lcom/google/android/cameraview/AspectRatio;->inverse()Lcom/google/android/cameraview/AspectRatio;

    move-result-object p1

    .line 195
    :cond_3
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getMeasuredWidth()I

    move-result p2

    .line 196
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getMeasuredHeight()I

    move-result v0

    .line 199
    invoke-virtual {p1}, Lcom/google/android/cameraview/AspectRatio;->getY()I

    move-result v2

    mul-int/2addr v2, p2

    invoke-virtual {p1}, Lcom/google/android/cameraview/AspectRatio;->getX()I

    move-result v3

    div-int/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    if-ge v0, v2, :cond_4

    .line 201
    invoke-virtual {p1}, Lcom/google/android/cameraview/AspectRatio;->getY()I

    move-result v2

    mul-int/2addr v2, p2

    int-to-float v2, v2

    invoke-virtual {p1}, Lcom/google/android/cameraview/AspectRatio;->getX()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v2, p1

    float-to-int p1, v2

    .line 202
    iget-object v2, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v2}, Lcom/google/android/cameraview/CameraViewImpl;->getView()Landroid/view/View;

    move-result-object v2

    .line 203
    invoke-static {p2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 204
    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 202
    invoke-virtual {v2, p2, v3}, Landroid/view/View;->measure(II)V

    .line 206
    sget-object p2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p2, v1}, Lcom/ailiwean/core/zxing/ScanRect;->setExtraX(I)Lcom/ailiwean/core/zxing/ScanRect;

    .line 207
    sget-object p2, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    sub-int/2addr p1, v0

    invoke-virtual {p2, p1}, Lcom/ailiwean/core/zxing/ScanRect;->setExtraY(I)Lcom/ailiwean/core/zxing/ScanRect;

    goto :goto_0

    .line 212
    :cond_4
    invoke-virtual {p1}, Lcom/google/android/cameraview/AspectRatio;->getX()I

    move-result v2

    mul-int/2addr v2, v0

    int-to-float v2, v2

    invoke-virtual {p1}, Lcom/google/android/cameraview/AspectRatio;->getY()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v2, p1

    float-to-int p1, v2

    .line 213
    iget-object v2, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v2}, Lcom/google/android/cameraview/CameraViewImpl;->getView()Landroid/view/View;

    move-result-object v2

    .line 214
    invoke-static {p1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 215
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 213
    invoke-virtual {v2, v4, v0}, Landroid/view/View;->measure(II)V

    .line 217
    sget-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    sub-int/2addr p1, p2

    invoke-virtual {v0, p1}, Lcom/ailiwean/core/zxing/ScanRect;->setExtraX(I)Lcom/ailiwean/core/zxing/ScanRect;

    .line 218
    sget-object p1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p1, v1}, Lcom/ailiwean/core/zxing/ScanRect;->setExtraY(I)Lcom/ailiwean/core/zxing/ScanRect;

    .line 221
    :goto_0
    sget-object p1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/ailiwean/core/zxing/ScanRect;->setPreX(I)Lcom/ailiwean/core/zxing/ScanRect;

    .line 222
    sget-object p1, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/ailiwean/core/zxing/ScanRect;->setPreY(I)Lcom/ailiwean/core/zxing/ScanRect;

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 357
    instance-of v0, p1, Lcom/google/android/cameraview/CameraView$SavedState;

    if-nez v0, :cond_0

    .line 358
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 361
    :cond_0
    check-cast p1, Lcom/google/android/cameraview/CameraView$SavedState;

    .line 362
    invoke-virtual {p1}, Lcom/google/android/cameraview/CameraView$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 363
    iget v0, p1, Lcom/google/android/cameraview/CameraView$SavedState;->facing:I

    invoke-virtual {p0, v0}, Lcom/google/android/cameraview/CameraView;->setFacing(I)V

    .line 364
    iget-object v0, p1, Lcom/google/android/cameraview/CameraView$SavedState;->ratio:Lcom/google/android/cameraview/AspectRatio;

    invoke-virtual {p0, v0}, Lcom/google/android/cameraview/CameraView;->setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)V

    .line 365
    iget-boolean v0, p1, Lcom/google/android/cameraview/CameraView$SavedState;->autoFocus:Z

    invoke-virtual {p0, v0}, Lcom/google/android/cameraview/CameraView;->setAutoFocus(Z)V

    .line 366
    iget p1, p1, Lcom/google/android/cameraview/CameraView$SavedState;->flash:I

    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/CameraView;->setFlash(I)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 347
    new-instance v0, Lcom/google/android/cameraview/CameraView$SavedState;

    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/android/cameraview/CameraView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 348
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getFacing()I

    move-result v1

    iput v1, v0, Lcom/google/android/cameraview/CameraView$SavedState;->facing:I

    .line 349
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getAspectRatio()Lcom/google/android/cameraview/AspectRatio;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/cameraview/CameraView$SavedState;->ratio:Lcom/google/android/cameraview/AspectRatio;

    .line 350
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getAutoFocus()Z

    move-result v1

    iput-boolean v1, v0, Lcom/google/android/cameraview/CameraView$SavedState;->autoFocus:Z

    .line 351
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getFlash()I

    move-result v1

    iput v1, v0, Lcom/google/android/cameraview/CameraView$SavedState;->flash:I

    return-object v0
.end method

.method public openCameraBefore()V
    .locals 0

    .line 374
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->removeAllViews()V

    .line 375
    invoke-direct {p0}, Lcom/google/android/cameraview/CameraView;->initPreView()V

    return-void
.end method

.method protected preRect2RealDataRect(Landroid/view/View;)Landroid/graphics/RectF;
    .locals 10

    .line 234
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 236
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getMeasuredHeight()I

    move-result v1

    .line 237
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getMeasuredWidth()I

    move-result v2

    .line 239
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getAspectRatio()Lcom/google/android/cameraview/AspectRatio;

    move-result-object v3

    if-nez v3, :cond_0

    return-object v0

    .line 244
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v6, :cond_1

    .line 246
    sput v5, Lcom/ailiwean/core/Config;->displayOrientation:I

    .line 247
    invoke-virtual {v3}, Lcom/google/android/cameraview/AspectRatio;->inverse()Lcom/google/android/cameraview/AspectRatio;

    move-result-object v3

    goto :goto_0

    .line 249
    :cond_1
    iget-object v4, p0, Lcom/google/android/cameraview/CameraView;->mDisplayOrientationDetector:Lcom/google/android/cameraview/DisplayOrientationDetector;

    invoke-virtual {v4}, Lcom/google/android/cameraview/DisplayOrientationDetector;->getLastKnownDisplayOrientation()I

    move-result v4

    if-eqz v4, :cond_2

    .line 250
    iget-object v4, p0, Lcom/google/android/cameraview/CameraView;->mDisplayOrientationDetector:Lcom/google/android/cameraview/DisplayOrientationDetector;

    invoke-virtual {v4}, Lcom/google/android/cameraview/DisplayOrientationDetector;->getLastKnownDisplayOrientation()I

    move-result v4

    sput v4, Lcom/ailiwean/core/Config;->displayOrientation:I

    .line 253
    :cond_2
    :goto_0
    invoke-virtual {v3}, Lcom/google/android/cameraview/AspectRatio;->getY()I

    move-result v4

    mul-int/2addr v4, v2

    invoke-virtual {v3}, Lcom/google/android/cameraview/AspectRatio;->getX()I

    move-result v7

    div-int/2addr v4, v7

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/high16 v9, 0x40000000    # 2.0f

    if-ge v1, v4, :cond_3

    .line 254
    invoke-virtual {v3}, Lcom/google/android/cameraview/AspectRatio;->getY()I

    move-result v4

    mul-int/2addr v4, v2

    int-to-float v4, v4

    invoke-virtual {v3}, Lcom/google/android/cameraview/AspectRatio;->getX()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v4, v3

    float-to-int v3, v4

    sub-int v1, v3, v1

    int-to-float v1, v1

    div-float/2addr v1, v9

    int-to-float v4, v3

    div-float/2addr v1, v4

    .line 256
    invoke-direct {p0, p1, v2, v3}, Lcom/google/android/cameraview/CameraView;->findEdgeRatio(Landroid/view/View;II)[F

    move-result-object p1

    .line 257
    aget v2, p1, v5

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 258
    aget v2, p1, v8

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 259
    aget v2, p1, v6

    add-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->top:F

    .line 260
    aget p1, p1, v7

    add-float/2addr v1, p1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_1

    .line 262
    :cond_3
    invoke-virtual {v3}, Lcom/google/android/cameraview/AspectRatio;->getX()I

    move-result v4

    mul-int/2addr v4, v1

    int-to-float v4, v4

    invoke-virtual {v3}, Lcom/google/android/cameraview/AspectRatio;->getY()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v4, v3

    float-to-int v3, v4

    sub-int v2, v3, v2

    int-to-float v2, v2

    div-float/2addr v2, v9

    int-to-float v4, v3

    div-float/2addr v2, v4

    .line 264
    invoke-direct {p0, p1, v3, v1}, Lcom/google/android/cameraview/CameraView;->findEdgeRatio(Landroid/view/View;II)[F

    move-result-object p1

    .line 265
    aget v1, p1, v5

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 266
    aget v1, p1, v8

    add-float/2addr v2, v1

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 267
    aget v1, p1, v6

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 268
    aget p1, p1, v7

    iput p1, v0, Landroid/graphics/RectF;->bottom:F

    :goto_1
    return-object v0
.end method

.method protected provideAspectRatio()Lcom/google/android/cameraview/AspectRatio;
    .locals 1

    .line 476
    sget-object v0, Lcom/google/android/cameraview/Constants;->DEFAULT_ASPECT_RATIO:Lcom/google/android/cameraview/AspectRatio;

    return-object v0
.end method

.method protected provideCameraHandler(Landroid/os/Handler;)V
    .locals 1

    .line 336
    iput-object p1, p0, Lcom/google/android/cameraview/CameraView;->cameraHandler:Landroid/os/Handler;

    .line 337
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->preview:Lcom/google/android/cameraview/PreviewImpl;

    if-eqz v0, :cond_0

    .line 338
    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/PreviewImpl;->setCameraHandle(Landroid/os/Handler;)V

    :cond_0
    return-void
.end method

.method public removeCallback(Lcom/google/android/cameraview/CameraView$Callback;)V
    .locals 1

    .line 430
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mCallbacks:Lcom/google/android/cameraview/CameraView$CallbackBridge;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraView$CallbackBridge;->remove(Lcom/google/android/cameraview/CameraView$Callback;)V

    return-void
.end method

.method public setAdjustViewBounds(Z)V
    .locals 1

    .line 439
    iget-boolean v0, p0, Lcom/google/android/cameraview/CameraView;->mAdjustViewBounds:Z

    if-eq v0, p1, :cond_0

    .line 440
    iput-boolean p1, p0, Lcom/google/android/cameraview/CameraView;->mAdjustViewBounds:Z

    .line 441
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->requestLayout()V

    :cond_0
    return-void
.end method

.method public setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)V
    .locals 1

    .line 492
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraViewImpl;->setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 493
    iget-object p1, p0, Lcom/google/android/cameraview/CameraView;->mainHand:Landroid/os/Handler;

    new-instance v0, Lcom/google/android/cameraview/CameraView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/google/android/cameraview/CameraView$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/cameraview/CameraView;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public setAutoFocus(Z)V
    .locals 1

    .line 515
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraViewImpl;->setAutoFocus(Z)V

    return-void
.end method

.method public setFacing(I)V
    .locals 1

    .line 461
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraViewImpl;->setFacing(I)V

    return-void
.end method

.method public setFlash(I)V
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraViewImpl;->setFlash(I)V

    return-void
.end method

.method protected start()V
    .locals 3

    .line 386
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->isCameraOpened()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->start()Z

    move-result v0

    if-nez v0, :cond_0

    .line 388
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 390
    new-instance v1, Lcom/google/android/cameraview/Camera1;

    iget-object v2, p0, Lcom/google/android/cameraview/CameraView;->mCallbacks:Lcom/google/android/cameraview/CameraView$CallbackBridge;

    invoke-direct {v1, v2}, Lcom/google/android/cameraview/Camera1;-><init>(Lcom/google/android/cameraview/CameraViewImpl$Callback;)V

    iput-object v1, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    .line 391
    iget-object v2, p0, Lcom/google/android/cameraview/CameraView;->preview:Lcom/google/android/cameraview/PreviewImpl;

    invoke-virtual {v1, v2}, Lcom/google/android/cameraview/CameraViewImpl;->updatePreView(Lcom/google/android/cameraview/PreviewImpl;)V

    .line 392
    invoke-virtual {p0, v0}, Lcom/google/android/cameraview/CameraView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 393
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->start()Z

    :cond_0
    return-void
.end method

.method protected stop()V
    .locals 1

    .line 402
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->isCameraOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 403
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->stop()V

    :cond_0
    return-void
.end method

.method public takePicture()V
    .locals 1

    .line 553
    invoke-virtual {p0}, Lcom/google/android/cameraview/CameraView;->isCameraOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 554
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {v0}, Lcom/google/android/cameraview/CameraViewImpl;->takePicture()V

    :cond_0
    return-void
.end method

.method protected useRectMeteringWithFocus(Landroid/view/View;)V
    .locals 1

    .line 295
    iget-object v0, p0, Lcom/google/android/cameraview/CameraView;->mImpl:Lcom/google/android/cameraview/CameraViewImpl;

    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/CameraView;->preRect2RealDataRect(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraViewImpl;->rectMeteringWithFocus(Landroid/graphics/RectF;)V

    return-void
.end method
