.class abstract Lcom/google/android/cameraview/PreviewImpl;
.super Ljava/lang/Object;
.source "PreviewImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/cameraview/PreviewImpl$Callback;
    }
.end annotation


# instance fields
.field private cameraHandler:Landroid/os/Handler;

.field private mCallback:Lcom/google/android/cameraview/PreviewImpl$Callback;

.field private volatile mHeight:I

.field private volatile mWidth:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected dispatchSurfaceChanged()V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/google/android/cameraview/PreviewImpl;->cameraHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 62
    new-instance v1, Lcom/google/android/cameraview/PreviewImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/google/android/cameraview/PreviewImpl$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/cameraview/PreviewImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 63
    :cond_0
    iget-object v0, p0, Lcom/google/android/cameraview/PreviewImpl;->mCallback:Lcom/google/android/cameraview/PreviewImpl$Callback;

    invoke-interface {v0}, Lcom/google/android/cameraview/PreviewImpl$Callback;->onSurfaceChanged()V

    :goto_0
    return-void
.end method

.method getHeight()I
    .locals 1

    .line 102
    iget v0, p0, Lcom/google/android/cameraview/PreviewImpl;->mHeight:I

    return v0
.end method

.method abstract getOutputClass()Ljava/lang/Class;
.end method

.method abstract getSurface()Landroid/view/Surface;
.end method

.method getSurfaceHolder()Landroid/view/SurfaceHolder;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method getSurfaceTexture()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method abstract getView()Landroid/view/View;
.end method

.method getWidth()I
    .locals 1

    .line 98
    iget v0, p0, Lcom/google/android/cameraview/PreviewImpl;->mWidth:I

    return v0
.end method

.method abstract isReady()Z
.end method

.method synthetic lambda$dispatchSurfaceChanged$0$com-google-android-cameraview-PreviewImpl()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/google/android/cameraview/PreviewImpl;->mCallback:Lcom/google/android/cameraview/PreviewImpl$Callback;

    invoke-interface {v0}, Lcom/google/android/cameraview/PreviewImpl$Callback;->onSurfaceChanged()V

    return-void
.end method

.method synthetic lambda$setSize$1$com-google-android-cameraview-PreviewImpl(Landroid/view/View;II)V
    .locals 3

    .line 82
    invoke-virtual {p0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 83
    invoke-virtual {p0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    if-nez p1, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-le p2, v0, :cond_1

    .line 87
    invoke-virtual {p0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr p2, v2

    neg-int p2, p2

    int-to-float p2, p2

    div-float/2addr p2, v1

    invoke-virtual {v0, p2}, Landroid/view/View;->setTranslationX(F)V

    .line 88
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    if-le p3, p2, :cond_2

    .line 89
    invoke-virtual {p0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    sub-int/2addr p3, p1

    neg-int p1, p3

    int-to-float p1, p1

    div-float/2addr p1, v1

    invoke-virtual {p2, p1}, Landroid/view/View;->setTranslationY(F)V

    :cond_2
    return-void
.end method

.method setBufferSize(II)V
    .locals 0

    return-void
.end method

.method setCallback(Lcom/google/android/cameraview/PreviewImpl$Callback;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lcom/google/android/cameraview/PreviewImpl;->mCallback:Lcom/google/android/cameraview/PreviewImpl$Callback;

    return-void
.end method

.method setCameraHandle(Landroid/os/Handler;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/google/android/cameraview/PreviewImpl;->cameraHandler:Landroid/os/Handler;

    return-void
.end method

.method abstract setDisplayOrientation(I)V
.end method

.method setSize(II)V
    .locals 2

    .line 78
    iput p1, p0, Lcom/google/android/cameraview/PreviewImpl;->mWidth:I

    .line 79
    iput p2, p0, Lcom/google/android/cameraview/PreviewImpl;->mHeight:I

    .line 80
    invoke-virtual {p0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 81
    new-instance v1, Lcom/google/android/cameraview/PreviewImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/google/android/cameraview/PreviewImpl$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/cameraview/PreviewImpl;Landroid/view/View;II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 91
    iget-object p1, p0, Lcom/google/android/cameraview/PreviewImpl;->cameraHandler:Landroid/os/Handler;

    if-eqz p1, :cond_0

    .line 92
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object p1

    sget-object p2, Ljava/lang/Thread$State;->TIMED_WAITING:Ljava/lang/Thread$State;

    if-ne p1, p2, :cond_0

    .line 93
    iget-object p1, p0, Lcom/google/android/cameraview/PreviewImpl;->cameraHandler:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    return-void
.end method

.method public updateAspectRatio(Lcom/google/android/cameraview/AspectRatio;)V
    .locals 1

    const/4 v0, 0x0

    .line 110
    iput v0, p0, Lcom/google/android/cameraview/PreviewImpl;->mWidth:I

    .line 111
    iput v0, p0, Lcom/google/android/cameraview/PreviewImpl;->mHeight:I

    .line 112
    invoke-virtual {p0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/google/android/cameraview/CameraView;

    if-eqz v0, :cond_0

    .line 113
    invoke-virtual {p0}, Lcom/google/android/cameraview/PreviewImpl;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/google/android/cameraview/CameraView;

    invoke-virtual {v0, p1}, Lcom/google/android/cameraview/CameraView;->setAspectRatio(Lcom/google/android/cameraview/AspectRatio;)V

    :cond_0
    return-void
.end method
