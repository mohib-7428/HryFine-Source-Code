.class public final synthetic Lcom/google/android/cameraview/Camera1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/cameraview/PreviewImpl$Callback;


# instance fields
.field public final synthetic f$0:Lcom/google/android/cameraview/Camera1;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/cameraview/Camera1;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/cameraview/Camera1$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/cameraview/Camera1;

    return-void
.end method


# virtual methods
.method public final onSurfaceChanged()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/google/android/cameraview/Camera1$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/cameraview/Camera1;

    invoke-virtual {v0}, Lcom/google/android/cameraview/Camera1;->lambda$updatePreView$0$com-google-android-cameraview-Camera1()V

    return-void
.end method
