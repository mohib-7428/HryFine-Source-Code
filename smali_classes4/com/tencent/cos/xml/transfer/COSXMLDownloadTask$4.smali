.class Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;
.super Ljava/lang/Object;
.source "COSXMLDownloadTask.java"

# interfaces
.implements Lcom/tencent/cos/xml/listener/CosXmlResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

.field final synthetic val$downloadPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)V
    .locals 0

    .line 605
    iput-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iput-object p2, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->val$downloadPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/exception/CosXmlClientException;Lcom/tencent/cos/xml/exception/CosXmlServiceException;)V
    .locals 2

    .line 716
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    move-result-object v0

    if-eq p1, v0, :cond_0

    return-void

    .line 719
    :cond_0
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    if-nez p2, :cond_2

    move-object p2, p3

    .line 721
    :cond_2
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 722
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    sget-object p3, Lcom/tencent/cos/xml/transfer/TransferState;->FAILED:Lcom/tencent/cos/xml/transfer/TransferState;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, p3, p2, v0, v1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    .line 723
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "head "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object v0, v0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosPath:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "failed !, exception is "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->iProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onSuccess(Lcom/tencent/cos/xml/model/CosXmlRequest;Lcom/tencent/cos/xml/model/CosXmlResult;)V
    .locals 13

    .line 608
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Lcom/tencent/cos/xml/model/object/HeadObjectRequest;

    move-result-object v0

    if-eq p1, v0, :cond_0

    return-void

    .line 611
    :cond_0
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 612
    :cond_1
    iget-object p1, p2, Lcom/tencent/cos/xml/model/CosXmlResult;->headers:Ljava/util/Map;

    const-string v0, "ETag"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 613
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 614
    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1102(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)Ljava/lang/String;

    .line 616
    :cond_2
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/lang/String;

    move-result-object p1

    const-wide/16 v1, 0x0

    if-eqz p1, :cond_d

    .line 618
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 619
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 620
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1400(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Landroid/content/SharedPreferences;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v5}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1300(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_crc"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {p1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 622
    iget-object v4, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x1

    xor-int/2addr v6, v7

    invoke-static {v4, v6}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$102(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Z)Z

    .line 623
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v8

    .line 626
    const-string v4, "Content-Length"

    if-eqz p1, :cond_a

    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v6}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$100(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 627
    iget-object v6, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v6, p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1500(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)V

    .line 628
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1600(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1700(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v1

    :goto_0
    cmp-long p1, v8, v1

    .line 631
    const-string v6, "CRC check failed for existing file"

    const-string v10, "CRC validation error: "

    if-lez p1, :cond_5

    .line 632
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object v11

    const-string v12, "Local file is longer than CRC records, will truncate to last valid position"

    invoke-static {v11, v12}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    invoke-static {v3, v1, v2}, Lcom/tencent/cos/xml/utils/FileUtils;->truncateFile(Ljava/io/File;J)Z

    move-result v11

    if-nez v11, :cond_4

    .line 635
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "File truncate failed, will handle as failure"

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V

    return-void

    .line 641
    :cond_4
    :try_start_0
    iget-object v11, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v11, v3, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/io/File;J)Z

    move-result v11

    if-nez v11, :cond_5

    .line 642
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v6}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 643
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 647
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->wProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 648
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V

    return-void

    :cond_5
    if-gez p1, :cond_6

    .line 655
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Local file is shorter than CRC records"

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 656
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V

    return-void

    .line 662
    :cond_6
    :try_start_1
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1, v3, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/io/File;J)Z

    move-result p1

    if-nez p1, :cond_7

    .line 663
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v6}, Lcom/tencent/qcloud/core/logger/COSLogger;->dProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 664
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    .line 673
    :cond_7
    iget-object p1, p2, Lcom/tencent/cos/xml/model/CosXmlResult;->headers:Ljava/util/Map;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_9

    .line 675
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_9

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long p1, v3, v8

    if-nez p1, :cond_9

    .line 676
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    if-eqz p1, :cond_8

    .line 677
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    invoke-interface {p1, v8, v9, v8, v9}, Lcom/tencent/cos/xml/listener/CosXmlProgressListener;->onProgress(JJ)V

    .line 679
    :cond_8
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 680
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    sget-object v1, Lcom/tencent/cos/xml/transfer/TransferState;->COMPLETED:Lcom/tencent/cos/xml/transfer/TransferState;

    invoke-virtual {p1, v1, v5, p2, v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    return-void

    .line 685
    :cond_9
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1900(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-static {p1, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$002(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;J)J

    .line 686
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v3}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide p1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v0

    add-long v4, p1, v0

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2100(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v6

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1900(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide p1

    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v0

    add-long v8, p1, v0

    invoke-static/range {v3 .. v9}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;JJJ)V

    return-void

    :catch_1
    move-exception p1

    .line 668
    invoke-static {}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$300()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/tencent/qcloud/core/logger/COSLogger;->wProcess(Ljava/lang/String;Ljava/lang/String;)V

    .line 669
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$800(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)V

    return-void

    .line 690
    :cond_a
    iget-object p1, p2, Lcom/tencent/cos/xml/model/CosXmlResult;->headers:Ljava/util/Map;

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_c

    .line 692
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_c

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long p1, v1, v8

    if-nez p1, :cond_c

    .line 693
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    if-eqz p1, :cond_b

    .line 694
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->cosXmlProgressListener:Lcom/tencent/cos/xml/listener/CosXmlProgressListener;

    invoke-interface {p1, v8, v9, v8, v9}, Lcom/tencent/cos/xml/listener/CosXmlProgressListener;->onProgress(JJ)V

    .line 696
    :cond_b
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    iget-object p1, p1, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->IS_EXIT:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 697
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    sget-object v1, Lcom/tencent/cos/xml/transfer/TransferState;->COMPLETED:Lcom/tencent/cos/xml/transfer/TransferState;

    invoke-virtual {p1, v1, v5, p2, v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->updateState(Lcom/tencent/cos/xml/transfer/TransferState;Ljava/lang/Exception;Lcom/tencent/cos/xml/model/CosXmlResult;Z)V

    return-void

    .line 702
    :cond_c
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1900(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v0

    sub-long/2addr v8, v0

    invoke-static {p1, v8, v9}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$002(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;J)J

    .line 703
    iget-object v0, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v0}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide p1

    iget-object v1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v1

    add-long/2addr v1, p1

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2100(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v3

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1900(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide p1

    iget-object v5, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v5}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v5

    add-long/2addr v5, p1

    invoke-static/range {v0 .. v6}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;JJJ)V

    return-void

    .line 708
    :cond_d
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->val$downloadPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/tencent/cos/xml/utils/FileUtils;->deleteFileIfExist(Ljava/lang/String;)Z

    .line 709
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2300(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2400(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;Ljava/lang/String;)V

    .line 710
    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1, v1, v2}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$002(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;J)J

    .line 711
    iget-object v3, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {v3}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2000(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v4

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2100(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v6

    iget-object p1, p0, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask$4;->this$0:Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;

    invoke-static {p1}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$1900(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;)J

    move-result-wide v8

    invoke-static/range {v3 .. v9}, Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;->access$2200(Lcom/tencent/cos/xml/transfer/COSXMLDownloadTask;JJJ)V

    return-void
.end method
