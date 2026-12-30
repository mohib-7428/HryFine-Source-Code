.class public final Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;
.super Lcom/ailiwean/core/zxing/core/common/DetectorResult;
.source "AztecDetectorResult.java"


# instance fields
.field private final compact:Z

.field private final nbDatablocks:I

.field private final nbLayers:I


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;[Lcom/ailiwean/core/zxing/core/ResultPoint;ZII)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/common/DetectorResult;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;[Lcom/ailiwean/core/zxing/core/ResultPoint;)V

    .line 41
    iput-boolean p3, p0, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->compact:Z

    .line 42
    iput p4, p0, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->nbDatablocks:I

    .line 43
    iput p5, p0, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->nbLayers:I

    return-void
.end method


# virtual methods
.method public getNbDatablocks()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->nbDatablocks:I

    return v0
.end method

.method public getNbLayers()I
    .locals 1

    .line 47
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->nbLayers:I

    return v0
.end method

.method public isCompact()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lcom/ailiwean/core/zxing/core/aztec/AztecDetectorResult;->compact:Z

    return v0
.end method
