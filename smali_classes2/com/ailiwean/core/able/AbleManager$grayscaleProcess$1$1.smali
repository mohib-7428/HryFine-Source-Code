.class final Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;
.super Ljava/lang/Object;
.source "AbleManager.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->run()V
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
.field final synthetic $able:Lcom/ailiwean/core/able/PixsValuesAble;

.field final synthetic this$0:Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;Lcom/ailiwean/core/able/PixsValuesAble;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->this$0:Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;

    iput-object p2, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->$able:Lcom/ailiwean/core/able/PixsValuesAble;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 79
    iget-object v0, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->$able:Lcom/ailiwean/core/able/PixsValuesAble;

    iget-object v1, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->this$0:Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;

    iget-object v1, v1, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getMatrix()[B

    move-result-object v1

    iget-object v2, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->this$0:Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;

    iget-object v2, v2, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->this$0:Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;

    iget-object v3, v3, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ailiwean/core/able/PixsValuesAble;->cusAction([BIIZ)V

    .line 80
    iget-object v0, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->$able:Lcom/ailiwean/core/able/PixsValuesAble;

    iget-object v1, p0, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1$1;->this$0:Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;

    iget-object v1, v1, Lcom/ailiwean/core/able/AbleManager$grayscaleProcess$1;->$source:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v4, v2}, Lcom/ailiwean/core/able/PixsValuesAble;->needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V

    return-void
.end method
