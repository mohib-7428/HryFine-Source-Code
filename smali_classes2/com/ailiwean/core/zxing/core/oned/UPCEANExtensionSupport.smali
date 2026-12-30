.class final Lcom/ailiwean/core/zxing/core/oned/UPCEANExtensionSupport;
.super Ljava/lang/Object;
.source "UPCEANExtensionSupport.java"


# static fields
.field private static final EXTENSION_START_PATTERN:[I


# instance fields
.field private final fiveSupport:Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension5Support;

.field private final twoSupport:Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension2Support;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 26
    filled-new-array {v0, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtensionSupport;->EXTENSION_START_PATTERN:[I

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension2Support;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension2Support;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtensionSupport;->twoSupport:Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension2Support;

    .line 29
    new-instance v0, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension5Support;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension5Support;-><init>()V

    iput-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtensionSupport;->fiveSupport:Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension5Support;

    return-void
.end method


# virtual methods
.method decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;I)Lcom/ailiwean/core/zxing/core/Result;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ailiwean/core/zxing/core/NotFoundException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 32
    sget-object v1, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtensionSupport;->EXTENSION_START_PATTERN:[I

    invoke-static {p2, p3, v0, v1}, Lcom/ailiwean/core/zxing/core/oned/UPCEANReader;->findGuardPattern(Lcom/ailiwean/core/zxing/core/common/BitArray;IZ[I)[I

    move-result-object p3

    .line 34
    :try_start_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtensionSupport;->fiveSupport:Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension5Support;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension5Support;->decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;[I)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1
    :try_end_0
    .catch Lcom/ailiwean/core/zxing/core/ReaderException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 36
    :catch_0
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtensionSupport;->twoSupport:Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension2Support;

    invoke-virtual {v0, p1, p2, p3}, Lcom/ailiwean/core/zxing/core/oned/UPCEANExtension2Support;->decodeRow(ILcom/ailiwean/core/zxing/core/common/BitArray;[I)Lcom/ailiwean/core/zxing/core/Result;

    move-result-object p1

    return-object p1
.end method
