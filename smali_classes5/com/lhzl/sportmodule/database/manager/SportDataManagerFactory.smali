.class public Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;
.super Ljava/lang/Object;
.source "SportDataManagerFactory.java"


# static fields
.field private static mInstance:Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;


# instance fields
.field private sportDataManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

.field private sportStatisticsManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;
    .locals 2

    .line 23
    sget-object v0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->mInstance:Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    if-nez v0, :cond_1

    .line 24
    const-class v0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    monitor-enter v0

    .line 25
    :try_start_0
    sget-object v1, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->mInstance:Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    if-nez v1, :cond_0

    .line 26
    new-instance v1, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    invoke-direct {v1}, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;-><init>()V

    sput-object v1, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->mInstance:Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    .line 28
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 30
    :cond_1
    :goto_0
    sget-object v0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->mInstance:Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized getSportDataManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;
    .locals 2

    monitor-enter p0

    .line 34
    :try_start_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->sportDataManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/DaoManager;->getInstance()Lcom/lhzl/sportmodule/database/manager/DaoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/manager/DaoManager;->getDaoSession()Lcom/lhzl/sportmodule/database/bean/DaoSession;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/DaoSession;->getSportDataBeanDao()Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;-><init>(Lorg/greenrobot/greendao/AbstractDao;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->sportDataManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->sportDataManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportDataManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getSportStatisticsManager()Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->sportStatisticsManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;

    if-nez v0, :cond_0

    .line 42
    new-instance v0, Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;

    invoke-static {}, Lcom/lhzl/sportmodule/database/manager/DaoManager;->getInstance()Lcom/lhzl/sportmodule/database/manager/DaoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/manager/DaoManager;->getDaoSession()Lcom/lhzl/sportmodule/database/bean/DaoSession;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/bean/DaoSession;->getSportStatisticsBeanDao()Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;-><init>(Lorg/greenrobot/greendao/AbstractDao;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->sportStatisticsManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/SportDataManagerFactory;->sportStatisticsManager:Lcom/lhzl/sportmodule/database/manager/benmanager/SportStatisticsManager;

    return-object v0
.end method
