.class public Lcom/tencent/qcloud/core/logger/LogEntity;
.super Ljava/lang/Object;
.source "LogEntity.java"


# instance fields
.field private final category:Lcom/tencent/qcloud/core/logger/LogCategory;

.field private final extras:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final level:Lcom/tencent/qcloud/core/logger/LogLevel;

.field private final message:Ljava/lang/String;

.field private final tag:Ljava/lang/String;

.field private final threadName:Ljava/lang/String;

.field private final throwable:Ljava/lang/Throwable;

.field private final timestamp:J


# direct methods
.method public constructor <init>(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/qcloud/core/logger/LogLevel;",
            "Lcom/tencent/qcloud/core/logger/LogCategory;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Throwable;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->timestamp:J

    .line 47
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->threadName:Ljava/lang/String;

    .line 48
    iput-object p1, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->level:Lcom/tencent/qcloud/core/logger/LogLevel;

    .line 49
    iput-object p2, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->category:Lcom/tencent/qcloud/core/logger/LogCategory;

    .line 50
    iput-object p3, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->tag:Ljava/lang/String;

    .line 51
    iput-object p4, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->message:Ljava/lang/String;

    .line 52
    iput-object p5, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->extras:Ljava/util/Map;

    .line 53
    iput-object p6, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->throwable:Ljava/lang/Throwable;

    return-void
.end method

.method private static timeUtils(JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 161
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    .line 162
    new-instance p0, Ljava/util/GregorianCalendar;

    invoke-direct {p0}, Ljava/util/GregorianCalendar;-><init>()V

    .line 163
    invoke-virtual {p0, v0}, Ljava/util/GregorianCalendar;->setTime(Ljava/util/Date;)V

    .line 164
    new-instance p1, Ljava/text/SimpleDateFormat;

    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {p1, p2, v0}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 165
    invoke-virtual {p0}, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getCategory()Lcom/tencent/qcloud/core/logger/LogCategory;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->category:Lcom/tencent/qcloud/core/logger/LogCategory;

    return-object v0
.end method

.method public getExtras()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->extras:Ljava/util/Map;

    return-object v0
.end method

.method public getLength()J
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->message:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v0, v0, 0x28

    int-to-long v0, v0

    return-wide v0
.end method

.method public getLevel()Lcom/tencent/qcloud/core/logger/LogLevel;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->level:Lcom/tencent/qcloud/core/logger/LogLevel;

    return-object v0
.end method

.method public getLogcatString()Ljava/lang/String;
    .locals 4

    .line 141
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getExtras()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getExtras()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 148
    :cond_0
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getCategory()Lcom/tencent/qcloud/core/logger/LogCategory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/logger/LogCategory;->name()Ljava/lang/String;

    move-result-object v0

    .line 149
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getThreadName()Ljava/lang/String;

    move-result-object v1

    .line 150
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 151
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getExtras()Ljava/util/Map;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 147
    const-string v1, "[%s][%s] %s - %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 143
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getCategory()Lcom/tencent/qcloud/core/logger/LogCategory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/logger/LogCategory;->name()Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getThreadName()Ljava/lang/String;

    move-result-object v1

    .line 145
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/LogEntity;->getMessage()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 142
    const-string v1, "[%s][%s] %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public getThreadName()Ljava/lang/String;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->threadName:Ljava/lang/String;

    return-object v0
.end method

.method public getThrowable()Ljava/lang/Throwable;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->throwable:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getTimestamp()J
    .locals 2

    .line 61
    iget-wide v0, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->timestamp:J

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 126
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->level:Lcom/tencent/qcloud/core/logger/LogLevel;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    iget-wide v1, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->timestamp:J

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    invoke-static {v1, v2, v3}, Lcom/tencent/qcloud/core/logger/LogEntity;->timeUtils(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->threadName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->category:Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->tag:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->extras:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    iget-object v1, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->throwable:Ljava/lang/Throwable;

    if-eqz v1, :cond_0

    .line 133
    const-string v1, " * Exception :\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/tencent/qcloud/core/logger/LogEntity;->throwable:Ljava/lang/Throwable;

    invoke-static {v2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    :cond_0
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
