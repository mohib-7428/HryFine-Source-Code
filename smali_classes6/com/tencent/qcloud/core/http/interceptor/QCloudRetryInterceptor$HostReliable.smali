.class Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;
.super Ljava/lang/Object;
.source "QCloudRetryInterceptor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HostReliable"
.end annotation


# static fields
.field private static final defaultReliable:I = 0x2


# instance fields
.field private final host:Ljava/lang/String;

.field private final maxReliable:I

.field private final minReliable:I

.field private reliable:I

.field private final resetPeriod:J


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 7

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 84
    iput v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->maxReliable:I

    const/4 v0, 0x0

    .line 85
    iput v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->minReliable:I

    const-wide/32 v0, 0x493e0

    .line 87
    iput-wide v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->resetPeriod:J

    .line 94
    iput-object p1, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->host:Ljava/lang/String;

    const/4 v0, 0x2

    .line 95
    iput v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I

    .line 96
    new-instance v2, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable$1;

    invoke-direct {v2, p0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable$1;-><init>(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)V

    .line 102
    new-instance v1, Ljava/util/Timer;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "reliable"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/util/Timer;-><init>(Ljava/lang/String;)V

    const-wide/32 v3, 0x493e0

    const-wide/32 v5, 0x493e0

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$1;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->increaseReliable()V

    return-void
.end method

.method static synthetic access$200(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->decreaseReliable()V

    return-void
.end method

.method static synthetic access$300(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)I
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->getReliable()I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->resetReliable()V

    return-void
.end method

.method private declared-synchronized decreaseReliable()V
    .locals 1

    monitor-enter p0

    .line 114
    :try_start_0
    iget v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 115
    iput v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized getReliable()I
    .locals 1

    monitor-enter p0

    .line 120
    :try_start_0
    iget v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized increaseReliable()V
    .locals 2

    monitor-enter p0

    .line 107
    :try_start_0
    iget v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 108
    iput v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized resetReliable()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x2

    .line 128
    :try_start_0
    iput v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private declared-synchronized zeroReliable()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 124
    :try_start_0
    iput v0, p0, Lcom/tencent/qcloud/core/http/interceptor/QCloudRetryInterceptor$HostReliable;->reliable:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
