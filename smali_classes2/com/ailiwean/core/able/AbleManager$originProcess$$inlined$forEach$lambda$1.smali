.class final Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;
.super Ljava/lang/Object;
.source "AbleManager.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/able/AbleManager;->originProcess(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;[BII)V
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
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "run",
        "com/ailiwean/core/able/AbleManager$originProcess$1$1"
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

.field final synthetic $data$inlined:[B

.field final synthetic $dataHeight$inlined:I

.field final synthetic $dataWidth$inlined:I

.field final synthetic $source$inlined:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

.field final synthetic this$0:Lcom/ailiwean/core/able/AbleManager;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/able/PixsValuesAble;Lcom/ailiwean/core/able/AbleManager;[BIILcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;)V
    .locals 0

    iput-object p1, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$able:Lcom/ailiwean/core/able/PixsValuesAble;

    iput-object p2, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->this$0:Lcom/ailiwean/core/able/AbleManager;

    iput-object p3, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$data$inlined:[B

    iput p4, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$dataWidth$inlined:I

    iput p5, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$dataHeight$inlined:I

    iput-object p6, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$source$inlined:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 99
    iget-object v0, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$able:Lcom/ailiwean/core/able/PixsValuesAble;

    iget-object v1, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$data$inlined:[B

    iget v2, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$dataWidth$inlined:I

    iget v3, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$dataHeight$inlined:I

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/ailiwean/core/able/PixsValuesAble;->cusAction([BIIZ)V

    .line 100
    iget-object v0, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$able:Lcom/ailiwean/core/able/PixsValuesAble;

    iget-object v1, p0, Lcom/ailiwean/core/able/AbleManager$originProcess$$inlined$forEach$lambda$1;->$source$inlined:Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v4, v2}, Lcom/ailiwean/core/able/PixsValuesAble;->needParseDeploy(Lcom/ailiwean/core/zxing/core/PlanarYUVLuminanceSource;ZLcom/ailiwean/core/zxing/core/Result;)V

    return-void
.end method
