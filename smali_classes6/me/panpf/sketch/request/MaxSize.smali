.class public Lme/panpf/sketch/request/MaxSize;
.super Ljava/lang/Object;
.source "MaxSize.java"

# interfaces
.implements Lme/panpf/sketch/Key;


# instance fields
.field private height:I

.field private width:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lme/panpf/sketch/request/MaxSize;->width:I

    .line 32
    iput p2, p0, Lme/panpf/sketch/request/MaxSize;->height:I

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

    .line 51
    :cond_1
    instance-of v2, p1, Lme/panpf/sketch/request/MaxSize;

    if-eqz v2, :cond_2

    .line 52
    check-cast p1, Lme/panpf/sketch/request/MaxSize;

    .line 53
    iget v2, p0, Lme/panpf/sketch/request/MaxSize;->width:I

    iget v3, p1, Lme/panpf/sketch/request/MaxSize;->width:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lme/panpf/sketch/request/MaxSize;->height:I

    iget p1, p1, Lme/panpf/sketch/request/MaxSize;->height:I

    if-ne v2, p1, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 40
    iget v0, p0, Lme/panpf/sketch/request/MaxSize;->height:I

    return v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 66
    invoke-virtual {p0}, Lme/panpf/sketch/request/MaxSize;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 36
    iget v0, p0, Lme/panpf/sketch/request/MaxSize;->width:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 61
    iget v0, p0, Lme/panpf/sketch/request/MaxSize;->width:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lme/panpf/sketch/request/MaxSize;->height:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "MaxSize(%dx%d)"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
