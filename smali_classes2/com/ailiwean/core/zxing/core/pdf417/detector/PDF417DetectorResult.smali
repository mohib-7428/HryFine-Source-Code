.class public final Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;
.super Ljava/lang/Object;
.source "PDF417DetectorResult.java"


# instance fields
.field private final bits:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

.field private final points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Lcom/ailiwean/core/zxing/core/ResultPoint;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/common/BitMatrix;",
            "Ljava/util/List<",
            "[",
            "Lcom/ailiwean/core/zxing/core/ResultPoint;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;->bits:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    .line 35
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;->points:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getBits()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;->bits:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-object v0
.end method

.method public getPoints()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Lcom/ailiwean/core/zxing/core/ResultPoint;",
            ">;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/pdf417/detector/PDF417DetectorResult;->points:Ljava/util/List;

    return-object v0
.end method
