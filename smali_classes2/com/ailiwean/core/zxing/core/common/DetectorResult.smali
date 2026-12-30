.class public Lcom/ailiwean/core/zxing/core/common/DetectorResult;
.super Ljava/lang/Object;
.source "DetectorResult.java"


# instance fields
.field private final bits:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

.field private final points:[Lcom/ailiwean/core/zxing/core/ResultPoint;


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;[Lcom/ailiwean/core/zxing/core/ResultPoint;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->bits:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    .line 36
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->points:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    return-void
.end method


# virtual methods
.method public final getBits()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->bits:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-object v0
.end method

.method public final getPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/DetectorResult;->points:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    return-object v0
.end method
