.class public Lcom/lhzl/sportmodule/database/manager/DaoManager;
.super Ljava/lang/Object;
.source "DaoManager.java"


# static fields
.field private static final DB_NAME:Ljava/lang/String; = "sport_db"

.field private static mInstance:Lcom/lhzl/sportmodule/database/manager/DaoManager;


# instance fields
.field private daoMaster:Lcom/lhzl/sportmodule/database/bean/DaoMaster;

.field private daoSession:Lcom/lhzl/sportmodule/database/bean/DaoSession;

.field private devOpenHelper:Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    sget-object v0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->mInstance:Lcom/lhzl/sportmodule/database/manager/DaoManager;

    if-nez v0, :cond_0

    .line 32
    new-instance v0, Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;

    invoke-static {}, Lcom/lhzl/sportmodule/SportConfigure;->getInstance()Lcom/lhzl/sportmodule/SportConfigure;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/SportConfigure;->getContext()Landroid/app/Application;

    move-result-object v1

    const-string/jumbo v2, "sport_db"

    invoke-direct {v0, v1, v2}, Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->devOpenHelper:Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;

    .line 33
    new-instance v0, Lcom/lhzl/sportmodule/database/bean/DaoMaster;

    iget-object v1, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->devOpenHelper:Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;

    invoke-virtual {v1}, Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/lhzl/sportmodule/database/bean/DaoMaster;-><init>(Landroid/database/sqlite/SQLiteDatabase;)V

    iput-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->daoMaster:Lcom/lhzl/sportmodule/database/bean/DaoMaster;

    .line 34
    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/DaoMaster;->newSession()Lcom/lhzl/sportmodule/database/bean/DaoSession;

    move-result-object v0

    iput-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->daoSession:Lcom/lhzl/sportmodule/database/bean/DaoSession;

    :cond_0
    return-void
.end method

.method private closeDaoSession()V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->daoSession:Lcom/lhzl/sportmodule/database/bean/DaoSession;

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/bean/DaoSession;->clear()V

    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->daoSession:Lcom/lhzl/sportmodule/database/bean/DaoSession;

    :cond_0
    return-void
.end method

.method private closeHelper()V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->devOpenHelper:Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {v0}, Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;->close()V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->devOpenHelper:Lcom/lhzl/sportmodule/database/dao/MyOpenHelper;

    :cond_0
    return-void
.end method

.method public static getInstance()Lcom/lhzl/sportmodule/database/manager/DaoManager;
    .locals 2

    .line 20
    sget-object v0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->mInstance:Lcom/lhzl/sportmodule/database/manager/DaoManager;

    if-nez v0, :cond_1

    .line 21
    const-class v0, Lcom/lhzl/sportmodule/database/manager/DaoManager;

    monitor-enter v0

    .line 22
    :try_start_0
    sget-object v1, Lcom/lhzl/sportmodule/database/manager/DaoManager;->mInstance:Lcom/lhzl/sportmodule/database/manager/DaoManager;

    if-nez v1, :cond_0

    .line 23
    new-instance v1, Lcom/lhzl/sportmodule/database/manager/DaoManager;

    invoke-direct {v1}, Lcom/lhzl/sportmodule/database/manager/DaoManager;-><init>()V

    sput-object v1, Lcom/lhzl/sportmodule/database/manager/DaoManager;->mInstance:Lcom/lhzl/sportmodule/database/manager/DaoManager;

    .line 25
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 27
    :cond_1
    :goto_0
    sget-object v0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->mInstance:Lcom/lhzl/sportmodule/database/manager/DaoManager;

    return-object v0
.end method


# virtual methods
.method public closeConnection()V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/lhzl/sportmodule/database/manager/DaoManager;->closeHelper()V

    .line 54
    invoke-direct {p0}, Lcom/lhzl/sportmodule/database/manager/DaoManager;->closeDaoSession()V

    return-void
.end method

.method public getDaoMaster()Lcom/lhzl/sportmodule/database/bean/DaoMaster;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->daoMaster:Lcom/lhzl/sportmodule/database/bean/DaoMaster;

    return-object v0
.end method

.method public getDaoSession()Lcom/lhzl/sportmodule/database/bean/DaoSession;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/manager/DaoManager;->daoSession:Lcom/lhzl/sportmodule/database/bean/DaoSession;

    return-object v0
.end method

.method public setDebug()V
    .locals 1

    const/4 v0, 0x1

    .line 40
    sput-boolean v0, Lorg/greenrobot/greendao/query/QueryBuilder;->LOG_SQL:Z

    .line 41
    sput-boolean v0, Lorg/greenrobot/greendao/query/QueryBuilder;->LOG_VALUES:Z

    return-void
.end method
