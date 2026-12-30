.class public Lcom/tencent/cos/xml/model/ci/QRCodeUploadResult$PicUploadResult;
.super Ljava/lang/Object;
.source "QRCodeUploadResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/QRCodeUploadResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PicUploadResult"
.end annotation


# instance fields
.field public originalInfo:Lcom/tencent/cos/xml/model/tag/pic/PicOriginalInfo;

.field public processResults:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/QRCodeUploadResult$QrPicObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
