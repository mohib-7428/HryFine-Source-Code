.class public Lme/panpf/sketch/decode/ResizeCalculator;
.super Ljava/lang/Object;
.source "ResizeCalculator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/decode/ResizeCalculator$Mapping;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "ResizeCalculator"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static scaleTargetSize(IIII)[I
    .locals 2

    if-gt p2, p0, :cond_0

    if-le p3, p1, :cond_2

    :cond_0
    sub-int v0, p2, p0

    .line 87
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    sub-int v1, p3, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v0, v1, :cond_1

    int-to-float p1, p2

    int-to-float p0, p0

    div-float/2addr p1, p0

    goto :goto_0

    :cond_1
    int-to-float p0, p3

    int-to-float p1, p1

    div-float p1, p0, p1

    :goto_0
    int-to-float p0, p2

    div-float/2addr p0, p1

    .line 89
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-float p0, p3

    div-float/2addr p0, p1

    .line 90
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 93
    :cond_2
    filled-new-array {p2, p3}, [I

    move-result-object p0

    return-object p0
.end method

.method public static srcMappingCenterRect(IIII)Landroid/graphics/Rect;
    .locals 3

    int-to-float v0, p0

    int-to-float p2, p2

    div-float/2addr v0, p2

    int-to-float v1, p1

    int-to-float p3, p3

    div-float/2addr v1, p3

    cmpg-float v2, v0, v1

    if-gez v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-float/2addr p2, v0

    float-to-int p2, p2

    mul-float/2addr p3, v0

    float-to-int p3, p3

    sub-int/2addr p0, p2

    .line 48
    div-int/lit8 p0, p0, 0x2

    sub-int/2addr p1, p3

    .line 49
    div-int/lit8 p1, p1, 0x2

    .line 50
    new-instance v0, Landroid/graphics/Rect;

    add-int/2addr p2, p0

    add-int/2addr p3, p1

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static srcMappingEndRect(IIII)Landroid/graphics/Rect;
    .locals 3

    int-to-float v0, p0

    int-to-float p2, p2

    div-float/2addr v0, p2

    int-to-float v1, p1

    int-to-float p3, p3

    div-float/2addr v1, p3

    cmpg-float v2, v0, v1

    if-gez v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-float/2addr p2, v0

    float-to-int p2, p2

    mul-float/2addr p3, v0

    float-to-int p3, p3

    sub-int/2addr p0, p2

    sub-int/2addr p1, p3

    .line 69
    new-instance v0, Landroid/graphics/Rect;

    add-int/2addr p2, p0

    add-int/2addr p3, p1

    invoke-direct {v0, p0, p1, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static srcMappingStartRect(IIII)Landroid/graphics/Rect;
    .locals 1

    int-to-float p0, p0

    int-to-float p2, p2

    div-float/2addr p0, p2

    int-to-float p1, p1

    int-to-float p3, p3

    div-float/2addr p1, p3

    cmpg-float v0, p0, p1

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    move p0, p1

    :goto_0
    mul-float/2addr p2, p0

    float-to-int p1, p2

    mul-float/2addr p3, p0

    float-to-int p0, p3

    .line 39
    new-instance p2, Landroid/graphics/Rect;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p3, p1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p2
.end method

.method public static srcMatrixRect(IIII)Landroid/graphics/Rect;
    .locals 3

    const/4 v0, 0x0

    if-le p0, p2, :cond_0

    if-le p1, p3, :cond_0

    .line 74
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v0, v0, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    :cond_0
    sub-int v1, p2, p0

    sub-int v2, p3, p1

    if-le v1, v2, :cond_1

    int-to-float p1, p2

    int-to-float p0, p0

    div-float/2addr p1, p0

    goto :goto_0

    :cond_1
    int-to-float p0, p3

    int-to-float p1, p1

    div-float p1, p0, p1

    :goto_0
    int-to-float p0, p2

    div-float/2addr p0, p1

    float-to-int p0, p0

    int-to-float p2, p3

    div-float/2addr p2, p1

    float-to-int p1, p2

    .line 81
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2, v0, v0, p0, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p2
.end method


# virtual methods
.method public calculator(IIIILandroid/widget/ImageView$ScaleType;Z)Lme/panpf/sketch/decode/ResizeCalculator$Mapping;
    .locals 3

    const/4 v0, 0x0

    if-ne p1, p3, :cond_0

    if-ne p2, p4, :cond_0

    .line 116
    new-instance p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;

    invoke-direct {p3}, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;-><init>()V

    .line 117
    iput p1, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    .line 118
    iput p2, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    .line 119
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4, v0, v0, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p4, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    .line 120
    iget-object p1, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    iput-object p1, p3, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->destRect:Landroid/graphics/Rect;

    return-object p3

    :cond_0
    if-nez p5, :cond_1

    .line 125
    sget-object p5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :cond_1
    if-eqz p6, :cond_2

    goto :goto_0

    .line 134
    :cond_2
    invoke-static {p1, p2, p3, p4}, Lme/panpf/sketch/decode/ResizeCalculator;->scaleTargetSize(IIII)[I

    move-result-object p3

    .line 135
    aget p4, p3, v0

    const/4 p6, 0x1

    .line 136
    aget p3, p3, p6

    move v2, p4

    move p4, p3

    move p3, v2

    .line 139
    :goto_0
    new-instance p6, Landroid/graphics/Rect;

    invoke-direct {p6, v0, v0, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 140
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    if-eq p5, v1, :cond_9

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    if-eq p5, v1, :cond_9

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    if-ne p5, v1, :cond_3

    goto :goto_1

    .line 142
    :cond_3
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    if-ne p5, v1, :cond_4

    .line 143
    invoke-static {p1, p2, p3, p4}, Lme/panpf/sketch/decode/ResizeCalculator;->srcMappingStartRect(IIII)Landroid/graphics/Rect;

    move-result-object p1

    goto :goto_2

    .line 144
    :cond_4
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    if-ne p5, v1, :cond_5

    .line 145
    invoke-static {p1, p2, p3, p4}, Lme/panpf/sketch/decode/ResizeCalculator;->srcMappingCenterRect(IIII)Landroid/graphics/Rect;

    move-result-object p1

    goto :goto_2

    .line 146
    :cond_5
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;

    if-ne p5, v1, :cond_6

    .line 147
    invoke-static {p1, p2, p3, p4}, Lme/panpf/sketch/decode/ResizeCalculator;->srcMappingEndRect(IIII)Landroid/graphics/Rect;

    move-result-object p1

    goto :goto_2

    .line 148
    :cond_6
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    if-ne p5, v1, :cond_7

    .line 149
    new-instance p5, Landroid/graphics/Rect;

    invoke-direct {p5, v0, v0, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object p1, p5

    goto :goto_2

    .line 150
    :cond_7
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    if-ne p5, v0, :cond_8

    .line 151
    invoke-static {p1, p2, p3, p4}, Lme/panpf/sketch/decode/ResizeCalculator;->srcMatrixRect(IIII)Landroid/graphics/Rect;

    move-result-object p1

    goto :goto_2

    .line 153
    :cond_8
    invoke-static {p1, p2, p3, p4}, Lme/panpf/sketch/decode/ResizeCalculator;->srcMappingCenterRect(IIII)Landroid/graphics/Rect;

    move-result-object p1

    goto :goto_2

    .line 141
    :cond_9
    :goto_1
    invoke-static {p1, p2, p3, p4}, Lme/panpf/sketch/decode/ResizeCalculator;->srcMappingCenterRect(IIII)Landroid/graphics/Rect;

    move-result-object p1

    .line 156
    :goto_2
    new-instance p2, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;

    invoke-direct {p2}, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;-><init>()V

    .line 157
    iput p3, p2, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageWidth:I

    .line 158
    iput p4, p2, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->imageHeight:I

    .line 159
    iput-object p1, p2, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->srcRect:Landroid/graphics/Rect;

    .line 160
    iput-object p6, p2, Lme/panpf/sketch/decode/ResizeCalculator$Mapping;->destRect:Landroid/graphics/Rect;

    return-object p2
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 99
    const-string v0, "ResizeCalculator"

    return-object v0
.end method
