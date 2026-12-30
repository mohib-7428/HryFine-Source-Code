.class public Lcom/tencent/qcloud/network/sonar/ping/PingResult;
.super Ljava/lang/Object;
.source "PingResult.java"


# instance fields
.field public avg:F

.field public count:I

.field public dropped:I

.field public final host:Ljava/lang/String;

.field public final interval:I

.field public final ip:Ljava/lang/String;

.field private final lastLinePrefix:Ljava/lang/String;

.field public max:F

.field public min:F

.field private final packetWords:Ljava/lang/String;

.field private final receivedWords:Ljava/lang/String;

.field public final result:Ljava/lang/String;

.field public sent:I

.field public final size:I

.field public stddev:F

.field public timeConsuming:J


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const-string v0, "rtt min/avg/max/mdev = "

    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->lastLinePrefix:Ljava/lang/String;

    .line 20
    const-string v0, " packets transmitted"

    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->packetWords:Ljava/lang/String;

    .line 21
    const-string v0, " received"

    iput-object v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->receivedWords:Ljava/lang/String;

    .line 32
    iput-object p1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->result:Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->ip:Ljava/lang/String;

    .line 34
    iput p4, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->size:I

    .line 35
    iput p5, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->interval:I

    .line 36
    iput-object p2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->host:Ljava/lang/String;

    .line 37
    invoke-direct {p0}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->parseResult()V

    return-void
.end method

.method private parsePacketLine(Ljava/lang/String;)V
    .locals 5

    .line 68
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 69
    array-length v0, p1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 72
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const-string v2, " packets transmitted"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-le v1, v3, :cond_1

    .line 73
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v3, v2

    invoke-virtual {v1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->count:I

    :cond_1
    const/4 v1, 0x1

    .line 76
    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, " received"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-le v2, v4, :cond_2

    .line 77
    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 78
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->sent:I

    .line 80
    :cond_2
    iget p1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->count:I

    iget v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->sent:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->dropped:I

    return-void
.end method

.method private parseResult()V
    .locals 5

    .line 84
    iget-object v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->result:Ljava/lang/String;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 86
    :try_start_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 87
    const-string v4, " packets transmitted"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 88
    invoke-direct {p0, v3}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->parsePacketLine(Ljava/lang/String;)V

    goto :goto_1

    .line 89
    :cond_0
    const-string v4, "rtt min/avg/max/mdev = "

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 90
    invoke-direct {p0, v3}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->parseRttLine(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 94
    sget-boolean v1, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v1, :cond_2

    .line 95
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    return-void
.end method

.method private parseRttLine(Ljava/lang/String;)V
    .locals 3

    .line 56
    const-string v0, "rtt min/avg/max/mdev = "

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    sub-int/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 57
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 58
    array-length v0, p1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 61
    aget-object v0, p1, v0

    invoke-static {v0}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->trimNoneDigital(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->min:F

    const/4 v0, 0x1

    .line 62
    aget-object v0, p1, v0

    invoke-static {v0}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->trimNoneDigital(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->avg:F

    const/4 v0, 0x2

    .line 63
    aget-object v0, p1, v0

    invoke-static {v0}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->trimNoneDigital(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->max:F

    .line 64
    aget-object p1, p1, v2

    invoke-static {p1}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->trimNoneDigital(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->stddev:F

    return-void
.end method

.method static trimNoneDigital(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    if-eqz p0, :cond_5

    .line 41
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 44
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 45
    array-length v0, p0

    new-array v0, v0, [C

    .line 47
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_4

    aget-char v5, p0, v3

    const/16 v6, 0x30

    if-lt v5, v6, :cond_1

    const/16 v6, 0x39

    if-le v5, v6, :cond_2

    :cond_1
    const/16 v6, 0x2e

    if-ne v5, v6, :cond_3

    :cond_2
    add-int/lit8 v6, v4, 0x1

    .line 49
    aput-char v5, v0, v4

    move v4, v6

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 52
    :cond_4
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0, v2, v4}, Ljava/lang/String;-><init>([CII)V

    return-object p0

    .line 42
    :cond_5
    :goto_1
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public encode()Ljava/lang/String;
    .locals 6

    .line 113
    const-string v0, "%.2f"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 115
    :try_start_0
    const-string v2, "method"

    const-string v3, "ping"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 116
    const-string v2, "ip"

    iget-object v3, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->ip:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    const-string v2, "host"

    iget-object v3, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->host:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 118
    const-string v2, "max"

    iget v3, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->max:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 119
    const-string v2, "min"

    iget v3, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->min:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 120
    const-string v2, "avg"

    iget v3, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->avg:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 121
    const-string v2, "stddev"

    iget v3, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->stddev:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    iget v2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->count:I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "loss"

    if-nez v2, :cond_0

    .line 123
    :try_start_1
    const-string v0, "1"

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 125
    :cond_0
    iget v2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->dropped:I

    int-to-float v2, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    iget v4, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->count:I

    int-to-float v4, v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    div-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    :goto_0
    const-string v0, "count"

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->count:I

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 128
    const-string v0, "size"

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->size:I

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 129
    const-string v0, "responseNum"

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->sent:I

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 130
    const-string v0, "interval"

    iget v2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->interval:I

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 131
    const-string v0, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 132
    const-string v0, "timeConsuming"

    iget-wide v2, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->timeConsuming:J

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 133
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 135
    sget-boolean v1, Lcom/tencent/qcloud/network/sonar/utils/SonarLog;->openLog:Z

    if-eqz v1, :cond_1

    .line 136
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLoss()F
    .locals 2

    .line 105
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->count:I

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    return v0

    .line 108
    :cond_0
    iget v1, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->dropped:I

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    return v1
.end method

.method public getResponseNum()I
    .locals 1

    .line 101
    iget v0, p0, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->sent:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 144
    invoke-virtual {p0}, Lcom/tencent/qcloud/network/sonar/ping/PingResult;->encode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
