.class final Lcom/ailiwean/core/zxing/core/multi/qrcode/QRCodeMultiReader$SAComparator;
.super Ljava/lang/Object;
.source "QRCodeMultiReader.java"

# interfaces
.implements Ljava/util/Comparator;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ailiwean/core/zxing/core/multi/qrcode/QRCodeMultiReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SAComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/ailiwean/core/zxing/core/Result;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ailiwean/core/zxing/core/multi/qrcode/QRCodeMultiReader$1;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/multi/qrcode/QRCodeMultiReader$SAComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/ailiwean/core/zxing/core/Result;Lcom/ailiwean/core/zxing/core/Result;)I
    .locals 1

    .line 144
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/Result;->getResultMetadata()Ljava/util/Map;

    move-result-object p1

    sget-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 145
    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/Result;->getResultMetadata()Ljava/util/Map;

    move-result-object p2

    sget-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 146
    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 141
    check-cast p1, Lcom/ailiwean/core/zxing/core/Result;

    check-cast p2, Lcom/ailiwean/core/zxing/core/Result;

    invoke-virtual {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/multi/qrcode/QRCodeMultiReader$SAComparator;->compare(Lcom/ailiwean/core/zxing/core/Result;Lcom/ailiwean/core/zxing/core/Result;)I

    move-result p1

    return p1
.end method
