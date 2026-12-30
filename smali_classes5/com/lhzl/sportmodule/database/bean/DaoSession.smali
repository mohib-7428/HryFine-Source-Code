.class public Lcom/lhzl/sportmodule/database/bean/DaoSession;
.super Lorg/greenrobot/greendao/AbstractDaoSession;
.source "DaoSession.java"


# instance fields
.field private final sportDataBeanDao:Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;

.field private final sportDataBeanDaoConfig:Lorg/greenrobot/greendao/internal/DaoConfig;

.field private final sportStatisticsBeanDao:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;

.field private final sportStatisticsBeanDaoConfig:Lorg/greenrobot/greendao/internal/DaoConfig;


# direct methods
.method public constructor <init>(Lorg/greenrobot/greendao/database/Database;Lorg/greenrobot/greendao/identityscope/IdentityScopeType;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/greenrobot/greendao/database/Database;",
            "Lorg/greenrobot/greendao/identityscope/IdentityScopeType;",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lorg/greenrobot/greendao/AbstractDao<",
            "**>;>;",
            "Lorg/greenrobot/greendao/internal/DaoConfig;",
            ">;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1}, Lorg/greenrobot/greendao/AbstractDaoSession;-><init>(Lorg/greenrobot/greendao/database/Database;)V

    .line 36
    const-class p1, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/greenrobot/greendao/internal/DaoConfig;

    invoke-virtual {p1}, Lorg/greenrobot/greendao/internal/DaoConfig;->clone()Lorg/greenrobot/greendao/internal/DaoConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportDataBeanDaoConfig:Lorg/greenrobot/greendao/internal/DaoConfig;

    .line 37
    invoke-virtual {p1, p2}, Lorg/greenrobot/greendao/internal/DaoConfig;->initIdentityScope(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)V

    .line 39
    const-class v0, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/greenrobot/greendao/internal/DaoConfig;

    invoke-virtual {p3}, Lorg/greenrobot/greendao/internal/DaoConfig;->clone()Lorg/greenrobot/greendao/internal/DaoConfig;

    move-result-object p3

    iput-object p3, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportStatisticsBeanDaoConfig:Lorg/greenrobot/greendao/internal/DaoConfig;

    .line 40
    invoke-virtual {p3, p2}, Lorg/greenrobot/greendao/internal/DaoConfig;->initIdentityScope(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)V

    .line 42
    new-instance p2, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;

    invoke-direct {p2, p1, p0}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;-><init>(Lorg/greenrobot/greendao/internal/DaoConfig;Lcom/lhzl/sportmodule/database/bean/DaoSession;)V

    iput-object p2, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportDataBeanDao:Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;

    .line 43
    new-instance p1, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;

    invoke-direct {p1, p3, p0}, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;-><init>(Lorg/greenrobot/greendao/internal/DaoConfig;Lcom/lhzl/sportmodule/database/bean/DaoSession;)V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportStatisticsBeanDao:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;

    .line 45
    const-class p3, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p0, p3, p2}, Lcom/lhzl/sportmodule/database/bean/DaoSession;->registerDao(Ljava/lang/Class;Lorg/greenrobot/greendao/AbstractDao;)V

    .line 46
    const-class p2, Lcom/lhzl/sportmodule/database/bean/SportStatisticsBean;

    invoke-virtual {p0, p2, p1}, Lcom/lhzl/sportmodule/database/bean/DaoSession;->registerDao(Ljava/lang/Class;Lorg/greenrobot/greendao/AbstractDao;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportDataBeanDaoConfig:Lorg/greenrobot/greendao/internal/DaoConfig;

    invoke-virtual {v0}, Lorg/greenrobot/greendao/internal/DaoConfig;->clearIdentityScope()V

    .line 51
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportStatisticsBeanDaoConfig:Lorg/greenrobot/greendao/internal/DaoConfig;

    invoke-virtual {v0}, Lorg/greenrobot/greendao/internal/DaoConfig;->clearIdentityScope()V

    return-void
.end method

.method public getSportDataBeanDao()Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportDataBeanDao:Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;

    return-object v0
.end method

.method public getSportStatisticsBeanDao()Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/lhzl/sportmodule/database/bean/DaoSession;->sportStatisticsBeanDao:Lcom/lhzl/sportmodule/database/bean/SportStatisticsBeanDao;

    return-object v0
.end method
