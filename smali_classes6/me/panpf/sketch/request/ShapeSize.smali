.class public Lme/panpf/sketch/request/ShapeSize;
.super Ljava/lang/Object;
.source "ShapeSize.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;
    }
.end annotation


# instance fields
.field private height:I

.field private scaleType:Landroid/widget/ImageView$ScaleType;

.field private width:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput p1, p0, Lme/panpf/sketch/request/ShapeSize;->width:I

    .line 38
    iput p2, p0, Lme/panpf/sketch/request/ShapeSize;->height:I

    return-void
.end method

.method public constructor <init>(IILandroid/widget/ImageView$ScaleType;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lme/panpf/sketch/request/ShapeSize;->width:I

    .line 43
    iput p2, p0, Lme/panpf/sketch/request/ShapeSize;->height:I

    .line 44
    iput-object p3, p0, Lme/panpf/sketch/request/ShapeSize;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/request/ShapeSize$1;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lme/panpf/sketch/request/ShapeSize;-><init>()V

    return-void
.end method

.method public static byViewFixedSize()Lme/panpf/sketch/request/ShapeSize;
    .locals 1

    .line 55
    sget-object v0, Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;->INSTANCE:Lme/panpf/sketch/request/ShapeSize$ByViewFixedSizeShapeSize;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 82
    :cond_1
    instance-of v2, p1, Lme/panpf/sketch/request/ShapeSize;

    if-eqz v2, :cond_2

    .line 83
    check-cast p1, Lme/panpf/sketch/request/ShapeSize;

    .line 84
    iget v2, p0, Lme/panpf/sketch/request/ShapeSize;->width:I

    iget v3, p1, Lme/panpf/sketch/request/ShapeSize;->width:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lme/panpf/sketch/request/ShapeSize;->height:I

    iget p1, p1, Lme/panpf/sketch/request/ShapeSize;->height:I

    if-ne v2, p1, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 63
    iget v0, p0, Lme/panpf/sketch/request/ShapeSize;->height:I

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 67
    iget-object v0, p0, Lme/panpf/sketch/request/ShapeSize;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 59
    iget v0, p0, Lme/panpf/sketch/request/ShapeSize;->width:I

    return v0
.end method

.method setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lme/panpf/sketch/request/ShapeSize;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 92
    iget v0, p0, Lme/panpf/sketch/request/ShapeSize;->width:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/request/ShapeSize;->height:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ShapeSize(%dx%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
