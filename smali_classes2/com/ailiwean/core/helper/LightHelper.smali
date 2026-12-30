.class public Lcom/ailiwean/core/helper/LightHelper;
.super Ljava/lang/Object;
.source "LightHelper.java"


# static fields
.field static lastAvDark:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAvDark([BII)I
    .locals 5

    .line 22
    array-length p1, p0

    if-nez p1, :cond_0

    .line 23
    sget p0, Lcom/ailiwean/core/helper/LightHelper;->lastAvDark:I

    return p0

    :cond_0
    const-wide/16 p1, 0x0

    const/4 v0, 0x0

    move v2, v0

    move-wide v0, p1

    .line 28
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 29
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    add-long/2addr p1, v3

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x14

    goto :goto_0

    .line 32
    :cond_1
    div-long/2addr p1, v0

    long-to-int p0, p1

    sput p0, Lcom/ailiwean/core/helper/LightHelper;->lastAvDark:I

    return p0
.end method

.method public static openLight(Landroid/hardware/Camera;Z)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 42
    :cond_0
    invoke-virtual {p0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    if-eqz p1, :cond_1

    .line 44
    const-string p1, "torch"

    invoke-virtual {v0, p1}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    goto :goto_0

    .line 45
    :cond_1
    const-string p1, "off"

    invoke-virtual {v0, p1}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    .line 46
    :goto_0
    invoke-virtual {p0, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    return-void
.end method
