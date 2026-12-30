.class public final Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;
.super Ljava/lang/Object;
.source "ByQuadrantReader.java"

# interfaces
.implements Lcom/ailiwean/core/zxing/core/Reader;


# instance fields
.field private final delegate:Lcom/ailiwean/core/zxing/core/Reader;


# direct methods
.method public constructor <init>(Lcom/ailiwean/core/zxing/core/Reader;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    return-void
.end method

.method private static makeAbsolute([Lcom/ailiwean/core/zxing/core/ResultPoint;II)V
    .locals 5

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 109
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 110
    aget-object v1, p0, v0

    if-eqz v1, :cond_0

    .line 112
    new-instance v2, Lcom/ailiwean/core/zxing/core/ResultPoint;

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getX()F

    move-result v3

    int-to-float v4, p1

    add-float/2addr v3, v4

    invoke-virtual {v1}, Lcom/ailiwean/core/zxing/core/ResultPoint;->getY()F

    move-result v1

    int-to-float v4, p2

    add-float/2addr v1, v4

    invoke-direct {v2, v3, v1}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    aput-object v2, p0, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p0, p1, v0}, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method

.method public decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ailiwean/core/zxing/core/BinaryBitmap;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;,
            Lcom/ailiwean/core/zxing/core/ChecksumException;,
            Lcom/ailiwean/core/zxing/core/FormatException;
        }
    .end annotation

    .line 58
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getWidth()I

    move-result v0

    .line 59
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->getHeight()I

    move-result v1

    .line 60
    div-int/lit8 v0, v0, 0x2

    .line 61
    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    .line 65
    :try_start_0
    iget-object v3, p0, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    invoke-virtual {p1, v2, v2, v0, v1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v4

    invoke-interface {v3, v4, p2}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 71
    :catch_0
    :try_start_1
    iget-object v3, p0, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    invoke-virtual {p1, v0, v2, v0, v1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v4

    invoke-interface {v3, v4, p2}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v3

    .line 72
    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v4

    invoke-static {v4, v0, v2}, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->makeAbsolute([Lcom/ailiwean/core/zxing/core/ResultPoint;II)V
    :try_end_1
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v3

    .line 79
    :catch_1
    :try_start_2
    iget-object v3, p0, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    invoke-virtual {p1, v2, v1, v0, v1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v4

    invoke-interface {v3, v4, p2}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v3

    .line 80
    invoke-virtual {v3}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v4

    invoke-static {v4, v2, v1}, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->makeAbsolute([Lcom/ailiwean/core/zxing/core/ResultPoint;II)V
    :try_end_2
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_2 .. :try_end_2} :catch_2

    return-object v3

    .line 87
    :catch_2
    :try_start_3
    iget-object v2, p0, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    invoke-virtual {p1, v0, v1, v0, v1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object v3

    invoke-interface {v2, v3, p2}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object v2

    .line 88
    invoke-virtual {v2}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object v3

    invoke-static {v3, v0, v1}, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->makeAbsolute([Lcom/ailiwean/core/zxing/core/ResultPoint;II)V
    :try_end_3
    .catch Lcom/ailiwean/core/zxing/core/NotFoundException; {:try_start_3 .. :try_end_3} :catch_3

    return-object v2

    .line 94
    :catch_3
    div-int/lit8 v2, v0, 0x2

    .line 95
    div-int/lit8 v3, v1, 0x2

    .line 96
    invoke-virtual {p1, v2, v3, v0, v1}, Lcom/ailiwean/core/zxing/core/BinaryBitmap;->crop(IIII)Lcom/ailiwean/core/zxing/core/BinaryBitmap;

    move-result-object p1

    .line 97
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    invoke-interface {v0, p1, p2}, Lcom/ailiwean/core/zxing/core/Reader;->decode(Lcom/ailiwean/core/zxing/core/BinaryBitmap;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    .line 98
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;

    move-result-object p2

    invoke-static {p2, v2, v3}, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->makeAbsolute([Lcom/ailiwean/core/zxing/core/ResultPoint;II)V

    return-object p1
.end method

.method public reset()V
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/multi/ByQuadrantReader;->delegate:Lcom/ailiwean/core/zxing/core/Reader;

    invoke-interface {v0}, Lcom/ailiwean/core/zxing/core/Reader;->reset()V

    return-void
.end method
