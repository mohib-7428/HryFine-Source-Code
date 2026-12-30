.class public Lme/panpf/sketch/decode/DecodeTimeAnalyze;
.super Ljava/lang/Object;
.source "DecodeTimeAnalyze.java"


# static fields
.field private static decimalFormat:Ljava/text/DecimalFormat;

.field private static volatile decodeCount:J

.field private static volatile useTimeCount:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized decodeEnd(JLjava/lang/String;Ljava/lang/String;)V
    .locals 6

    monitor-enter p0

    .line 33
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p1

    .line 34
    sget-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decodeCount:J

    const-wide v2, 0x7fffffffffffffffL

    sub-long p1, v2, p1

    const-wide/16 v4, 0x1

    cmp-long p1, p1, v4

    if-ltz p1, :cond_0

    sget-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->useTimeCount:J

    sub-long/2addr v2, p1

    cmp-long p1, v2, v0

    if-gez p1, :cond_1

    :cond_0
    const-wide/16 p1, 0x0

    .line 35
    sput-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decodeCount:J

    .line 36
    sput-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->useTimeCount:J

    .line 38
    :cond_1
    sget-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decodeCount:J

    add-long/2addr p1, v4

    sput-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decodeCount:J

    .line 39
    sget-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->useTimeCount:J

    add-long/2addr p1, v0

    sput-wide p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->useTimeCount:J

    .line 40
    sget-object p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decimalFormat:Ljava/text/DecimalFormat;

    if-nez p1, :cond_2

    .line 41
    new-instance p1, Ljava/text/DecimalFormat;

    const-string p2, "#.##"

    invoke-direct {p1, p2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    sput-object p1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decimalFormat:Ljava/text/DecimalFormat;

    .line 43
    :cond_2
    const-string p1, "decode use time %dms, average %sms. %s"

    .line 44
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    sget-object v0, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decimalFormat:Ljava/text/DecimalFormat;

    sget-wide v1, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->useTimeCount:J

    long-to-double v1, v1

    sget-wide v3, Lme/panpf/sketch/decode/DecodeTimeAnalyze;->decodeCount:J

    long-to-double v3, v3

    div-double/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    filled-new-array {p2, v0, p4}, [Ljava/lang/Object;

    move-result-object p2

    .line 43
    invoke-static {p3, p1, p2}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public decodeStart()J
    .locals 2

    .line 29
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method
