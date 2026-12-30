.class public abstract Lcom/ailiwean/core/zxing/core/Binarizer;
.super Ljava/lang/Object;
.source "Binarizer.java"


# instance fields
.field private final source:Lcom/ailiwean/core/zxing/core/LuminanceSource;


# direct methods
.method protected constructor <init>(Lcom/ailiwean/core/zxing/core/LuminanceSource;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/Binarizer;->source:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    return-void
.end method


# virtual methods
.method public abstract createBinarizer(Lcom/ailiwean/core/zxing/core/LuminanceSource;)Lcom/ailiwean/core/zxing/core/Binarizer;
.end method

.method public abstract getBlackMatrix()Lcom/ailiwean/core/zxing/core/common/BitMatrix;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation
.end method

.method public abstract getBlackRow(ILcom/ailiwean/core/zxing/core/common/BitArray;)Lcom/ailiwean/core/zxing/core/common/BitArray;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation
.end method

.method public final getHeight()I
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/Binarizer;->source:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getHeight()I

    move-result v0

    return v0
.end method

.method public final getLuminanceSource()Lcom/ailiwean/core/zxing/core/LuminanceSource;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/Binarizer;->source:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    return-object v0
.end method

.method public final getWidth()I
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/Binarizer;->source:Lcom/ailiwean/core/zxing/core/LuminanceSource;

    invoke-virtual {v0}, Lcom/ailiwean/core/zxing/core/LuminanceSource;->getWidth()I

    move-result v0

    return v0
.end method
