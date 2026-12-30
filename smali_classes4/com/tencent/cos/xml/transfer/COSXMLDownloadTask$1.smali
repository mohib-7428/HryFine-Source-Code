.class Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;
.super Ljava/lang/Object;
.source "COSXMLDownloadTask.java"

# interfaces
.implements Lcom/tencent/cos/xml/listener/CosXmlProgressListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->realDownload(JJJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(JJ)V
    .locals 8

    .line 194
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 195
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$100(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 197
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/32 v4, 0xa00000

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    cmp-long v2, p1, p3

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    .line 198
    invoke-static {v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-lez v2, :cond_2

    .line 199
    :cond_0
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "calculateFileCrc start: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v4}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " end: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v3

    .line 201
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v2, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$202(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;J)J

    .line 202
    iget-object v2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    cmp-long p1, p1, p3

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    move v7, p1

    move-wide v5, v0

    invoke-static/range {v2 .. v7}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$400(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;JJZ)V

    .line 206
    :cond_2
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    if-eqz p1, :cond_3

    .line 207
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    iget-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$1;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v2

    add-long/2addr v2, p3

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/tencent/cos/xml/listener/CosXmlProgressListener;->onProgress(JJ)V

    :cond_3
    return-void
.end method
