.class Lcom/ailiwean/module_grayscale/OverDarkScale;
.super Ljava/lang/Object;
.source "OverDarkScale.java"

# interfaces
.implements Lcom/ailiwean/module_grayscale/Dispatch;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispatch([BII)[B
    .locals 7

    .line 16
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    const-wide v2, 0x3fd99999a0000000L    # 0.4000000059604645

    add-double/2addr v0, v2

    const/4 v2, 0x0

    :goto_0
    mul-int v3, p2, p3

    if-ge v2, v3, :cond_0

    .line 18
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    const-wide v5, 0x406fe00000000000L    # 255.0

    mul-double/2addr v3, v5

    double-to-int v3, v3

    int-to-byte v3, v3

    aput-byte v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 8

    .line 24
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 25
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    const-wide v2, 0x3fd99999a0000000L    # 0.4000000059604645

    add-double/2addr v0, v2

    .line 26
    iget p3, p4, Landroid/graphics/Rect;->top:I

    :goto_0
    iget v2, p4, Landroid/graphics/Rect;->bottom:I

    if-ge p3, v2, :cond_1

    .line 27
    iget v2, p4, Landroid/graphics/Rect;->left:I

    :goto_1
    iget v3, p4, Landroid/graphics/Rect;->right:I

    if-ge v2, v3, :cond_0

    mul-int v3, p3, p2

    add-int/2addr v3, v2

    .line 29
    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    const/high16 v5, 0x437f0000    # 255.0f

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    const-wide v6, 0x406fe00000000000L    # 255.0

    mul-double/2addr v4, v6

    double-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method
