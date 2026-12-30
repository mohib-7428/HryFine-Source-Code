.class public final Lcom/google/android/cameraview/BaseCameraView$1;
.super Lcom/google/android/cameraview/CameraView$Callback;
.source "BaseCameraView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/cameraview/BaseCameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0018\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u001a\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "com/google/android/cameraview/BaseCameraView$1",
        "Lcom/google/android/cameraview/CameraView$Callback;",
        "onCameraClosed",
        "",
        "cameraView",
        "Lcom/google/android/cameraview/CameraView;",
        "onCameraOpened",
        "onPictureTaken",
        "data",
        "",
        "onPreviewByte",
        "module_camera_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/cameraview/BaseCameraView;


# direct methods
.method constructor <init>(Lcom/google/android/cameraview/BaseCameraView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    iput-object p1, p0, Lcom/google/android/cameraview/BaseCameraView$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-direct {p0}, Lcom/google/android/cameraview/CameraView$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraClosed(Lcom/google/android/cameraview/CameraView;)V
    .locals 2

    const-string v0, "cameraView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    iget-object v0, v0, Lcom/google/android/cameraview/BaseCameraView;->mainHand:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/cameraview/BaseCameraView$1$onCameraClosed$1;

    invoke-direct {v1, p0, p1}, Lcom/google/android/cameraview/BaseCameraView$1$onCameraClosed$1;-><init>(Lcom/google/android/cameraview/BaseCameraView$1;Lcom/google/android/cameraview/CameraView;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onCameraOpened(Lcom/google/android/cameraview/CameraView;)V
    .locals 2

    const-string v0, "cameraView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    iget-object v0, v0, Lcom/google/android/cameraview/BaseCameraView;->mainHand:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/cameraview/BaseCameraView$1$onCameraOpened$1;

    invoke-direct {v1, p0, p1}, Lcom/google/android/cameraview/BaseCameraView$1$onCameraOpened$1;-><init>(Lcom/google/android/cameraview/BaseCameraView$1;Lcom/google/android/cameraview/CameraView;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPictureTaken(Lcom/google/android/cameraview/CameraView;[B)V
    .locals 2

    const-string v0, "cameraView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    iget-object v0, v0, Lcom/google/android/cameraview/BaseCameraView;->mainHand:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/cameraview/BaseCameraView$1$onPictureTaken$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/android/cameraview/BaseCameraView$1$onPictureTaken$1;-><init>(Lcom/google/android/cameraview/BaseCameraView$1;Lcom/google/android/cameraview/CameraView;[B)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPreviewByte(Lcom/google/android/cameraview/CameraView;[B)V
    .locals 1

    const-string v0, "cameraView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 63
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/cameraview/BaseCameraView;->onPreviewByteBack(Lcom/google/android/cameraview/CameraView;[B)V

    :cond_0
    return-void
.end method
