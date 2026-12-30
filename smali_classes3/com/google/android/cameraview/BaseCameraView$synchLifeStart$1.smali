.class public final Lcom/google/android/cameraview/BaseCameraView$synchLifeStart$1;
.super Ljava/lang/Object;
.source "BaseCameraView.kt"

# interfaces
.implements Lcom/ailiwean/core/view/LifeOwner;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/cameraview/BaseCameraView;->synchLifeStart(Landroidx/lifecycle/Lifecycle;)V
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
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016J\u0008\u0010\u0005\u001a\u00020\u0003H\u0016J\u0008\u0010\u0006\u001a\u00020\u0003H\u0016J\u0008\u0010\u0007\u001a\u00020\u0003H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/google/android/cameraview/BaseCameraView$synchLifeStart$1",
        "Lcom/ailiwean/core/view/LifeOwner;",
        "onCreate",
        "",
        "onDestroy",
        "onPause",
        "onResume",
        "onStop",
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

    .line 88
    iput-object p1, p0, Lcom/google/android/cameraview/BaseCameraView$synchLifeStart$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$synchLifeStart$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-static {v0}, Lcom/google/android/cameraview/BaseCameraView;->access$onCameraCreate(Lcom/google/android/cameraview/BaseCameraView;)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$synchLifeStart$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-virtual {v0}, Lcom/google/android/cameraview/BaseCameraView;->onCameraPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$synchLifeStart$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-virtual {v0}, Lcom/google/android/cameraview/BaseCameraView;->onCameraResume()V

    return-void
.end method

.method public onStop()V
    .locals 0

    return-void
.end method
