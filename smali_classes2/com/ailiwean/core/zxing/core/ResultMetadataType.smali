.class public final enum Lcom/ailiwean/core/zxing/core/ResultMetadataType;
.super Ljava/lang/Enum;
.source "ResultMetadataType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ailiwean/core/zxing/core/ResultMetadataType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum BYTE_SEGMENTS:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum ERROR_CORRECTION_LEVEL:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum ISSUE_NUMBER:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum ORIENTATION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum OTHER:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum PDF417_EXTRA_METADATA:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum POSSIBLE_COUNTRY:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum STRUCTURED_APPEND_PARITY:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum STRUCTURED_APPEND_SEQUENCE:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum SUGGESTED_PRICE:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

.field public static final enum UPC_EAN_EXTENSION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 31
    new-instance v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v1, "OTHER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->OTHER:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 40
    new-instance v1, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v2, "ORIENTATION"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ORIENTATION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 51
    new-instance v2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v3, "BYTE_SEGMENTS"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->BYTE_SEGMENTS:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 57
    new-instance v3, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v4, "ERROR_CORRECTION_LEVEL"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 62
    new-instance v4, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v5, "ISSUE_NUMBER"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->ISSUE_NUMBER:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 68
    new-instance v5, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v6, "SUGGESTED_PRICE"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->SUGGESTED_PRICE:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 74
    new-instance v6, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v7, "POSSIBLE_COUNTRY"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->POSSIBLE_COUNTRY:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 79
    new-instance v7, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v8, "UPC_EAN_EXTENSION"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->UPC_EAN_EXTENSION:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 84
    new-instance v8, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v9, "PDF417_EXTRA_METADATA"

    const/16 v10, 0x8

    invoke-direct {v8, v9, v10}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v8, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->PDF417_EXTRA_METADATA:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 90
    new-instance v9, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v10, "STRUCTURED_APPEND_SEQUENCE"

    const/16 v11, 0x9

    invoke-direct {v9, v10, v11}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 96
    new-instance v10, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    const-string v11, "STRUCTURED_APPEND_PARITY"

    const/16 v12, 0xa

    invoke-direct {v10, v11, v12}, Lcom/ailiwean/core/zxing/core/ResultMetadataType;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->STRUCTURED_APPEND_PARITY:Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    .line 26
    filled-new-array/range {v0 .. v10}, [Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    move-result-object v0

    sput-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->$VALUES:[Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ailiwean/core/zxing/core/ResultMetadataType;
    .locals 1

    .line 26
    const-class v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    return-object p0
.end method

.method public static values()[Lcom/ailiwean/core/zxing/core/ResultMetadataType;
    .locals 1

    .line 26
    sget-object v0, Lcom/ailiwean/core/zxing/core/ResultMetadataType;->$VALUES:[Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    invoke-virtual {v0}, [Lcom/ailiwean/core/zxing/core/ResultMetadataType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ailiwean/core/zxing/core/ResultMetadataType;

    return-object v0
.end method
