.class public Lcom/tencent/cos/xml/model/ci/media/OperationVideoTag;
.super Ljava/lang/Object;
.source "OperationVideoTag.java"


# instance fields
.field public scenario:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const-string v0, "Stream"

    iput-object v0, p0, Lcom/tencent/cos/xml/model/ci/media/OperationVideoTag;->scenario:Ljava/lang/String;

    return-void
.end method
