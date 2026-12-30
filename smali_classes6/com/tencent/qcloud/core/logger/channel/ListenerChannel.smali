.class public Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;
.super Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;
.source "ListenerChannel.java"


# instance fields
.field private listener:Lcom/tencent/qcloud/core/logger/channel/CosLogListener;


# direct methods
.method public constructor <init>(Lcom/tencent/qcloud/core/logger/channel/CosLogListener;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/tencent/qcloud/core/logger/channel/BaseLogChannel;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;->listener:Lcom/tencent/qcloud/core/logger/channel/CosLogListener;

    return-void
.end method

.method private isLoggable(Lcom/tencent/qcloud/core/logger/LogEntity;)Z
    .locals 1

    .line 25
    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 26
    :cond_0
    invoke-virtual {p1}, Lcom/tencent/qcloud/core/logger/LogEntity;->getLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object p1

    invoke-virtual {p0}, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;->getMinLevel()Lcom/tencent/qcloud/core/logger/LogLevel;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/tencent/qcloud/core/logger/LogLevel;->isLoggable(Lcom/tencent/qcloud/core/logger/LogLevel;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public getListener()Lcom/tencent/qcloud/core/logger/channel/CosLogListener;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;->listener:Lcom/tencent/qcloud/core/logger/channel/CosLogListener;

    return-object v0
.end method

.method public log(Lcom/tencent/qcloud/core/logger/LogEntity;)V
    .locals 1

    .line 18
    invoke-direct {p0, p1}, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;->isLoggable(Lcom/tencent/qcloud/core/logger/LogEntity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 21
    :cond_0
    iget-object v0, p0, Lcom/tencent/qcloud/core/logger/channel/ListenerChannel;->listener:Lcom/tencent/qcloud/core/logger/channel/CosLogListener;

    invoke-interface {v0, p1}, Lcom/tencent/qcloud/core/logger/channel/CosLogListener;->onLog(Lcom/tencent/qcloud/core/logger/LogEntity;)V

    return-void
.end method
