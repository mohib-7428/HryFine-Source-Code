.class public final Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;
.super Lcom/ailiwean/core/zxing/core/oned/OneDReader;
.source "MultiFormatOneDReader.java"


# static fields
.field private static final EMPTY_ONED_ARRAY:[Lcom/ailiwean/core/zxing/core/oned/OneDReader;


# instance fields
.field private final readers:[Lcom/ailiwean/core/zxing/core/oned/OneDReader;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 40
    new-array v0, v0, [Lcom/ailiwean/core/zxing/core/oned/OneDReader;

    sput-object v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;->EMPTY_ONED_ARRAY:[Lcom/ailiwean/core/zxing/core/oned/OneDReader;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Lcom/ailiwean/core/zxing/core/oned/OneDReader;-><init>()V

    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 46
    :cond_0
    sget-object v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 47
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    :goto_0
    if-eqz p1, :cond_1

    .line 48
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->ASSUME_CODE_39_CHECK_DIGIT:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 49
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 50
    :goto_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_9

    .line 52
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 53
    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_8:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 54
    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_E:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    .line 55
    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 56
    :cond_2
    new-instance v3, Lcom/ailiwean/core/zxing/core/oned/MultiFormatUPCEANReader;

    invoke-direct {v3, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatUPCEANReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 58
    :cond_3
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_39:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 59
    new-instance v3, Lcom/ailiwean/core/zxing/core/oned/Code39Reader;

    invoke-direct {v3, v1}, Lcom/ailiwean/core/zxing/core/oned/Code39Reader;-><init>(Z)V

    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 61
    :cond_4
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_93:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 62
    new-instance v1, Lcom/ailiwean/core/zxing/core/oned/Code93Reader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/oned/Code93Reader;-><init>()V

    invoke-interface {v2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 64
    :cond_5
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_128:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 65
    new-instance v1, Lcom/ailiwean/core/zxing/core/oned/Code128Reader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/oned/Code128Reader;-><init>()V

    invoke-interface {v2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 67
    :cond_6
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->ITF:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 68
    new-instance v1, Lcom/ailiwean/core/zxing/core/oned/ITFReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/oned/ITFReader;-><init>()V

    invoke-interface {v2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_7
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODABAR:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 71
    new-instance v1, Lcom/ailiwean/core/zxing/core/oned/CodaBarReader;

    invoke-direct {v1}, Lcom/ailiwean/core/zxing/core/oned/CodaBarReader;-><init>()V

    invoke-interface {v2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 73
    :cond_8
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_14:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 76
    sget-object v1, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_EXPANDED:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 77
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/RSSExpandedReader;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/RSSExpandedReader;-><init>()V

    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 80
    :cond_9
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 81
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatUPCEANReader;

    invoke-direct {v0, p1}, Lcom/ailiwean/core/zxing/core/oned/MultiFormatUPCEANReader;-><init>(Ljava/util/Map;)V

    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 82
    new-instance p1, Lcom/ailiwean/core/zxing/core/oned/Code39Reader;

    invoke-direct {p1}, Lcom/ailiwean/core/zxing/core/oned/Code39Reader;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 83
    new-instance p1, Lcom/ailiwean/core/zxing/core/oned/CodaBarReader;

    invoke-direct {p1}, Lcom/ailiwean/core/zxing/core/oned/CodaBarReader;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 84
    new-instance p1, Lcom/ailiwean/core/zxing/core/oned/Code93Reader;

    invoke-direct {p1}, Lcom/ailiwean/core/zxing/core/oned/Code93Reader;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 85
    new-instance p1, Lcom/ailiwean/core/zxing/core/oned/Code128Reader;

    invoke-direct {p1}, Lcom/ailiwean/core/zxing/core/oned/Code128Reader;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 86
    new-instance p1, Lcom/ailiwean/core/zxing/core/oned/ITFReader;

    invoke-direct {p1}, Lcom/ailiwean/core/zxing/core/oned/ITFReader;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 88
    new-instance p1, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/RSSExpandedReader;

    invoke-direct {p1}, Lcom/ailiwean/core/zxing/core/oned/rss/expanded/RSSExpandedReader;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 90
    :cond_a
    sget-object p1, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;->EMPTY_ONED_ARRAY:[Lcom/ailiwean/core/zxing/core/oned/OneDReader;

    invoke-interface {v2, p1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/ailiwean/core/zxing/core/oned/OneDReader;

    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;->readers:[Lcom/ailiwean/core/zxing/core/oned/OneDReader;

    return-void
.end method


# virtual methods
.method public decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/ailiwean/core/zxing/core/common/BitArray;",
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "*>;)",
            "Lcom/ailiwean/core/zxing/core/Result;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;->readers:[Lcom/ailiwean/core/zxing/core/oned/OneDReader;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 99
    :try_start_0
    invoke-virtual {v3, p1, p2, p3}, Lcom/ailiwean/core/zxing/core/oned/OneDReader;->decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;Ljava/util/Map;)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 105
    :cond_0
    invoke-static {}, Lcom/ailiwean/core/zxing/core/NotFoundException;->getNotFoundInstance()Lcom/ailiwean/core/zxing/core/NotFoundException;

    move-result-object p1

    throw p1
.end method

.method public reset()V
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/MultiFormatOneDReader;->readers:[Lcom/ailiwean/core/zxing/core/oned/OneDReader;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 111
    invoke-interface {v3}, Lcom/ailiwean/core/zxing/core/Reader;->reset()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
