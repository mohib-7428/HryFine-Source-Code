.class public final Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;
.super Ljava/lang/Object;
.source "ReedSolomonEncoder.java"


# instance fields
.field private final cachedGenerators:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;",
            ">;"
        }
    .end annotation
.end field

.field private final field:Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;)V
    .locals 3

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->field:Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->cachedGenerators:Ljava/util/List;

    .line 37
    new-instance v1, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    const/4 v2, 0x1

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-direct {v1, p1, v2}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;-><init>(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;[I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private buildGenerator(I)Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;
    .locals 7

    .line 41
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->cachedGenerators:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->cachedGenerators:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    .line 43
    iget-object v1, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->cachedGenerators:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    :goto_0
    if-gt v1, p1, :cond_0

    .line 44
    new-instance v3, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    iget-object v4, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->field:Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;

    add-int/lit8 v5, v1, -0x1

    .line 45
    invoke-virtual {v4}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;->getGeneratorBase()I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v4, v5}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;->exp(I)I

    move-result v5

    filled-new-array {v2, v5}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;-><init>(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;[I)V

    .line 44
    invoke-virtual {v0, v3}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;->multiply(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;)Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    move-result-object v0

    .line 46
    iget-object v3, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->cachedGenerators:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 50
    :cond_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->cachedGenerators:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    return-object p1
.end method


# virtual methods
.method public encode([II)V
    .locals 6

    if-eqz p2, :cond_2

    .line 57
    array-length v0, p1

    sub-int/2addr v0, p2

    if-lez v0, :cond_1

    .line 61
    invoke-direct {p0, p2}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->buildGenerator(I)Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    move-result-object v1

    .line 62
    new-array v2, v0, [I

    const/4 v3, 0x0

    .line 63
    invoke-static {p1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 64
    new-instance v4, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    iget-object v5, p0, Lcom/ailiwean/core/zxing/core/common/reedsolomon/ReedSolomonEncoder;->field:Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;

    invoke-direct {v4, v5, v2}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;-><init>(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGF;[I)V

    const/4 v2, 0x1

    .line 65
    invoke-virtual {v4, p2, v2}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;->multiplyByMonomial(II)Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    move-result-object v4

    .line 66
    invoke-virtual {v4, v1}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;->divide(Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;)[Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;

    move-result-object v1

    aget-object v1, v1, v2

    .line 67
    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/common/reedsolomon/GenericGFPoly;->getCoefficients()[I

    move-result-object v1

    .line 68
    array-length v2, v1

    sub-int/2addr p2, v2

    move v2, v3

    :goto_0
    if-ge v2, p2, :cond_0

    add-int v4, v0, v2

    .line 70
    aput v3, p1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr v0, p2

    .line 72
    array-length p2, v1

    invoke-static {v1, v3, p1, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 59
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No data bytes provided"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 55
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No error correction bytes"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
