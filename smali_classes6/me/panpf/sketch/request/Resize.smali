.class public Lme/panpf/sketch/request/Resize;
.super Ljava/lang/Object;
.source "Resize.java"

# interfaces
.implements Lme/panpf/sketch/Key;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;,
        Lme/panpf/sketch/request/Resize$Mode;
    }
.end annotation


# instance fields
.field private height:I

.field private mode:Lme/panpf/sketch/request/Resize$Mode;

.field private scaleType:Landroid/widget/ImageView$ScaleType;

.field private width:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

    iput-object v0, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

    iput-object v0, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    .line 61
    iput p1, p0, Lme/panpf/sketch/request/Resize;->width:I

    .line 62
    iput p2, p0, Lme/panpf/sketch/request/Resize;->height:I

    return-void
.end method

.method public constructor <init>(IILandroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

    iput-object v0, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    .line 47
    iput p1, p0, Lme/panpf/sketch/request/Resize;->width:I

    .line 48
    iput p2, p0, Lme/panpf/sketch/request/Resize;->height:I

    .line 49
    iput-object p3, p0, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-void
.end method

.method public constructor <init>(IILandroid/widget/ImageView$ScaleType;Lme/panpf/sketch/request/Resize$Mode;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

    iput-object v0, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    .line 38
    iput p1, p0, Lme/panpf/sketch/request/Resize;->width:I

    .line 39
    iput p2, p0, Lme/panpf/sketch/request/Resize;->height:I

    .line 40
    iput-object p3, p0, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    if-eqz p4, :cond_0

    .line 42
    iput-object p4, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    :cond_0
    return-void
.end method

.method public constructor <init>(IILme/panpf/sketch/request/Resize$Mode;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

    iput-object v0, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    .line 53
    iput p1, p0, Lme/panpf/sketch/request/Resize;->width:I

    .line 54
    iput p2, p0, Lme/panpf/sketch/request/Resize;->height:I

    if-eqz p3, :cond_0

    .line 56
    iput-object p3, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    :cond_0
    return-void
.end method

.method synthetic constructor <init>(Lme/panpf/sketch/request/Resize$1;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lme/panpf/sketch/request/Resize;-><init>()V

    return-void
.end method

.method public constructor <init>(Lme/panpf/sketch/request/Resize;)V
    .locals 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->ASPECT_RATIO_SAME:Lme/panpf/sketch/request/Resize$Mode;

    iput-object v0, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    .line 66
    iget v0, p1, Lme/panpf/sketch/request/Resize;->width:I

    iput v0, p0, Lme/panpf/sketch/request/Resize;->width:I

    .line 67
    iget v0, p1, Lme/panpf/sketch/request/Resize;->height:I

    iput v0, p0, Lme/panpf/sketch/request/Resize;->height:I

    .line 68
    iget-object p1, p1, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    iput-object p1, p0, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-void
.end method

.method public static byViewFixedSize()Lme/panpf/sketch/request/Resize;
    .locals 1

    .line 91
    sget-object v0, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;->INSTANCE:Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    return-object v0
.end method

.method public static byViewFixedSize(Lme/panpf/sketch/request/Resize$Mode;)Lme/panpf/sketch/request/Resize;
    .locals 1

    .line 79
    sget-object v0, Lme/panpf/sketch/request/Resize$Mode;->EXACTLY_SAME:Lme/panpf/sketch/request/Resize$Mode;

    if-ne p0, v0, :cond_0

    .line 80
    sget-object p0, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;->INSTANCE_EXACTLY_SAME:Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    return-object p0

    .line 82
    :cond_0
    sget-object p0, Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;->INSTANCE:Lme/panpf/sketch/request/Resize$ByViewFixedSizeResize;

    return-object p0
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

    .line 118
    :cond_1
    instance-of v2, p1, Lme/panpf/sketch/request/Resize;

    if-eqz v2, :cond_2

    .line 119
    check-cast p1, Lme/panpf/sketch/request/Resize;

    .line 120
    iget v2, p0, Lme/panpf/sketch/request/Resize;->width:I

    iget v3, p1, Lme/panpf/sketch/request/Resize;->width:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lme/panpf/sketch/request/Resize;->height:I

    iget v3, p1, Lme/panpf/sketch/request/Resize;->height:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    iget-object p1, p1, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    if-ne v2, p1, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 107
    iget v0, p0, Lme/panpf/sketch/request/Resize;->height:I

    return v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 139
    invoke-virtual {p0}, Lme/panpf/sketch/request/Resize;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMode()Lme/panpf/sketch/request/Resize$Mode;
    .locals 1

    .line 133
    iget-object v0, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    return-object v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 95
    iget-object v0, p0, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 103
    iget v0, p0, Lme/panpf/sketch/request/Resize;->width:I

    return v0
.end method

.method setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 128
    iget v0, p0, Lme/panpf/sketch/request/Resize;->width:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/request/Resize;->height:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/request/Resize;->scaleType:Landroid/widget/ImageView$ScaleType;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/widget/ImageView$ScaleType;->name()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "null"

    :goto_0
    iget-object v3, p0, Lme/panpf/sketch/request/Resize;->mode:Lme/panpf/sketch/request/Resize$Mode;

    invoke-virtual {v3}, Lme/panpf/sketch/request/Resize$Mode;->name()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Resize(%dx%d-%s-%s)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
