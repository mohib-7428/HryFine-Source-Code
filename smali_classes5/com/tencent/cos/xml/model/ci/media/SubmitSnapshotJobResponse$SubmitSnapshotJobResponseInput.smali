.class public Lcom/tencent/cos/xml/model/ci/media/SubmitSnapshotJobResponse$SubmitSnapshotJobResponseInput;
.super Ljava/lang/Object;
.source "SubmitSnapshotJobResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/cos/xml/model/ci/media/SubmitSnapshotJobResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubmitSnapshotJobResponseInput"
.end annotation


# instance fields
.field public bucketId:Ljava/lang/String;

.field public object:Ljava/lang/String;

.field public region:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
