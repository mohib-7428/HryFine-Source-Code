.class public Lcom/tencent/cos/xml/model/ci/QRCodeUploadResult$QrPicObject;
.super Lcom/tencent/cos/xml/model/tag/pic/PicObject;
.source "QRCodeUploadResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/QRCodeUploadResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "QrPicObject"
.end annotation


# instance fields
.field public codeStatus:I

.field public qrCodeInfo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/pic/QRCodeInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/tencent/cos/xml/model/tag/pic/PicObject;-><init>()V

    return-void
.end method
