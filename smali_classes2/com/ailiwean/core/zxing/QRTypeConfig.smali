.class public Lcom/ailiwean/core/zxing/QRTypeConfig;
.super Ljava/lang/Object;
.source "QRTypeConfig.java"


# static fields
.field public static final ALL_HINT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final CODE_128_HINT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final EAN_13_HINT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final HIGH_FREQUENCY_HINT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final ONE_DIMENSION_HINT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final QR_CODE_HINT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final TWO_DIMENSION_HINT_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ailiwean/core/zxing/core/DecodeHintType;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 15
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->ALL_HINT_MAP:Ljava/util/Map;

    .line 18
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 19
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->AZTEC:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 20
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODABAR:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 21
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_39:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 22
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_93:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_128:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 24
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->DATA_MATRIX:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 25
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_8:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 27
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->ITF:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->MAXICODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->PDF_417:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->QR_CODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_14:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 32
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_EXPANDED:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 33
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_E:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    sget-object v2, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_EAN_EXTENSION:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    sget-object v2, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    const-string v2, "utf-8"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->ONE_DIMENSION_HINT_MAP:Ljava/util/Map;

    .line 50
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 51
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODABAR:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_39:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_93:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_128:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_8:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->ITF:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->PDF_417:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_14:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->RSS_EXPANDED:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_E:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_EAN_EXTENSION:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    sget-object v3, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->TWO_DIMENSION_HINT_MAP:Ljava/util/Map;

    .line 73
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->AZTEC:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->DATA_MATRIX:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->MAXICODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->QR_CODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    sget-object v3, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->QR_CODE_HINT_MAP:Ljava/util/Map;

    .line 87
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->QR_CODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->CODE_128_HINT_MAP:Ljava/util/Map;

    .line 95
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_128:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->EAN_13_HINT_MAP:Ljava/util/Map;

    .line 103
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/ailiwean/core/zxing/QRTypeConfig;->HIGH_FREQUENCY_HINT_MAP:Ljava/util/Map;

    .line 111
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 112
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->QR_CODE:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->UPC_A:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->EAN_13:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    sget-object v3, Lcom/ailiwean/core/zxing/core/BarcodeFormat;->CODE_128:Lcom/ailiwean/core/zxing/core/BarcodeFormat;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    sget-object v3, Lcom/ailiwean/core/zxing/core/DecodeHintType;->POSSIBLE_FORMATS:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->TRY_HARDER:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object v1, Lcom/ailiwean/core/zxing/core/DecodeHintType;->CHARACTER_SET:Lcom/ailiwean/core/zxing/core/DecodeHintType;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
