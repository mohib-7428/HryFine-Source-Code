.class public final Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;
.super Ljava/lang/Object;
.source "FinderPattern.java"


# instance fields
.field private final resultPoints:[Lcom/ailiwean/core/zxing/core/ResultPoint;

.field private final startEnd:[I

.field private final value:I


# direct methods
.method public constructor <init>(I[IIII)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput p1, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->value:I

    .line 33
    iput-object p2, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->startEnd:[I

    const/4 p1, 0x2

    .line 34
    new-array p1, p1, [Lcom/ailiwean/core/zxing/core/ResultPoint;

    new-instance p2, Lcom/ailiwean/core/zxing/core/ResultPoint;

    int-to-float p3, p3

    int-to-float p5, p5

    invoke-direct {p2, p3, p5}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    const/4 p3, 0x0

    aput-object p2, p1, p3

    new-instance p2, Lcom/ailiwean/core/zxing/core/ResultPoint;

    int-to-float p3, p4

    invoke-direct {p2, p3, p5}, Lcom/ailiwean/core/zxing/core/ResultPoint;-><init>(FF)V

    const/4 p3, 0x1

    aput-object p2, p1, p3

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->resultPoints:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 54
    instance-of v0, p1, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 57
    :cond_0
    check-cast p1, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;

    .line 58
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->value:I

    iget p1, p1, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->value:I

    if-ne v0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getResultPoints()[Lcom/ailiwean/core/zxing/core/ResultPoint;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->resultPoints:[Lcom/ailiwean/core/zxing/core/ResultPoint;

    return-object v0
.end method

.method public getStartEnd()[I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->startEnd:[I

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->value:I

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;->value:I

    return v0
.end method
