.class public Lcom/tencent/qcloud/network/sonar/ping/PingSonar;
.super Ljava/lang/Object;
.source "PingSonar.java"

# interfaces
.implements Lcom/tencent/qcloud/network/sonar/Sonar;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/tencent/qcloud/network/sonar/Sonar<",
        "Lcom/tencent/qcloud/network/sonar/ping/PingResult;",
        ">;"
    }
.end annotation


# instance fields
.field private final count:I

.field private final interval:I

.field private final size:I

.field public stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/tencent/qcloud/network/sonar/SonarCallback$Step<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    .line 23
    iput v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->count:I

    const/16 v0, 0x38

    .line 24
    iput v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->size:I

    const/16 v0, 0xc8

    .line 25
    iput v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->interval:I

    return-void
.end method


# virtual methods
.method public start(Lcom/tencent/qcloud/network/sonar/SonarRequest;)Lcom/tencent/qcloud/network/sonar/SonarResult;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/network/sonar/SonarRequest;",
            ")",
            "Lcom/tencent/qcloud/network/sonar/SonarResult<",
            "Lcom/tencent/qcloud/network/sonar/ping/PingResult;",
            ">;"
        }
    .end annotation

    .line 30
    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->isNetworkAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 31
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->PING:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Network is not available"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object p1

    .line 34
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 35
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->PING:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "request ip is null"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0, v1}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V

    return-object p1

    .line 38
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 40
    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 41
    const-string v2, "ping6"

    goto :goto_0

    .line 43
    :cond_2
    const-string v2, "ping"

    :goto_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-wide v4, 0x3fc999999999999aL    # 0.2

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const/16 v5, 0x38

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v6, 0xa

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v2, v4, v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "%s -n -i %f -s %d -c %d %s"

    invoke-static {v3, v4, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 45
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    .line 49
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_c
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_5

    .line 51
    :try_start_1
    new-instance v5, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v6, Lcom/tencent/qcloud/network/sonar/SonarType;->PING:Lcom/tencent/qcloud/network/sonar/SonarType;

    new-instance v7, Ljava/lang/Exception;

    const-string v8, "ping process is null"

    invoke-direct {v7, v8}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v6, v7}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Exception;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v2, :cond_4

    .line 103
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 106
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v0, :cond_3

    .line 107
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    goto :goto_1

    .line 109
    :cond_3
    sget-boolean v0, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v0, :cond_4

    .line 110
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_1
    return-object v5

    .line 53
    :cond_5
    :try_start_3
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 55
    :try_start_4
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 56
    :cond_6
    :goto_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_7

    .line 57
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    iget-object v7, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v7, :cond_6

    .line 59
    invoke-interface {v7, v6}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    goto :goto_2

    .line 63
    :cond_7
    :goto_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_8

    .line 64
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    iget-object v7, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v7, :cond_7

    .line 66
    invoke-interface {v7, v6}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    goto :goto_3

    .line 69
    :cond_8
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    .line 70
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 71
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 100
    :try_start_5
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V

    if-eqz v2, :cond_16

    .line 103
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto/16 :goto_12

    :catch_1
    move-exception v2

    .line 106
    iget-object v4, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v4, :cond_9

    .line 107
    :goto_4
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    goto/16 :goto_12

    .line 109
    :cond_9
    sget-boolean v4, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v4, :cond_16

    .line 110
    :goto_5
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_12

    :catchall_0
    move-exception p1

    move-object v4, v5

    goto/16 :goto_13

    :catch_2
    move-exception v4

    move-object v11, v5

    move-object v5, v4

    move-object v4, v11

    goto :goto_6

    :catch_3
    move-exception v4

    move-object v11, v5

    move-object v5, v4

    move-object v4, v11

    goto :goto_a

    :catch_4
    move-exception v4

    move-object v11, v5

    move-object v5, v4

    move-object v4, v11

    goto/16 :goto_e

    :catch_5
    move-exception v5

    goto :goto_6

    :catch_6
    move-exception v5

    goto :goto_a

    :catch_7
    move-exception v5

    goto/16 :goto_e

    :catchall_1
    move-exception p1

    move-object v2, v4

    goto/16 :goto_13

    :catch_8
    move-exception v5

    move-object v2, v4

    .line 90
    :goto_6
    :try_start_6
    iget-object v6, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v6, :cond_a

    .line 91
    invoke-virtual {v5}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    goto :goto_7

    .line 93
    :cond_a
    sget-boolean v6, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v6, :cond_b

    .line 94
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_b
    :goto_7
    if-eqz v4, :cond_c

    .line 100
    :try_start_7
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    goto :goto_8

    :catch_9
    move-exception v2

    goto :goto_9

    :cond_c
    :goto_8
    if-eqz v2, :cond_16

    .line 103
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_9

    goto/16 :goto_12

    .line 106
    :goto_9
    iget-object v4, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v4, :cond_d

    goto :goto_4

    .line 109
    :cond_d
    sget-boolean v4, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v4, :cond_16

    goto :goto_5

    :catch_a
    move-exception v5

    move-object v2, v4

    .line 82
    :goto_a
    :try_start_8
    iget-object v6, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v6, :cond_e

    .line 83
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    goto :goto_b

    .line 85
    :cond_e
    sget-boolean v6, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v6, :cond_f

    .line 86
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :cond_f
    :goto_b
    if-eqz v4, :cond_10

    .line 100
    :try_start_9
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    goto :goto_c

    :catch_b
    move-exception v2

    goto :goto_d

    :cond_10
    :goto_c
    if-eqz v2, :cond_16

    .line 103
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_b

    goto :goto_12

    .line 106
    :goto_d
    iget-object v4, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v4, :cond_11

    goto/16 :goto_4

    .line 109
    :cond_11
    sget-boolean v4, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v4, :cond_16

    goto :goto_5

    :catch_c
    move-exception v5

    move-object v2, v4

    .line 74
    :goto_e
    :try_start_a
    iget-object v6, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v6, :cond_12

    .line 75
    invoke-virtual {v5}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    goto :goto_f

    .line 77
    :cond_12
    sget-boolean v6, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v6, :cond_13

    .line 78
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :cond_13
    :goto_f
    if-eqz v4, :cond_14

    .line 100
    :try_start_b
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    goto :goto_10

    :catch_d
    move-exception v2

    goto :goto_11

    :cond_14
    :goto_10
    if-eqz v2, :cond_16

    .line 103
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_d

    goto :goto_12

    .line 106
    :goto_11
    iget-object v4, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-eqz v4, :cond_15

    goto/16 :goto_4

    .line 109
    :cond_15
    sget-boolean v4, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v4, :cond_16

    goto/16 :goto_5

    .line 115
    :cond_16
    :goto_12
    new-instance v2, Lcom/tencent/qcloud/network/sonar/ping/PingResult;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getHost()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Lcom/tencent/qcloud/network/sonar/SonarRequest;->getIp()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x38

    const/16 v10, 0xc8

    move-object v5, v2

    invoke-direct/range {v5 .. v10}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    iput-wide v3, v2, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->timeConsuming:J

    .line 117
    new-instance p1, Lcom/tencent/qcloud/network/sonar/SonarResult;

    sget-object v0, Lcom/tencent/qcloud/network/sonar/SonarType;->PING:Lcom/tencent/qcloud/network/sonar/SonarType;

    invoke-direct {p1, v0, v2}, Lcom/tencent/qcloud/network/sonar/SonarResult;-><init>(Lcom/tencent/qcloud/network/sonar/SonarType;Ljava/lang/Object;)V

    return-object p1

    :catchall_2
    move-exception p1

    :goto_13
    if-eqz v4, :cond_17

    .line 100
    :try_start_c
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    goto :goto_14

    :catch_e
    move-exception v0

    goto :goto_15

    :cond_17
    :goto_14
    if-eqz v2, :cond_19

    .line 103
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_e

    goto :goto_16

    .line 106
    :goto_15
    iget-object v1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingSonar;->stepCallback:Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;

    if-nez v1, :cond_18

    .line 109
    sget-boolean v1, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v1, :cond_19

    .line 110
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_16

    .line 107
    :cond_18
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/tencent/qcloud/network/sonar/SonarCallback$Step;->step(Ljava/lang/Object;)V

    .line 114
    :cond_19
    :goto_16
    throw p1
.end method

.method public stop()V
    .locals 0

    return-void
.end method
