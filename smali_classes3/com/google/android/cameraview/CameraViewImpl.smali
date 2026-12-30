.class abstract Lcom/google/android/cameraview/CameraViewImpl;
.super Ljava/lang/Object;
.source "CameraViewImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/cameraview/CameraViewImpl$Callback;
    }
.end annotation


# instance fields
.field protected final mCallback:Lcom/google/android/cameraview/CameraViewImpl$Callback;

.field protected mPreview:Lcom/google/android/cameraview/PreviewImpl;


# direct methods
.method constructor <init>(Lcom/google/android/cameraview/CameraViewImpl$Callback;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lcom/google/android/cameraview/CameraViewImpl;->mPreview:Lcom/google/android/cameraview/PreviewImpl;

    .line 33
    iput-object p1, p0, Lcom/google/android/cameraview/CameraViewImpl;->mCallback:Lcom/google/android/cameraview/CameraViewImpl$Callback;

    return-void
.end method


# virtual methods
.method abstract getAspectRatio()Lcom/google/android/cameraview/AspectRatio;
.end method

.method abstract getAutoFocus()Z
.end method

.method abstract getFacing()I
.end method

.method abstract getFlash()I
.end method

.method abstract getSupportedAspectRatios()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/google/android/cameraview/AspectRatio;",
            ">;"
        }
    .end annotation
.end method

.method getView()Landroid/view/View;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/google/android/cameraview/CameraViewImpl;->mPreview:Lcom/google/android/cameraview/PreviewImpl;

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {v0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method abstract isCameraOpened()Z
.end method

.method abstract lightOperator(Z)V
.end method

.method protected rectMeteringWithFocus(Landroid/graphics/RectF;)V
    .locals 0

    return-void
.end method

.method abstract setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)Z
.end method

.method abstract setAutoFocus(Z)V
.end method

.method abstract setDisplayOrientation(I)V
.end method

.method abstract setFacing(I)V
.end method

.method abstract setFlash(I)V
.end method

.method abstract setZoom(F)V
.end method

.method abstract start()Z
.end method

.method abstract stop()V
.end method

.method abstract takePicture()V
.end method

.method abstract toZoomMax()V
.end method

.method abstract toZoomMin()V
.end method

.method public updatePreView(Lcom/google/android/cameraview/PreviewImpl;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/google/android/cameraview/CameraViewImpl;->mPreview:Lcom/google/android/cameraview/PreviewImpl;

    return-void
.end method
