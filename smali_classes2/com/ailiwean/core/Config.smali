.class public Lcom/ailiwean/core/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field public static final AUTO_ZOOM:I = 0x2

.field public static GARY_SCALE_PATH:Ljava/lang/String; = null

.field public static final LIGHT_CHANGE:I = 0x1

.field public static final RT_LOCATION:I = 0x3

.field public static final SCAN_RESULT:I

.field public static currentZoom:F

.field public static displayOrientation:I

.field public static isSupportAutoZoom:Z

.field public static isSupportBlackEdge:Z

.field public static scanRect:Lcom/ailiwean/core/zxing/ScanRect;

.field public static scanTypeConfig:Lcom/ailiwean/core/zxing/ScanTypeConfig;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    sget-object v0, Lcom/ailiwean/core/zxing/ScanTypeConfig;->HIGH_FREQUENCY:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    sput-object v0, Lcom/ailiwean/core/Config;->scanTypeConfig:Lcom/ailiwean/core/zxing/ScanTypeConfig;

    .line 70
    const-string v0, "com.ailiwean.module_grayscale.GrayScaleDispatch"

    sput-object v0, Lcom/ailiwean/core/Config;->GARY_SCALE_PATH:Ljava/lang/String;

    const/4 v0, 0x1

    .line 84
    sput-boolean v0, Lcom/ailiwean/core/Config;->isSupportBlackEdge:Z

    .line 87
    sput-boolean v0, Lcom/ailiwean/core/Config;->isSupportAutoZoom:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hasDepencidesScale()Z
    .locals 1

    .line 74
    :try_start_0
    sget-object v0, Lcom/ailiwean/core/Config;->GARY_SCALE_PATH:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public static initConfig()V
    .locals 1

    const/4 v0, 0x0

    .line 44
    sput v0, Lcom/ailiwean/core/Config;->currentZoom:F

    const/4 v0, 0x0

    .line 45
    sput v0, Lcom/ailiwean/core/Config;->displayOrientation:I

    .line 46
    new-instance v0, Lcom/ailiwean/core/zxing/ScanRect;

    invoke-direct {v0}, Lcom/ailiwean/core/zxing/ScanRect;-><init>()V

    sput-object v0, Lcom/ailiwean/core/Config;->scanRect:Lcom/ailiwean/core/zxing/ScanRect;

    return-void
.end method

.method public static is0()Z
    .locals 1

    .line 55
    sget v0, Lcom/ailiwean/core/Config;->displayOrientation:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static is270()Z
    .locals 2

    .line 63
    sget v0, Lcom/ailiwean/core/Config;->displayOrientation:I

    const/16 v1, 0x10e

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static is90()Z
    .locals 2

    .line 59
    sget v0, Lcom/ailiwean/core/Config;->displayOrientation:I

    const/16 v1, 0x5a

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
