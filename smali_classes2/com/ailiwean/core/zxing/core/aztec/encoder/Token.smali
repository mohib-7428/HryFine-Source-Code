.class abstract Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;
.super Ljava/lang/Object;
.source "Token.java"


# static fields
.field static final EMPTY:Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;


# instance fields
.field private final previous:Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 24
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/encoder/SimpleToken;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/ailiwean/core/zxing/core/aztec/encoder/SimpleToken;-><init>(Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;II)V

    sput-object v0, Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;->EMPTY:Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;

    return-void
.end method

.method constructor <init>(Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;->previous:Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;

    return-void
.end method


# virtual methods
.method final add(II)Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;
    .locals 1

    .line 37
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/encoder/SimpleToken;

    invoke-direct {v0, p0, p1, p2}, Lcom/ailiwean/core/zxing/core/aztec/encoder/SimpleToken;-><init>(Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;II)V

    return-object v0
.end method

.method final addBinaryShift(II)Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;
    .locals 1

    .line 42
    new-instance v0, Lcom/ailiwean/core/zxing/core/aztec/encoder/BinaryShiftToken;

    invoke-direct {v0, p0, p1, p2}, Lcom/ailiwean/core/zxing/core/aztec/encoder/BinaryShiftToken;-><init>(Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;II)V

    return-object v0
.end method

.method abstract appendTo(Lcom/ailiwean/core/zxing/core/common/BitArray;[B)V
.end method

.method final getPrevious()Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;->previous:Lcom/ailiwean/core/zxing/core/aztec/encoder/Token;

    return-object v0
.end method
