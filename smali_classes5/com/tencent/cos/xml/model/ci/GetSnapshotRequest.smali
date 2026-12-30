.class public Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;
.super Lcom/tencent/cos/xml/model/object/GetObjectRequest;
.source "GetSnapshotRequest.java"


# instance fields
.field private time:F


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    iput p5, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->time:F

    .line 53
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->queryParameters:Ljava/util/Map;

    const-string p2, "ci-process"

    const-string/jumbo p3, "snapshot"

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    iget-object p1, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo p2, "time"

    invoke-static {p5}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public checkParameters()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/tencent/cos/xml/exception/CosXmlClientException;
        }
    .end annotation

    .line 108
    invoke-super {p0}, Lcom/tencent/cos/xml/model/object/GetObjectRequest;->checkParameters()V

    return-void
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 116
    const-string v0, "GET"

    return-object v0
.end method

.method public setFormat(Ljava/lang/String;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "format"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setHeight(I)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "height"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setMode(Ljava/lang/String;)V
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "mode"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setRotate(Ljava/lang/String;)V
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->queryParameters:Ljava/util/Map;

    const-string v1, "rotate"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setWidth(I)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/tencent/cos/xml/model/ci/GetSnapshotRequest;->queryParameters:Ljava/util/Map;

    const-string/jumbo v1, "width"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
