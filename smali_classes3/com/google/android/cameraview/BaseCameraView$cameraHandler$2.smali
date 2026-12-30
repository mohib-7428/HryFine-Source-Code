.class final Lcom/google/android/cameraview/BaseCameraView$cameraHandler$2;
.super Lkotlin/jvm/internal/Lambda;
.source "BaseCameraView.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/cameraview/BaseCameraView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroid/os/Handler;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBaseCameraView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BaseCameraView.kt\ncom/google/android/cameraview/BaseCameraView$cameraHandler$2\n*L\n1#1,259:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Landroid/os/Handler;",
        "invoke"
    }
    k = 0x3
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

    iput-object p1, p0, Lcom/google/android/cameraview/BaseCameraView$cameraHandler$2;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/os/Handler;
    .locals 2

    .line 172
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CameraProcessThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 173
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 174
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 176
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$cameraHandler$2;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-virtual {v0, v1}, Lcom/google/android/cameraview/BaseCameraView;->provideCameraHandler(Landroid/os/Handler;)V

    return-object v1
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/google/android/cameraview/BaseCameraView$cameraHandler$2;->invoke()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method
