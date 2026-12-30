.class Lcom/ailiwean/core/zxing/core/aztec/encoder/HighLevelEncoder$1;
.super Ljava/lang/Object;
.source "HighLevelEncoder.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ailiwean/core/zxing/core/aztec/encoder/HighLevelEncoder;->encode()Lcom/ailiwean/core/zxing/core/common/BitArray;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/ailiwean/core/zxing/core/aztec/encoder/State;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ailiwean/core/zxing/core/aztec/encoder/HighLevelEncoder;


# direct methods
.method constructor <init>(Lcom/ailiwean/core/zxing/core/aztec/encoder/HighLevelEncoder;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/ailiwean/core/zxing/core/aztec/encoder/HighLevelEncoder$1;->this$0:Lcom/ailiwean/core/zxing/core/aztec/encoder/HighLevelEncoder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/ailiwean/core/zxing/core/aztec/encoder/State;Lcom/ailiwean/core/zxing/core/aztec/encoder/State;)I
    .locals 0

    .line 195
    invoke-virtual {p1}, Lcom/ailiwean/core/zxing/core/aztec/encoder/State;->getBitCount()I

    move-result p1

    invoke-virtual {p2}, Lcom/ailiwean/core/zxing/core/aztec/encoder/State;->getBitCount()I

    move-result p2

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 192
    check-cast p1, Lcom/ailiwean/core/zxing/core/aztec/encoder/State;

    check-cast p2, Lcom/ailiwean/core/zxing/core/aztec/encoder/State;

    invoke-virtual {p0, p1, p2}, Lcom/ailiwean/core/zxing/core/aztec/encoder/HighLevelEncoder$1;->compare(Lcom/ailiwean/core/zxing/core/aztec/encoder/State;Lcom/ailiwean/core/zxing/core/aztec/encoder/State;)I

    move-result p1

    return p1
.end method
