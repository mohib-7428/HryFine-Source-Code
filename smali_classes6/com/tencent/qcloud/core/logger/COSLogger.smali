.class public Lcom/tencent/qcloud/core/logger/COSLogger;
.super Ljava/lang/Object;
.source "COSLogger.java"


# static fields
.field private static instance:Lcom/tencent/qcloud/core/logger/COSLogger;


# instance fields
.field private appVersion:Ljava/lang/String;

.field private final channels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private deviceID:Ljava/lang/String;

.field private deviceModel:Ljava/lang/String;

.field private extras:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final fileChannel:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

.field private final logcatChannel:Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;

.field private minLevel:Lcom/tencent/qcloud/core/logger/LogLevel;

.field private final sensitivePatterns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(ZZ)V
    .locals 4

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    .line 36
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->sensitivePatterns:Ljava/util/Map;

    .line 40
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->extras:Ljava/util/Map;

    .line 46
    invoke-static {}, Lcom/tencent/qcloud/core/util/ContextHolder;->getAppContext()Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->context:Landroid/content/Context;

    .line 47
    sget-object v3, Lcom/tencent/qcloud/core/logger/LogLevel;->VERBOSE:Lcom/tencent/qcloud/core/logger/LogLevel;

    iput-object v3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->minLevel:Lcom/tencent/qcloud/core/logger/LogLevel;

    .line 49
    new-instance v3, Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;

    invoke-direct {v3}, Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;-><init>()V

    iput-object v3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->logcatChannel:Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;

    .line 50
    invoke-virtual {v3, p1}, Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;->setEnabled(Z)V

    .line 51
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-static {v2}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->getInstance(Landroid/content/Context;)Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    move-result-object p1

    iput-object p1, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->fileChannel:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    .line 53
    invoke-virtual {p1, p2}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->setEnabled(Z)V

    .line 54
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    const-string p1, "(q-ak=)[^&\\\\s]+"

    const-string p2, "$1***"

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    const-string p1, "(x-cos-security-token:\\s*)[^\\s]+"

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static addLogListener(Lcom/tencent/qcloud/core/logger/channel/CosLogListener;)V
    .locals 2

    .line 192
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    new-instance v1, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;

    invoke-direct {v1, p0}, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;-><init>(Lcom/tencent/qcloud/core/logger/channel/CosLogListener;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static addSensitiveRule(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 367
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 370
    :cond_0
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->sensitivePatterns:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public static dProcess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 109
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->DEBUG:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static dProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    .line 116
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->DEBUG:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static varargs dProcess(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 112
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->DEBUG:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object v3, p0

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private desensitize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 387
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 392
    :cond_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->sensitivePatterns:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 393
    iget-object v2, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->sensitivePatterns:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public static enableLogFile(Z)V
    .locals 1

    .line 184
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->fileChannel:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->setEnabled(Z)V

    return-void
.end method

.method public static enableLogcat(Z)V
    .locals 1

    .line 175
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->logcatChannel:Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;->setEnabled(Z)V

    return-void
.end method

.method private static varargs formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 162
    :try_start_0
    array-length v0, p1

    if-lez v0, :cond_0

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 164
    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": !!!! Log format exception: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    :goto_0
    return-object p0
.end method

.method protected static getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;
    .locals 3

    .line 62
    const-class v0, Lcom/tencent/qcloud/core/logger/COSLogger;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lcom/tencent/qcloud/core/logger/COSLogger;->instance:Lcom/tencent/qcloud/core/logger/COSLogger;

    if-nez v1, :cond_0

    .line 64
    new-instance v1, Lcom/tencent/qcloud/core/logger/COSLogger;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Lcom/tencent/qcloud/core/logger/COSLogger;-><init>(ZZ)V

    sput-object v1, Lcom/tencent/qcloud/core/logger/COSLogger;->instance:Lcom/tencent/qcloud/core/logger/COSLogger;

    .line 66
    :cond_0
    sget-object v1, Lcom/tencent/qcloud/core/logger/COSLogger;->instance:Lcom/tencent/qcloud/core/logger/COSLogger;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 67
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static getLogFiles(I)[Ljava/io/File;
    .locals 1

    .line 299
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->fileChannel:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->getLogFilesDesc(I)[Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static getLogRootDir()Ljava/lang/String;
    .locals 1

    .line 307
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->fileChannel:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-virtual {v0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->getLogRootDir()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static iNetwork(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 132
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->NETWORK:Lcom/tencent/qcloud/core/logger/LogCategory;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static varargs iNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 135
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->NETWORK:Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object v3, p0

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static iProbe(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 139
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROBE:Lcom/tencent/qcloud/core/logger/LogCategory;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static iProcess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 120
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static iProcess(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 6

    .line 128
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static varargs iProcess(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 124
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->INFO:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object v3, p0

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static removeLogListener(Lcom/tencent/qcloud/core/logger/channel/CosLogListener;)V
    .locals 3

    .line 200
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;

    .line 201
    instance-of v2, v1, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;

    if-eqz v2, :cond_0

    .line 202
    move-object v2, v1

    check-cast v2, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;

    .line 203
    invoke-virtual {v2}, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;->getListener()Lcom/tencent/qcloud/core/logger/channel/CosLogListener;

    move-result-object v2

    if-ne v2, p0, :cond_0

    .line 204
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object p0

    iget-object p0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public static removeSensitiveRule(Ljava/lang/String;)V
    .locals 1

    .line 378
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->sensitivePatterns:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static setAppVersion(Ljava/lang/String;)V
    .locals 1

    .line 281
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iput-object p0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->appVersion:Ljava/lang/String;

    return-void
.end method

.method public static setCLsChannel(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 316
    invoke-static {}, Lcom/tencent/qcloud/track/service/ClsTrackService;->isInclude()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 319
    new-instance v0, Lcom/tencent/qcloud/track/service/ClsTrackService;

    invoke-direct {v0}, Lcom/tencent/qcloud/track/service/ClsTrackService;-><init>()V

    .line 320
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v1

    iget-object v1, v1, Lcom/tencent/qcloud/core/logger/COSLogger;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p0, p1}, Lcom/tencent/qcloud/track/service/ClsTrackService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    const-string p0, "secretId"

    const-string p1, "secretKey"

    invoke-virtual {v0, p0, p1}, Lcom/tencent/qcloud/track/service/ClsTrackService;->setSecurityCredential(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object p0

    iget-object p0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    new-instance p1, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;

    invoke-direct {p1, v0}, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;-><init>(Lcom/tencent/qcloud/track/service/ClsTrackService;)V

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 317
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Please quote the cls library first: com.tencentcloudapi.cls:tencentcloud-cls-sdk-android:x.x.x"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setCLsChannel(Ljava/lang/String;Ljava/lang/String;Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;)V
    .locals 2

    .line 352
    invoke-static {}, Lcom/tencent/qcloud/track/service/ClsTrackService;->isInclude()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 355
    new-instance v0, Lcom/tencent/qcloud/track/service/ClsTrackService;

    invoke-direct {v0}, Lcom/tencent/qcloud/track/service/ClsTrackService;-><init>()V

    .line 356
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v1

    iget-object v1, v1, Lcom/tencent/qcloud/core/logger/COSLogger;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p0, p1}, Lcom/tencent/qcloud/track/service/ClsTrackService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    invoke-virtual {v0, p2}, Lcom/tencent/qcloud/track/service/ClsTrackService;->setCredentialProvider(Lcom/tencent/qcloud/track/cls/ClsLifecycleCredentialProvider;)V

    .line 358
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object p0

    iget-object p0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    new-instance p1, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;

    invoke-direct {p1, v0}, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;-><init>(Lcom/tencent/qcloud/track/service/ClsTrackService;)V

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 353
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Please quote the cls library first: com.tencentcloudapi.cls:tencentcloud-cls-sdk-android:x.x.x"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setCLsChannel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 335
    invoke-static {}, Lcom/tencent/qcloud/track/service/ClsTrackService;->isInclude()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 338
    new-instance v0, Lcom/tencent/qcloud/track/service/ClsTrackService;

    invoke-direct {v0}, Lcom/tencent/qcloud/track/service/ClsTrackService;-><init>()V

    .line 339
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v1

    iget-object v1, v1, Lcom/tencent/qcloud/core/logger/COSLogger;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p0, p1}, Lcom/tencent/qcloud/track/service/ClsTrackService;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    invoke-virtual {v0, p2, p3}, Lcom/tencent/qcloud/track/service/ClsTrackService;->setSecurityCredential(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object p0

    iget-object p0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    new-instance p1, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;

    invoke-direct {p1, v0}, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;-><init>(Lcom/tencent/qcloud/track/service/ClsTrackService;)V

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 336
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Please quote the cls library first: com.tencentcloudapi.cls:tencentcloud-cls-sdk-android:x.x.x"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setClsMinLevel(Lcom/tencent/qcloud/core/logger/LogLevel;)V
    .locals 3

    .line 244
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;

    .line 245
    instance-of v2, v1, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;

    if-eqz v2, :cond_0

    .line 246
    check-cast v1, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;

    .line 247
    invoke-virtual {v1, p0}, Lcom/tencent/qcloud/core/logger/channel/ClsChannel;->setMinLevel(Lcom/tencent/qcloud/core/logger/LogLevel;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static setDeviceID(Ljava/lang/String;)V
    .locals 1

    .line 265
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iput-object p0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->deviceID:Ljava/lang/String;

    return-void
.end method

.method public static setDeviceModel(Ljava/lang/String;)V
    .locals 1

    .line 273
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iput-object p0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->deviceModel:Ljava/lang/String;

    return-void
.end method

.method public static setExtras(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 257
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iput-object p0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->extras:Ljava/util/Map;

    return-void
.end method

.method public static setFileMinLevel(Lcom/tencent/qcloud/core/logger/LogLevel;)V
    .locals 1

    .line 235
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->fileChannel:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->setMinLevel(Lcom/tencent/qcloud/core/logger/LogLevel;)V

    return-void
.end method

.method public static setLogFileEncryptionKey([B[B)V
    .locals 1

    .line 290
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->fileChannel:Lcom/tencent/qcloud/core/logger/channel/FileChannel;

    invoke-virtual {v0, p0, p1}, Lcom/tencent/qcloud/core/logger/channel/FileChannel;->setEncryptionKey([B[B)V

    return-void
.end method

.method public static setLogcatMinLevel(Lcom/tencent/qcloud/core/logger/LogLevel;)V
    .locals 1

    .line 226
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iget-object v0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->logcatChannel:Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;

    invoke-virtual {v0, p0}, Lcom/tencent/qcloud/core/logger/channel/LogcatChannel;->setMinLevel(Lcom/tencent/qcloud/core/logger/LogLevel;)V

    return-void
.end method

.method public static setMinLevel(Lcom/tencent/qcloud/core/logger/LogLevel;)V
    .locals 1

    .line 217
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    iput-object p0, v0, Lcom/tencent/qcloud/core/logger/COSLogger;->minLevel:Lcom/tencent/qcloud/core/logger/LogLevel;

    return-void
.end method

.method public static wNetwork(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 149
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->WARN:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->NETWORK:Lcom/tencent/qcloud/core/logger/LogCategory;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static varargs wNetwork(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 152
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->WARN:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->NETWORK:Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object v3, p0

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static wProcess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 143
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->WARN:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    const/4 v5, 0x0

    move-object v3, p0

    move-object v4, p1

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static varargs wProcess(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6

    .line 146
    invoke-static {}, Lcom/tencent/qcloud/core/logger/COSLogger;->getInstance()Lcom/tencent/qcloud/core/logger/COSLogger;

    move-result-object v0

    sget-object v1, Lcom/tencent/qcloud/core/logger/LogLevel;->WARN:Lcom/tencent/qcloud/core/logger/LogLevel;

    sget-object v2, Lcom/tencent/qcloud/core/logger/LogCategory;->PROCESS:Lcom/tencent/qcloud/core/logger/LogCategory;

    invoke-static {p1, p2}, Lcom/tencent/qcloud/core/logger/COSLogger;->formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move-object v3, p0

    invoke-virtual/range {v0 .. v5}, Lcom/tencent/qcloud/core/logger/COSLogger;->log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public log(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 7

    .line 72
    :try_start_0
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 74
    :cond_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 75
    const-string p3, "COSLogger"

    :cond_1
    move-object v3, p3

    .line 79
    invoke-direct {p0, p4}, Lcom/tencent/qcloud/core/logger/COSLogger;->desensitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 81
    iget-object p3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->extras:Ljava/util/Map;

    const-string p4, "qcloud_platform"

    const-string v0, "Android"

    invoke-interface {p3, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    iget-object p3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->deviceID:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 83
    iget-object p3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->extras:Ljava/util/Map;

    const-string p4, "deviceID"

    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->deviceID:Ljava/lang/String;

    invoke-interface {p3, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :cond_2
    iget-object p3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->deviceModel:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_3

    .line 86
    iget-object p3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->extras:Ljava/util/Map;

    const-string p4, "deviceModel"

    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->deviceModel:Ljava/lang/String;

    invoke-interface {p3, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    :cond_3
    iget-object p3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->appVersion:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_4

    .line 89
    iget-object p3, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->extras:Ljava/util/Map;

    const-string p4, "appVersion"

    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->appVersion:Ljava/lang/String;

    invoke-interface {p3, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    :cond_4
    new-instance p3, Lcom/tencent/qcloud/core/logger/LogEntity;

    iget-object v5, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->extras:Ljava/util/Map;

    move-object v0, p3

    move-object v1, p1

    move-object v2, p2

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/tencent/qcloud/core/logger/LogEntity;-><init>(Lcom/tencent/qcloud/core/logger/LogLevel;Lcom/tencent/qcloud/core/logger/LogCategory;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/Throwable;)V

    .line 93
    iget-object p2, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->channels:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_7

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;

    .line 94
    invoke-virtual {p4}, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;->isEnabled()Z

    move-result p5

    if-eqz p5, :cond_5

    .line 96
    invoke-virtual {p4}, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;->getMinLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object p5

    if-eqz p5, :cond_6

    goto :goto_1

    .line 97
    :cond_6
    iget-object p5, p0, Lcom/tencent/qcloud/core/logger/COSLogger;->minLevel:Lcom/tencent/qcloud/core/logger/LogLevel;

    .line 98
    :goto_1
    invoke-virtual {p1, p5}, Lcom/tencent/qcloud/core/logger/LogLevel;->isLoggable(Lcom/tencent/qcloud/core/logger/LogLevel;)Z

    move-result p5

    if-eqz p5, :cond_5

    .line 99
    invoke-virtual {p4, p3}, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;->log(Lcom/tencent/qcloud/core/logger/LogEntity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 104
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_7
    return-void
.end method
