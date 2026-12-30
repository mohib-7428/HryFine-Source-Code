.class Lcom/ailiwean/module_grayscale/RevGrayScale;
.super Ljava/lang/Object;
.source "RevGrayScale.java"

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
    .locals 2

    const/4 v0, 0x0

    :goto_0
    mul-int v1, p2, p3

    if-ge v0, v1, :cond_0

    .line 16
    aget-byte v1, p1, v0

    rsub-int v1, v1, 0xff

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public dispatch([BIILandroid/graphics/Rect;)[B
    .locals 3

    .line 22
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    .line 23
    iget p3, p4, Landroid/graphics/Rect;->top:I

    :goto_0
    iget v0, p4, Landroid/graphics/Rect;->bottom:I

    if-ge p3, v0, :cond_1

    .line 24
    iget v0, p4, Landroid/graphics/Rect;->left:I

    :goto_1
    iget v1, p4, Landroid/graphics/Rect;->right:I

    if-ge v0, v1, :cond_0

    mul-int v1, p3, p2

    add-int/2addr v1, v0

    .line 26
    aget-byte v2, p1, v1

    rsub-int v2, v2, 0xff

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method
