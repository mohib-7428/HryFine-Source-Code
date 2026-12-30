.class Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask$1;
.super Ljava/lang/Object;
.source "UploadPartsTask.java"

# interfaces
.implements Lcom/tencent/cos/xml/listener/CosXmlProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->upload()Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask$1;->this$0:Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(JJ)V
    .locals 4

    .line 202
    iget-object p3, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask$1;->this$0:Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;

    invoke-static {p3}, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->access$000(Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;)J

    move-result-wide v0

    add-long/2addr v0, p1

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask$1;->this$0:Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;

    iget-wide p1, p1, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mOffset:J

    iget-object p4, p0, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask$1;->this$0:Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;

    iget-wide v2, p4, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->mSize:J

    add-long/2addr p1, v2

    invoke-virtual {p3, v0, v1, p1, p2}, Lcom/tencent/cos/xml/transfer/SerialUploadPartsTask;->notifyProgressChange(JJ)V

    return-void
.end method
