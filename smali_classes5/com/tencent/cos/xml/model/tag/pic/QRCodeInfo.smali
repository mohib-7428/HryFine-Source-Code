.class public Lcom/tencent/cos/xml/model/tag/pic/QRCodeInfo;
.super Ljava/lang/Object;
.source "QRCodeInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tencent/cos/xml/model/tag/pic/QRCodeInfo$QRCodePoint;
    }
.end annotation


# instance fields
.field public codeLocation:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/cos/xml/model/tag/pic/QRCodeInfo$QRCodePoint;",
            ">;"
        }
    .end annotation
.end field

.field public codeUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
