.class public Lme/panpf/sketch/request/FixedSize;
.super Ljava/lang/Object;
.source "FixedSize.java"


# instance fields
.field private height:I

.field private width:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lme/panpf/sketch/request/FixedSize;->width:I

    .line 30
    iput p2, p0, Lme/panpf/sketch/request/FixedSize;->height:I

    return-void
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

    .line 49
    :cond_1
    instance-of v2, p1, Lme/panpf/sketch/request/FixedSize;

    if-eqz v2, :cond_2

    .line 50
    check-cast p1, Lme/panpf/sketch/request/FixedSize;

    .line 51
    iget v2, p0, Lme/panpf/sketch/request/FixedSize;->width:I

    iget v3, p1, Lme/panpf/sketch/request/FixedSize;->width:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lme/panpf/sketch/request/FixedSize;->height:I

    iget p1, p1, Lme/panpf/sketch/request/FixedSize;->height:I

    if-ne v2, p1, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 38
    iget v0, p0, Lme/panpf/sketch/request/FixedSize;->height:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 34
    iget v0, p0, Lme/panpf/sketch/request/FixedSize;->width:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 59
    iget v0, p0, Lme/panpf/sketch/request/FixedSize;->width:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/request/FixedSize;->height:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "FixedSize(%dx%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
