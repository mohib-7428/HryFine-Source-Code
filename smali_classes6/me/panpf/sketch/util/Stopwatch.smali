.class public Lme/panpf/sketch/util/Stopwatch;
.super Ljava/lang/Object;
.source "Stopwatch.java"


# static fields
.field private static instance:Lme/panpf/sketch/util/Stopwatch;


# instance fields
.field private builder:Ljava/lang/StringBuilder;

.field private decimalFormat:Ljava/text/DecimalFormat;

.field private decodeCount:J

.field private lastTime:J

.field private logName:Ljava/lang/String;

.field private startTime:J

.field private useTimeCount:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "#.##"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lme/panpf/sketch/util/Stopwatch;->decimalFormat:Ljava/text/DecimalFormat;

    return-void
.end method

.method public static with()Lme/panpf/sketch/util/Stopwatch;
    .locals 2

    .line 34
    sget-object v0, Lme/panpf/sketch/util/Stopwatch;->instance:Lme/panpf/sketch/util/Stopwatch;

    if-nez v0, :cond_1

    .line 35
    const-class v0, Lme/panpf/sketch/util/Stopwatch;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Lme/panpf/sketch/util/Stopwatch;->instance:Lme/panpf/sketch/util/Stopwatch;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Lme/panpf/sketch/util/Stopwatch;

    invoke-direct {v1}, Lme/panpf/sketch/util/Stopwatch;-><init>()V

    sput-object v1, Lme/panpf/sketch/util/Stopwatch;->instance:Lme/panpf/sketch/util/Stopwatch;

    .line 39
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 41
    :cond_1
    :goto_0
    sget-object v0, Lme/panpf/sketch/util/Stopwatch;->instance:Lme/panpf/sketch/util/Stopwatch;

    return-object v0
.end method


# virtual methods
.method public print(Ljava/lang/String;)V
    .locals 8

    .line 65
    iget-object v0, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_4

    .line 66
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->startTime:J

    sub-long/2addr v0, v2

    .line 68
    iget-object v2, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 69
    iget-object v2, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    const-string v3, ". "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    :cond_0
    iget-object v2, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    const-string v3, "useTime="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    iget-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->decodeCount:J

    const-wide v4, 0x7fffffffffffffffL

    sub-long v2, v4, v2

    const-wide/16 v6, 0x1

    cmp-long v2, v2, v6

    if-ltz v2, :cond_1

    iget-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->useTimeCount:J

    sub-long/2addr v4, v2

    cmp-long v2, v4, v0

    if-gez v2, :cond_2

    :cond_1
    const-wide/16 v2, 0x0

    .line 75
    iput-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->decodeCount:J

    .line 76
    iput-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->useTimeCount:J

    .line 78
    :cond_2
    iget-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->decodeCount:J

    add-long/2addr v2, v6

    iput-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->decodeCount:J

    .line 79
    iget-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->useTimeCount:J

    add-long/2addr v2, v0

    iput-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->useTimeCount:J

    const v0, 0x40002

    .line 81
    invoke-static {v0}, Lme/panpf/sketch/SLog;->isLoggable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 82
    iget-object v0, p0, Lme/panpf/sketch/util/Stopwatch;->logName:Ljava/lang/String;

    iget-object v1, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    .line 83
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lme/panpf/sketch/util/Stopwatch;->decimalFormat:Ljava/text/DecimalFormat;

    iget-wide v3, p0, Lme/panpf/sketch/util/Stopwatch;->useTimeCount:J

    long-to-double v3, v3

    iget-wide v5, p0, Lme/panpf/sketch/util/Stopwatch;->decodeCount:J

    long-to-double v5, v5

    div-double/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 82
    const-string v1, "%s, average=%sms. %s"

    invoke-static {v0, v1, p1}, Lme/panpf/sketch/SLog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_3
    const/4 p1, 0x0

    .line 85
    iput-object p1, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    :cond_4
    return-void
.end method

.method public record(Ljava/lang/String;)V
    .locals 4

    .line 52
    iget-object v0, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_1

    .line 53
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 54
    iget-wide v2, p0, Lme/panpf/sketch/util/Stopwatch;->lastTime:J

    sub-long v2, v0, v2

    .line 55
    iput-wide v0, p0, Lme/panpf/sketch/util/Stopwatch;->lastTime:J

    .line 57
    iget-object v0, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 58
    iget-object v0, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    :cond_0
    iget-object v0, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "ms"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    return-void
.end method

.method public start(Ljava/lang/String;)V
    .locals 2

    .line 45
    iput-object p1, p0, Lme/panpf/sketch/util/Stopwatch;->logName:Ljava/lang/String;

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lme/panpf/sketch/util/Stopwatch;->startTime:J

    .line 47
    iput-wide v0, p0, Lme/panpf/sketch/util/Stopwatch;->lastTime:J

    .line 48
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lme/panpf/sketch/util/Stopwatch;->builder:Ljava/lang/StringBuilder;

    return-void
.end method
