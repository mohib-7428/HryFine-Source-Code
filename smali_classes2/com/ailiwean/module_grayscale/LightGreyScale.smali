.class Lcom/ailiwean/module_grayscale/LightGreyScale;
.super Ljava/lang/Object;
.source "LightGreyScale.java"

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
    .locals 4

    .line 16
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4014000000000000L    # 5.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    add-double/2addr v0, v2

    double-to-int v0, v0

    int-to-short v0, v0

    const/4 v1, 0x0

    :goto_0
    mul-int v2, p2, p3

    if-ge v1, v2, :cond_0

    .line 18
    aget-byte v2, p1, v1

    mul-int/2addr v2, v0

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 4

    .line 25
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 26
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    add-double/2addr v0, v2

    double-to-int p3, v0

    int-to-short p3, p3

    .line 27
    iget v0, p4, Landroid/graphics/Rect;->top:I

    :goto_0
    iget v1, p4, Landroid/graphics/Rect;->bottom:I

    if-ge v0, v1, :cond_1

    .line 28
    iget v1, p4, Landroid/graphics/Rect;->left:I

    :goto_1
    iget v2, p4, Landroid/graphics/Rect;->right:I

    if-ge v1, v2, :cond_0

    mul-int v2, v0, p2

    add-int/2addr v2, v1

    .line 30
    aget-byte v3, p1, v2

    mul-int/2addr v3, p3

    int-to-byte v3, v3

    aput-byte v3, p1, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method
