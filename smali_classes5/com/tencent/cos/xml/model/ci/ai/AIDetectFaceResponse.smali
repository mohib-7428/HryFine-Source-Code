.class public Lcom/tencent/cos/xml/model/ci/ai/AIDetectFaceResponse;
.super Ljava/lang/Object;
.source "AIDetectFaceResponse.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/ci/ai/AIDetectFaceResponse$AIDetectFaceResponseFaceInfos;
    }
.end annotation


# instance fields
.field public faceInfos:Lcom/tencent/cos/xml/model/ci/ai/AIDetectFaceResponse$AIDetectFaceResponseFaceInfos;

.field public faceModelVersion:Ljava/lang/String;

.field public imageHeight:I

.field public imageWidth:I

.field public requestId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
