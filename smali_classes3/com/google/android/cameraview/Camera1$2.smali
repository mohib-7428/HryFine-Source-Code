.class Lcom/google/android/cameraview/Camera1$2;
.super Ljava/lang/Object;
.source "Camera1.java"

# interfaces
.implements Landroid/hardware/Camera$PictureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/cameraview/Camera1;->takePictureInternal()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/cameraview/Camera1;


# direct methods
.method constructor <init>(Lcom/google/android/cameraview/Camera1;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/google/android/cameraview/Camera1$2;->this$0:Lcom/google/android/cameraview/Camera1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPictureTaken([BLandroid/hardware/Camera;)V
    .locals 2

    .line 277
    iget-object v0, p0, Lcom/google/android/cameraview/Camera1$2;->this$0:Lcom/google/android/cameraview/Camera1;

    invoke-static {v0}, Lcom/google/android/cameraview/Camera1;->access$000(Lcom/google/android/cameraview/Camera1;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 278
    iget-object v0, p0, Lcom/google/android/cameraview/Camera1$2;->this$0:Lcom/google/android/cameraview/Camera1;

    iget-object v0, v0, Lcom/google/android/cameraview/Camera1;->mCallback:Lcom/google/android/cameraview/CameraViewImpl$Callback;

    invoke-interface {v0, p1}, Lcom/google/android/cameraview/CameraViewImpl$Callback;->onPictureTaken([B)V

    .line 279
    iget-object p1, p0, Lcom/google/android/cameraview/Camera1$2;->this$0:Lcom/google/android/cameraview/Camera1;

    invoke-virtual {p1}, Lcom/google/android/cameraview/Camera1;->isCameraOpened()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 280
    invoke-virtual {p2}, Landroid/hardware/Camera;->cancelAutoFocus()V

    .line 281
    invoke-virtual {p2}, Landroid/hardware/Camera;->startPreview()V

    :cond_0
    return-void
.end method
