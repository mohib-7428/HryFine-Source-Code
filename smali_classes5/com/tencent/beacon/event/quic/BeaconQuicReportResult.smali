.class public Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;
.super Ljava/lang/Object;
.source "BeaconQuicReportResult.java"


# instance fields
.field private code:I

.field private resBuffer:[B

.field private resCode:I

.field private resMsg:Ljava/lang/String;


# direct methods
.method public constructor <init>(II[BLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->code:I

    .line 3
    iput p2, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resCode:I

    .line 4
    iput-object p3, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resBuffer:[B

    .line 5
    iput-object p4, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resMsg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->code:I

    return v0
.end method

.method public getResBuffer()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resBuffer:[B

    return-object v0
.end method

.method public getResCode()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resCode:I

    return v0
.end method

.method public getResMsg()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resMsg:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->code:I

    return-void
.end method

.method public setResBuffer([B)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resBuffer:[B

    return-void
.end method

.method public setResCode(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resCode:I

    return-void
.end method

.method public setResMsg(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resMsg:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BeaconQuicReportResult{code="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bizCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bizBuffer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resBuffer:[B

    .line 2
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bizMsg=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tencent/beacon/event/quic/BeaconQuicReportResult;->resMsg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
