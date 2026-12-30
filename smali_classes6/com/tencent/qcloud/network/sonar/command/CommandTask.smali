.class public abstract Lcom/tencent/qcloud/network/sonar/command/CommandTask;
.super Ljava/lang/Object;
.source "CommandTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field protected static COMMAND_ELAPSED_TIME:F


# instance fields
.field protected final TAG:Ljava/lang/String;

.field protected command:Ljava/lang/String;

.field protected dataInputStream:Ljava/io/InputStream;

.field protected errorInputStream:Ljava/io/InputStream;

.field protected isRunning:Z

.field protected process:Ljava/lang/Process;

.field protected resultData:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->isRunning:Z

    const/4 v0, 0x0

    .line 19
    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->dataInputStream:Ljava/io/InputStream;

    .line 20
    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->errorInputStream:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method protected createProcess(Ljava/lang/String;)Ljava/lang/Process;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    return-object p1
.end method

.method protected execCommand(Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[command]:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    .line 31
    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->createProcess(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->process:Ljava/lang/Process;

    .line 32
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    .line 33
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[status]: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->d(Ljava/lang/String;Ljava/lang/Object;)V

    .line 38
    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->process:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->dataInputStream:Ljava/io/InputStream;

    .line 39
    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->process:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->errorInputStream:Ljava/io/InputStream;

    .line 40
    new-instance p1, Ljava/io/BufferedInputStream;

    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->dataInputStream:Ljava/io/InputStream;

    invoke-direct {p1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 41
    new-instance v0, Ljava/io/BufferedInputStream;

    iget-object v1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->errorInputStream:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 42
    const-string v1, ""

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x4

    .line 46
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->readData(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    :try_start_1
    invoke-virtual {p0, v0}, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->readData(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    new-array v6, v6, [Ljava/io/Closeable;

    aput-object p1, v6, v5

    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->dataInputStream:Ljava/io/InputStream;

    aput-object p1, v6, v4

    aput-object v0, v6, v3

    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->errorInputStream:Ljava/io/InputStream;

    aput-object p1, v6, v2

    invoke-static {v6}, Lcom/tencent/qcloud/network/sonar/utils/Utils;->closeAllCloseable([Ljava/io/Closeable;)V

    .line 54
    :goto_0
    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->process:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    .line 55
    invoke-virtual {p0, v1}, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->parseErrorInfo(Ljava/lang/String;)V

    goto :goto_2

    :catch_0
    move-exception v8

    goto :goto_1

    :catchall_0
    move-exception v7

    goto :goto_3

    :catch_1
    move-exception v8

    move-object v7, v1

    .line 49
    :goto_1
    :try_start_2
    sget-boolean v9, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v9, :cond_0

    .line 50
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 53
    :cond_0
    new-array v6, v6, [Ljava/io/Closeable;

    aput-object p1, v6, v5

    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->dataInputStream:Ljava/io/InputStream;

    aput-object p1, v6, v4

    aput-object v0, v6, v3

    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->errorInputStream:Ljava/io/InputStream;

    aput-object p1, v6, v2

    invoke-static {v6}, Lcom/tencent/qcloud/network/sonar/utils/Utils;->closeAllCloseable([Ljava/io/Closeable;)V

    goto :goto_0

    :goto_2
    return-object v7

    :goto_3
    new-array v6, v6, [Ljava/io/Closeable;

    aput-object p1, v6, v5

    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->dataInputStream:Ljava/io/InputStream;

    aput-object p1, v6, v4

    aput-object v0, v6, v3

    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->errorInputStream:Ljava/io/InputStream;

    aput-object p1, v6, v2

    invoke-static {v6}, Lcom/tencent/qcloud/network/sonar/utils/Utils;->closeAllCloseable([Ljava/io/Closeable;)V

    .line 54
    iget-object p1, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->process:Ljava/lang/Process;

    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    .line 55
    invoke-virtual {p0, v1}, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->parseErrorInfo(Ljava/lang/String;)V

    .line 56
    throw v7
.end method

.method public getResultData()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/command/CommandTask;->resultData:Ljava/lang/Object;

    return-object v0
.end method

.method protected abstract parseErrorInfo(Ljava/lang/String;)V
.end method

.method protected abstract parseInputInfo(Ljava/lang/String;)V
.end method

.method protected readData(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x400

    .line 74
    new-array v1, v1, [B

    move-object v2, v0

    .line 76
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2

    if-nez v2, :cond_1

    .line 78
    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    goto :goto_0

    .line 80
    :cond_1
    array-length v4, v2

    add-int v5, v4, v3

    .line 81
    new-array v5, v5, [B

    const/4 v6, 0x0

    .line 82
    invoke-static {v2, v6, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 83
    invoke-static {v1, v6, v5, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v2, v5

    goto :goto_0

    :cond_2
    if-nez v2, :cond_3

    return-object v0

    .line 91
    :cond_3
    new-instance p1, Ljava/lang/String;

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p1, v2, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1
.end method

.method protected abstract run()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method protected abstract stop()V
.end method
