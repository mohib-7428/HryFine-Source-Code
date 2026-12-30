.class final Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;
.super Ljava/lang/Object;
.source "AbleManager.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/able/AbleManager;->grayscaleProcess(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;)V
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
.field final synthetic $source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

.field final synthetic this$0:Lcom/ailiwean/core/able/AbleManager;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/able/AbleManager;Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->this$0:Lcom/ailiwean/core/able/AbleManager;

    iput-object p2, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 73
    iget-object v0, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->this$0:Lcom/ailiwean/core/able/AbleManager;

    invoke-static {v0}, Lcom/ailiwean/core/able/AbleManager;->access$getProcessDispatch$p(Lcom/ailiwean/core/able/AbleManager;)Lcom/ailiwean/module_grayscale/Dispatch;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    iget-object v1, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getMatrix()[B

    move-result-object v1

    iget-object v2, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHeight()I

    move-result v3

    invoke-interface {v0, v1, v2, v3}, Lcom/ailiwean/module_grayscale/Dispatch;->dispatch([BII)[B

    .line 74
    iget-object v0, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->this$0:Lcom/ailiwean/core/able/AbleManager;

    invoke-static {v0}, Lcom/ailiwean/core/able/AbleManager;->access$getAbleList$p(Lcom/ailiwean/core/able/AbleManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ailiwean/core/able/PixsValuesAble;

    const/4 v2, 0x0

    .line 76
    invoke-virtual {v1, v2}, Lcom/ailiwean/core/able/PixsValuesAble;->isCycleRun(Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 78
    iget-object v3, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->this$0:Lcom/ailiwean/core/able/AbleManager;

    invoke-static {v3}, Lcom/ailiwean/core/able/AbleManager;->access$getServer$p(Lcom/ailiwean/core/able/AbleManager;)Lcom/ailiwean/core/WorkThreadServer;

    move-result-object v3

    invoke-virtual {v1, v2}, Lcom/ailiwean/core/able/PixsValuesAble;->provideType(Z)I

    move-result v2

    new-instance v4, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;

    invoke-direct {v4, p0, v1}, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;-><init>(Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;Lcom/ailiwean/core/able/PixsValuesAble;)V

    check-cast v4, Ljava/lang/Runnable;

    invoke-static {v2, v4}, Lcom/ailiwean/core/TypeRunnable;->create(ILjava/lang/Runnable;)Lcom/ailiwean/core/TypeRunnable;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/ailiwean/core/WorkThreadServer;->post(Lcom/ailiwean/core/TypeRunnable;)V

    goto :goto_0

    :cond_2
    return-void
.end method
