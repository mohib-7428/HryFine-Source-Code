.class final Lcom/google/android/cameraview/BaseCameraView$openCamera$1;
.super Ljava/lang/Object;
.source "BaseCameraView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/cameraview/BaseCameraView;->openCamera(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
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

    iput-object p1, p0, Lcom/google/android/cameraview/BaseCameraView$openCamera$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 185
    iget-object v0, p0, Lcom/google/android/cameraview/BaseCameraView$openCamera$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-static {v0}, Lcom/google/android/cameraview/BaseCameraView;->access$isProscribeCamera$p(Lcom/google/android/cameraview/BaseCameraView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 186
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 187
    iget-object v2, p0, Lcom/google/android/cameraview/BaseCameraView$openCamera$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-virtual {v2}, Lcom/google/android/cameraview/BaseCameraView;->start()V

    .line 188
    iget-object v2, p0, Lcom/google/android/cameraview/BaseCameraView$openCamera$1;->this$0:Lcom/google/android/cameraview/BaseCameraView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-virtual {v2, v3, v4}, Lcom/google/android/cameraview/BaseCameraView;->setCameraStartTime(J)V

    :cond_0
    return-void
.end method
