.class final Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;
.super Ljava/lang/Object;
.source "FinderPatternFinder2.java"

# interfaces
.implements Ljava/util/Comparator;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EstimatedModuleComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 761
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$1;)V
    .locals 0

    .line 761
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)I
    .locals 0

    .line 764
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result p1

    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 761
    check-cast p1, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    check-cast p2, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;

    invoke-virtual {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPatternFinder2$EstimatedModuleComparator;->compare(Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;Lcom/ailiwean/core/zxing/core/qrcode/detector/FinderPattern;)I

    move-result p1

    return p1
.end method
