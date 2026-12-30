.class public Lme/panpf/sketch/decode/ImageAttrs;
.super Ljava/lang/Object;
.source "ImageAttrs.java"


# instance fields
.field private exifOrientation:I

.field private height:I

.field private mimeType:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>(Ljava/lang/String;III)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lme/panpf/sketch/decode/ImageAttrs;->mimeType:Ljava/lang/String;

    .line 30
    iput p2, p0, Lme/panpf/sketch/decode/ImageAttrs;->width:I

    .line 31
    iput p3, p0, Lme/panpf/sketch/decode/ImageAttrs;->height:I

    .line 32
    iput p4, p0, Lme/panpf/sketch/decode/ImageAttrs;->exifOrientation:I

    return-void
.end method


# virtual methods
.method public getExifOrientation()I
    .locals 1

    .line 36
    iget v0, p0, Lme/panpf/sketch/decode/ImageAttrs;->exifOrientation:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 44
    iget v0, p0, Lme/panpf/sketch/decode/ImageAttrs;->height:I

    return v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lme/panpf/sketch/decode/ImageAttrs;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 48
    iget v0, p0, Lme/panpf/sketch/decode/ImageAttrs;->width:I

    return v0
.end method

.method resetSize(II)V
    .locals 0

    .line 52
    iput p1, p0, Lme/panpf/sketch/decode/ImageAttrs;->width:I

    .line 53
    iput p2, p0, Lme/panpf/sketch/decode/ImageAttrs;->height:I

    return-void
.end method
