.class public final enum Lcom/ailiwean/core/zxing/core/EncodeHintType;
.super Ljava/lang/Enum;
.source "EncodeHintType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ailiwean/core/zxing/core/EncodeHintType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum AZTEC_LAYERS:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum CHARACTER_SET:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum DATA_MATRIX_SHAPE:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum ERROR_CORRECTION:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum GS1_FORMAT:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum MARGIN:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum MAX_SIZE:Lcom/ailiwean/core/zxing/core/EncodeHintType;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final enum MIN_SIZE:Lcom/ailiwean/core/zxing/core/EncodeHintType;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final enum PDF417_COMPACT:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum PDF417_COMPACTION:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum PDF417_DIMENSIONS:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum QR_MASK_PATTERN:Lcom/ailiwean/core/zxing/core/EncodeHintType;

.field public static final enum QR_VERSION:Lcom/ailiwean/core/zxing/core/EncodeHintType;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 42
    new-instance v0, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v1, "ERROR_CORRECTION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ailiwean/core/zxing/core/EncodeHintType;->ERROR_CORRECTION:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 47
    new-instance v1, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v2, "CHARACTER_SET"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/ailiwean/core/zxing/core/EncodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 52
    new-instance v2, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v3, "DATA_MATRIX_SHAPE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/ailiwean/core/zxing/core/EncodeHintType;->DATA_MATRIX_SHAPE:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 60
    new-instance v3, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v4, "MIN_SIZE"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/ailiwean/core/zxing/core/EncodeHintType;->MIN_SIZE:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 68
    new-instance v4, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v5, "MAX_SIZE"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/ailiwean/core/zxing/core/EncodeHintType;->MAX_SIZE:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 76
    new-instance v5, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v6, "MARGIN"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/ailiwean/core/zxing/core/EncodeHintType;->MARGIN:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 82
    new-instance v6, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v7, "PDF417_COMPACT"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/ailiwean/core/zxing/core/EncodeHintType;->PDF417_COMPACT:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 89
    new-instance v7, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v8, "PDF417_COMPACTION"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/ailiwean/core/zxing/core/EncodeHintType;->PDF417_COMPACTION:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 95
    new-instance v8, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v9, "PDF417_DIMENSIONS"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/ailiwean/core/zxing/core/EncodeHintType;->PDF417_DIMENSIONS:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 104
    new-instance v9, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v10, "AZTEC_LAYERS"

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/ailiwean/core/zxing/core/EncodeHintType;->AZTEC_LAYERS:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 110
    new-instance v10, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v11, "QR_VERSION"

    const/16 v12, 0xa

    invoke-direct {v10, v11, v12}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/ailiwean/core/zxing/core/EncodeHintType;->QR_VERSION:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 118
    new-instance v11, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v12, "QR_MASK_PATTERN"

    const/16 v13, 0xb

    invoke-direct {v11, v12, v13}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/ailiwean/core/zxing/core/EncodeHintType;->QR_MASK_PATTERN:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 124
    new-instance v12, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    const-string v13, "GS1_FORMAT"

    const/16 v14, 0xc

    invoke-direct {v12, v13, v14}, Lcom/ailiwean/core/zxing/core/EncodeHintType;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/ailiwean/core/zxing/core/EncodeHintType;->GS1_FORMAT:Lcom/ailiwean/core/zxing/core/EncodeHintType;

    .line 31
    filled-new-array/range {v0 .. v12}, [Lcom/ailiwean/core/zxing/core/EncodeHintType;

    move-result-object v0

    sput-object v0, Lcom/ailiwean/core/zxing/core/EncodeHintType;->$VALUES:[Lcom/ailiwean/core/zxing/core/EncodeHintType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ailiwean/core/zxing/core/EncodeHintType;
    .locals 1

    .line 31
    const-class v0, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ailiwean/core/zxing/core/EncodeHintType;

    return-object p0
.end method

.method public static values()[Lcom/ailiwean/core/zxing/core/EncodeHintType;
    .locals 1

    .line 31
    sget-object v0, Lcom/ailiwean/core/zxing/core/EncodeHintType;->$VALUES:[Lcom/ailiwean/core/zxing/core/EncodeHintType;

    invoke-virtual {v0}, [Lcom/ailiwean/core/zxing/core/EncodeHintType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ailiwean/core/zxing/core/EncodeHintType;

    return-object v0
.end method
