.class final Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;
.super Ljava/lang/Object;
.source "COSUploadTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/transfer/COSUploadTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UploadPart"
.end annotation


# instance fields
.field etag:Ljava/lang/String;

.field number:I

.field offset:J

.field size:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IJJ)V
    .locals 0

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 325
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->etag:Ljava/lang/String;

    .line 326
    iput p2, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->number:I

    .line 327
    iput-wide p3, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->offset:J

    .line 328
    iput-wide p5, p0, Lcom/tencent/cos/xml/transfer/COSUploadTask$UploadPart;->size:J

    return-void
.end method
