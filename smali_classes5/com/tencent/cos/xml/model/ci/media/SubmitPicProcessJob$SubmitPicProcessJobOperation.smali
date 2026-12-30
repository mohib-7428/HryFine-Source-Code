.class public Lcom/tencent/cos/xml/model/ci/media/SubmitPicProcessJob$SubmitPicProcessJobOperation;
.super Ljava/lang/Object;
.source "SubmitPicProcessJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/SubmitPicProcessJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubmitPicProcessJobOperation"
.end annotation


# instance fields
.field public jobLevel:Ljava/lang/String;

.field public output:Lcom/tencent/cos/xml/model/ci/media/SubmitPicProcessJob$SubmitPicProcessJobOutput;

.field public picProcess:Lcom/tencent/cos/xml/model/ci/common/PicProcess;

.field public templateId:Ljava/lang/String;

.field public userData:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
