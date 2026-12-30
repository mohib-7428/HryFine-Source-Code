.class public final Lcom/ailiwean/core/helper/ZoomHelper;
.super Ljava/lang/Object;
.source "ZoomHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0007R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/ailiwean/core/helper/ZoomHelper;",
        "",
        "()V",
        "currentOnce",
        "",
        "getCurrentOnce",
        "()F",
        "setCurrentOnce",
        "(F)V",
        "close",
        "",
        "view",
        "Lcom/google/android/cameraview/BaseCameraView;",
        "toAutoZoom",
        "module_camera_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

.field private static currentOnce:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    new-instance v0, Lcom/ailiwean/core/helper/ZoomHelper;

    invoke-direct {v0}, Lcom/ailiwean/core/helper/ZoomHelper;-><init>()V

    sput-object v0, Lcom/ailiwean/core/helper/ZoomHelper;->INSTANCE:Lcom/ailiwean/core/helper/ZoomHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final close(Lcom/google/android/cameraview/BaseCameraView;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 50
    invoke-virtual {p1, v0}, Lcom/google/android/cameraview/BaseCameraView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public final getCurrentOnce()F
    .locals 1

    .line 17
    sget v0, Lcom/ailiwean/core/helper/ZoomHelper;->currentOnce:F

    return v0
.end method

.method public final setCurrentOnce(F)V
    .locals 0

    .line 17
    sput p1, Lcom/ailiwean/core/helper/ZoomHelper;->currentOnce:F

    return-void
.end method

.method public final toAutoZoom(Lcom/google/android/cameraview/BaseCameraView;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 21
    sput v0, Lcom/ailiwean/core/Config;->currentZoom:F

    .line 22
    new-instance v0, Lcom/ailiwean/core/helper/ZoomHelper$toAutoZoom$1;

    invoke-virtual {p1}, Lcom/google/android/cameraview/BaseCameraView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/ailiwean/core/helper/ZoomHelper$toAutoZoom$1;-><init>(Lcom/google/android/cameraview/BaseCameraView;Landroid/content/Context;)V

    check-cast v0, Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, v0}, Lcom/google/android/cameraview/BaseCameraView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
