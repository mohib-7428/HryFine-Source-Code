.class public final Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;
.super Ljava/lang/Object;
.source "FinderPatternInfo.java"


# instance fields
.field private final bottomLeft:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

.field private final topLeft:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

.field private final topRight:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;


# direct methods
.method public constructor <init>([Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->bottomLeft:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    const/4 v0, 0x1

    .line 34
    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->topLeft:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    const/4 v0, 0x2

    .line 35
    aget-object p1, p1, v0

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->topRight:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    return-void
.end method


# virtual methods
.method public getBottomLeft()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->bottomLeft:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    return-object v0
.end method

.method public getTopLeft()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->topLeft:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    return-object v0
.end method

.method public getTopRight()Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;->topRight:Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    return-object v0
.end method
