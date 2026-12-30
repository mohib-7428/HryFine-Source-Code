.class final Lcom/ailiwean/core/zxing/core/oned/rss/Pair;
.super Lcom/ailiwean/core/zxing/core/oned/rss/DataCharacter;
.source "Pair.java"


# instance fields
.field private count:I

.field private final finderPattern:Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;


# direct methods
.method constructor <init>(IILcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/oned/rss/DataCharacter;-><init>(II)V

    .line 27
    iput-object p3, p0, Lcom/ailiwean/core/zxing/core/oned/rss/Pair;->finderPattern:Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;

    return-void
.end method


# virtual methods
.method getCount()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/Pair;->count:I

    return v0
.end method

.method getFinderPattern()Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/Pair;->finderPattern:Lcom/ailiwean/core/zxing/core/oned/rss/FinderPattern;

    return-object v0
.end method

.method incrementCount()V
    .locals 1

    .line 39
    iget v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/Pair;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ailiwean/core/zxing/core/oned/rss/Pair;->count:I

    return-void
.end method
