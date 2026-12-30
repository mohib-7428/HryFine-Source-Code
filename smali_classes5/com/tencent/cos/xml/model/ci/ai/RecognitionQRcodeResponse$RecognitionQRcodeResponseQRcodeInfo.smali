.class public Lcom/tencent/cos/xml/model/ci/ai/RecognitionQRcodeResponse$RecognitionQRcodeResponseQRcodeInfo;
.super Ljava/lang/Object;
.source "RecognitionQRcodeResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/ai/RecognitionQRcodeResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RecognitionQRcodeResponseQRcodeInfo"
.end annotation


# instance fields
.field public codeLocation:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/ci/ai/RecognitionQRcodeResponse$RecognitionQRcodeResponseCodeLocation;",
            ">;"
        }
    .end annotation
.end field

.field public codeUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
