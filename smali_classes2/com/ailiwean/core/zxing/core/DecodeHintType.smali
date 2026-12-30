.class public final enum Lcom/ailiwean/core/zxing/core/DecodeHintType;
.super Ljava/lang/Enum;
.source "DecodeHintType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum ALLOWED_EAN_EXTENSIONS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum ALLOWED_LENGTHS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum ASSUME_CODE_39_CHECK_DIGIT:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum ASSUME_GS1:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum NEED_RESULT_POINT_CALLBACK:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum OTHER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum PURE_BARCODE:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum RETURN_CODABAR_START_END:Lcom/ailiwean/core/zxing/core/DecodeHintType;

.field public static final enum TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;


# instance fields
.field private final valueType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 35
    new-instance v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/4 v1, 0x0

    const-class v2, Ljava/lang/Object;

    const-string v3, "OTHER"

    invoke-direct {v0, v3, v1, v2}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->OTHER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 41
    new-instance v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/4 v2, 0x1

    const-class v3, Ljava/lang/Void;

    const-string v4, "PURE_BARCODE"

    invoke-direct {v1, v4, v2, v3}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->PURE_BARCODE:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 47
    new-instance v2, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/4 v3, 0x2

    const-class v4, Ljava/util/List;

    const-string v5, "POSSIBLE_FORMATS"

    invoke-direct {v2, v5, v3, v4}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v2, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 53
    new-instance v3, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/4 v4, 0x3

    const-class v5, Ljava/lang/Void;

    const-string v6, "TRY_HARDER"

    invoke-direct {v3, v6, v4, v5}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v3, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 58
    new-instance v4, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/4 v5, 0x4

    const-class v6, Ljava/lang/String;

    const-string v7, "CHARACTER_SET"

    invoke-direct {v4, v7, v5, v6}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v4, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 63
    new-instance v5, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const-string v6, "ALLOWED_LENGTHS"

    const/4 v7, 0x5

    const-class v8, [I

    invoke-direct {v5, v6, v7, v8}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v5, Lcom/ailiwean/core/zxing/core/DecodeHintType;->ALLOWED_LENGTHS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 69
    new-instance v6, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/4 v7, 0x6

    const-class v9, Ljava/lang/Void;

    const-string v10, "ASSUME_CODE_39_CHECK_DIGIT"

    invoke-direct {v6, v10, v7, v9}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v6, Lcom/ailiwean/core/zxing/core/DecodeHintType;->ASSUME_CODE_39_CHECK_DIGIT:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 76
    new-instance v7, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/4 v9, 0x7

    const-class v10, Ljava/lang/Void;

    const-string v11, "ASSUME_GS1"

    invoke-direct {v7, v11, v9, v10}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v7, Lcom/ailiwean/core/zxing/core/DecodeHintType;->ASSUME_GS1:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 83
    new-instance v9, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/16 v10, 0x8

    const-class v11, Ljava/lang/Void;

    const-string v12, "RETURN_CODABAR_START_END"

    invoke-direct {v9, v12, v10, v11}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v9, Lcom/ailiwean/core/zxing/core/DecodeHintType;->RETURN_CODABAR_START_END:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 89
    new-instance v10, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const/16 v11, 0x9

    const-class v12, Lcom/ailiwean/core/zxing/core/ResultPointCallback;

    const-string v13, "NEED_RESULT_POINT_CALLBACK"

    invoke-direct {v10, v13, v11, v12}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v10, Lcom/ailiwean/core/zxing/core/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    .line 99
    new-instance v11, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const-string v12, "ALLOWED_EAN_EXTENSIONS"

    const/16 v13, 0xa

    invoke-direct {v11, v12, v13, v8}, Lcom/ailiwean/core/zxing/core/DecodeHintType;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    sput-object v11, Lcom/ailiwean/core/zxing/core/DecodeHintType;->ALLOWED_EAN_EXTENSIONS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    .line 30
    filled-new-array/range {v0 .. v10}, [Lcom/ailiwean/core/zxing/core/DecodeHintType;

    move-result-object v0

    sput-object v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->$VALUES:[Lcom/ailiwean/core/zxing/core/DecodeHintType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 114
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 115
    iput-object p3, p0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->valueType:Ljava/lang/Class;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/ailiwean/core/zxing/core/DecodeHintType;
    .locals 1

    .line 30
    const-class v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    return-object p0
.end method

.method public static values()[Lcom/ailiwean/core/zxing/core/DecodeHintType;
    .locals 1

    .line 30
    sget-object v0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->$VALUES:[Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-virtual {v0}, [Lcom/ailiwean/core/zxing/core/DecodeHintType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/ailiwean/core/zxing/core/DecodeHintType;

    return-object v0
.end method


# virtual methods
.method public getValueType()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lcom/ailiwean/core/zxing/core/DecodeHintType;->valueType:Ljava/lang/Class;

    return-object v0
.end method
