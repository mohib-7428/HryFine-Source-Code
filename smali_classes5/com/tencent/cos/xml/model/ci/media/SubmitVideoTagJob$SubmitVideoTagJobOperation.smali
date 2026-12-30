.class public Lcom/tencent/cos/xml/model/ci/media/SubmitVideoTagJob$SubmitVideoTagJobOperation;
.super Ljava/lang/Object;
.source "SubmitVideoTagJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/SubmitVideoTagJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubmitVideoTagJobOperation"
.end annotation


# instance fields
.field public jobLevel:Ljava/lang/String;

.field public userData:Ljava/lang/String;

.field public videoTag:Lcom/tencent/cos/xml/model/ci/media/OperationVideoTag;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
