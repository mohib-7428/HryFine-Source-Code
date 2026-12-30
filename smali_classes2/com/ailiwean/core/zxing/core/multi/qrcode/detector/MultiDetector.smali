.class public final Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiDetector;
.super Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector;
.source "MultiDetector.java"


# static fields
.field private static final EMPTY_DETECTOR_RESULTS:[Lcom/ailiwean/core/zxing/core/common/DetectorResult;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 41
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    sput-object v0, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiDetector;->EMPTY_DETECTOR_RESULTS:[Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    return-void
.end method

.method public constructor <init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/Detector;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;)V

    return-void
.end method


# virtual methods
.method public detectMulti(Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/common/DetectorResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)[",
            "Lcom/ailiwean/core/zxing/core/common/DetectorResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiDetector;->getImage()Lcom/ailiwean/core/zxing/core/common/BitMatrix;

    move-result-object v0

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 49
    :cond_0
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 50
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ailiwean/core/zxing/core/ResultPointCallback;

    .line 51
    :goto_0
    new-instance v2, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;

    invoke-direct {v2, v0, v1}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;-><init>(Lcom/ailiwean/core/zxing/core/common/BitMatrix;Lcom/ailiwean/core/zxing/core/ResultPointCallback;)V

    .line 52
    invoke-virtual {v2, p1}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiFinderPatternFinder;->findMulti(Ljava/util/Map;)[Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;

    move-result-object p1

    .line 54
    array-length v0, p1

    if-eqz v0, :cond_3

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 59
    array-length v1, p1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 61
    :try_start_0
    invoke-virtual {p0, v3}, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiDetector;->processFinderPatternInfo(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternInfo;)Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 66
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 67
    sget-object p1, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiDetector;->EMPTY_DETECTOR_RESULTS:[Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    return-object p1

    .line 69
    :cond_2
    sget-object p1, Lcom/ailiwean/core/zxing/core/multi/qrcode/detector/MultiDetector;->EMPTY_DETECTOR_RESULTS:[Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ailiwean/core/zxing/core/common/DetectorResult;

    return-object p1

    .line 55
    :cond_3
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method
