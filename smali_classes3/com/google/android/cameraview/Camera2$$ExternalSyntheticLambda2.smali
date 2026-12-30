.class public final synthetic Lcom/google/android/cameraview/Camera2$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/cameraview/PreviewImpl$Callback;


# instance fields
.field public final synthetic f$0:Lcom/google/android/cameraview/Camera2;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/cameraview/Camera2;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/cameraview/Camera2$$ExternalSyntheticLambda2;->f$0:Lcom/google/android/cameraview/Camera2;

    return-void
.end method


# virtual methods
.method public final onSurfaceChanged()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/google/android/cameraview/Camera2$$ExternalSyntheticLambda2;->f$0:Lcom/google/android/cameraview/Camera2;

    invoke-virtual {v0}, Lcom/google/android/cameraview/Camera2;->startCaptureSession()V

    return-void
.end method
