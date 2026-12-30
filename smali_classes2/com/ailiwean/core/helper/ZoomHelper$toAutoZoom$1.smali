.class public final Lcom/ailiwean/core/helper/ZoomHelper$toAutoZoom$1;
.super Lcom/ailiwean/core/OnGestureListener;
.source "ZoomHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/helper/ZoomHelper;->toAutoZoom(Lcom/google/android/cameraview/BaseCameraView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nZoomHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ZoomHelper.kt\ncom/ailiwean/core/helper/ZoomHelper$toAutoZoom$1\n*L\n1#1,53:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016J\u0018\u0010\u0005\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/ailiwean/core/helper/ZoomHelper$toAutoZoom$1",
        "Lcom/ailiwean/core/OnGestureListener;",
        "onDoubleClick",
        "",
        "onStepEnd",
        "onStepFingerChange",
        "total",
        "",
        "offset",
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
.field final synthetic $view:Lcom/google/android/cameraview/BaseCameraView;


# direct methods
.method constructor <init>(Lcom/google/android/cameraview/BaseCameraView;Landroid/content/Context;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/ailiwean/core/helper/ZoomHelper$toAutoZoom$1;->$view:Lcom/google/android/cameraview/BaseCameraView;

    invoke-direct {p0, p2}, Lcom/ailiwean/core/OnGestureListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onDoubleClick()V
    .locals 3

    .line 39
    iget-object v0, p0, Lcom/ailiwean/core/helper/ZoomHelper$toAutoZoom$1;->$view:Lcom/google/android/cameraview/BaseCameraView;

    sget v1, Lcom/ailiwean/core/Config;->currentZoom:F

    const v2, 0x3cf5c28f    # 0.03f

    add-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/google/android/cameraview/BaseCameraView;->setZoom(F)V

    return-void
.end method

.method public onStepEnd()V
    .locals 2

    .line 43
    sget-object v0, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ailiwean/core/helper/ZoomHelper;->setCurrentOnce(F)V

    return-void
.end method

.method public onStepFingerChange(FF)V
    .locals 3

    .line 25
    sget-object p1, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    invoke-virtual {p1}, Lcom/ailiwean/core/helper/ZoomHelper;->getCurrentOnce()F

    move-result p1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-nez p1, :cond_0

    .line 26
    sget-object p1, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    sget v1, Lcom/ailiwean/core/Config;->currentZoom:F

    invoke-virtual {p1, v1}, Lcom/ailiwean/core/helper/ZoomHelper;->setCurrentOnce(F)V

    .line 28
    :cond_0
    sget-object p1, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    invoke-virtual {p1}, Lcom/ailiwean/core/helper/ZoomHelper;->getCurrentOnce()F

    move-result v1

    const/16 v2, 0x1f40

    int-to-float v2, v2

    div-float/2addr p2, v2

    add-float/2addr v1, p2

    invoke-virtual {p1, v1}, Lcom/ailiwean/core/helper/ZoomHelper;->setCurrentOnce(F)V

    .line 29
    iget-object p1, p0, Lcom/ailiwean/core/helper/ZoomHelper$toAutoZoom$1;->$view:Lcom/google/android/cameraview/BaseCameraView;

    sget-object p2, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    invoke-virtual {p2}, Lcom/ailiwean/core/helper/ZoomHelper;->getCurrentOnce()F

    move-result p2

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v2, p2, v1

    if-lez v2, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    cmpg-float v1, p2, v0

    if-gez v1, :cond_2

    goto :goto_0

    :cond_2
    move v0, p2

    :goto_0
    invoke-virtual {p1, v0}, Lcom/google/android/cameraview/BaseCameraView;->setZoom(F)V

    return-void
.end method
