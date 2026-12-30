.class abstract Lcom/google/android/cameraview/DisplayOrientationDetector;
.super Ljava/lang/Object;
.source "DisplayOrientationDetector.java"


# static fields
.field static final DISPLAY_ORIENTATIONS:Landroid/util/SparseIntArray;


# instance fields
.field private isVisiable:Z

.field mDisplay:Landroid/view/Display;

.field private mLastKnownDisplayOrientation:I

.field private final mOrientationEventListener:Landroid/view/OrientationEventListener;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 37
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/google/android/cameraview/DisplayOrientationDetector;->DISPLAY_ORIENTATIONS:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    .line 40
    invoke-virtual {v0, v1, v1}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x1

    const/16 v2, 0x5a

    .line 41
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x2

    const/16 v2, 0xb4

    .line 42
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const/4 v1, 0x3

    const/16 v2, 0x10e

    .line 43
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mLastKnownDisplayOrientation:I

    const/4 v0, 0x1

    .line 109
    iput-boolean v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->isVisiable:Z

    .line 51
    new-instance v0, Lcom/google/android/cameraview/DisplayOrientationDetector$1;

    invoke-direct {v0, p0, p1}, Lcom/google/android/cameraview/DisplayOrientationDetector$1;-><init>(Lcom/google/android/cameraview/DisplayOrientationDetector;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mOrientationEventListener:Landroid/view/OrientationEventListener;

    return-void
.end method


# virtual methods
.method public disable()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mOrientationEventListener:Landroid/view/OrientationEventListener;

    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->disable()V

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mDisplay:Landroid/view/Display;

    return-void
.end method

.method dispatchOnDisplayOrientationChanged(I)V
    .locals 0

    .line 88
    iput p1, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mLastKnownDisplayOrientation:I

    .line 89
    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/DisplayOrientationDetector;->onDisplayOrientationChanged(I)V

    return-void
.end method

.method public enable(Landroid/view/Display;)V
    .locals 1

    .line 72
    iput-object p1, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mDisplay:Landroid/view/Display;

    .line 73
    iget-object v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mOrientationEventListener:Landroid/view/OrientationEventListener;

    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->enable()V

    .line 75
    sget-object v0, Lcom/google/android/cameraview/DisplayOrientationDetector;->DISPLAY_ORIENTATIONS:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/cameraview/DisplayOrientationDetector;->dispatchOnDisplayOrientationChanged(I)V

    return-void
.end method

.method public getLastKnownDisplayOrientation()I
    .locals 1

    .line 84
    iget v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mLastKnownDisplayOrientation:I

    return v0
.end method

.method public isHorizontal()Z
    .locals 1

    .line 97
    iget v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mLastKnownDisplayOrientation:I

    rem-int/lit16 v0, v0, 0xb4

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVertical()Z
    .locals 1

    .line 93
    iget v0, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->mLastKnownDisplayOrientation:I

    rem-int/lit16 v0, v0, 0xb4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isVisiable(Z)V
    .locals 0

    .line 112
    iput-boolean p1, p0, Lcom/google/android/cameraview/DisplayOrientationDetector;->isVisiable:Z

    return-void
.end method

.method public abstract onDisplayOrientationChanged(I)V
.end method
