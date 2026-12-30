.class public final Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;
.super Ljava/lang/Object;
.source "AztecCode.java"


# instance fields
.field private codeWords:I

.field private compact:Z

.field private layers:I

.field private matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

.field private size:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCodeWords()I
    .locals 1

    .line 72
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->codeWords:I

    return v0
.end method

.method public getLayers()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->layers:I

    return v0
.end method

.method public getMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-object v0
.end method

.method public getSize()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->size:I

    return v0
.end method

.method public isCompact()Z
    .locals 1

    .line 39
    iget-boolean v0, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->compact:Z

    return v0
.end method

.method public setCodeWords(I)V
    .locals 0

    .line 76
    iput p1, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->codeWords:I

    return-void
.end method

.method public setCompact(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->compact:Z

    return-void
.end method

.method public setLayers(I)V
    .locals 0

    .line 65
    iput p1, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->layers:I

    return-void
.end method

.method public setMatrix(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->matrix:Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/AztecCode;->size:I

    return-void
.end method
