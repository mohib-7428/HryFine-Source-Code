.class public Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;
.super Lorg/greenrobot/greendao/AbstractDao;
.source "SportDataBeanDao.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao$Properties;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/greenrobot/greendao/AbstractDao<",
        "Lcom/lhzl/sportmodule/database/bean/SportDataBean;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field public static final TABLENAME:Ljava/lang/String; = "SPORT_DATA_BEAN"


# instance fields
.field private final cadenceListConverter:Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

.field private final climbListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

.field private final paceListConverter:Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

.field private final pathLinePointListConverter:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

.field private final speedListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

.field private final strideListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;


# direct methods
.method public constructor <init>(Lorg/greenrobot/greendao/internal/DaoConfig;)V
    .locals 0

    .line 77
    invoke-direct {p0, p1}, Lorg/greenrobot/greendao/AbstractDao;-><init>(Lorg/greenrobot/greendao/internal/DaoConfig;)V

    .line 69
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->pathLinePointListConverter:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    .line 70
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->cadenceListConverter:Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    .line 71
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->strideListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    .line 72
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->climbListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    .line 73
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->paceListConverter:Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    .line 74
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->speedListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    return-void
.end method

.method public constructor <init>(Lorg/greenrobot/greendao/internal/DaoConfig;Lcom/lhzl/sportmodule/database/bean/DaoSession;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2}, Lorg/greenrobot/greendao/AbstractDao;-><init>(Lorg/greenrobot/greendao/internal/DaoConfig;Lorg/greenrobot/greendao/AbstractDaoSession;)V

    .line 69
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->pathLinePointListConverter:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    .line 70
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->cadenceListConverter:Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    .line 71
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->strideListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    .line 72
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->climbListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    .line 73
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->paceListConverter:Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    .line 74
    new-instance p1, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-direct {p1}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;-><init>()V

    iput-object p1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->speedListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    return-void
.end method

.method public static createTable(Lorg/greenrobot/greendao/database/Database;Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 86
    const-string p1, "IF NOT EXISTS "

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 87
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CREATE TABLE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"SPORT_DATA_BEAN\" (\"_id\" INTEGER PRIMARY KEY AUTOINCREMENT ,\"USER_ID\" TEXT,\"DATE\" TEXT,\"MAC\" TEXT,\"IS_END\" INTEGER NOT NULL ,\"SPORT_MODE\" INTEGER NOT NULL ,\"DISTANCE\" REAL NOT NULL ,\"STEP\" INTEGER NOT NULL ,\"CLIMB\" REAL NOT NULL ,\"START_TIME\" INTEGER NOT NULL ,\"END_TIME\" INTEGER NOT NULL ,\"DURATION\" INTEGER NOT NULL ,\"START_POINT\" TEXT,\"END_POINT\" TEXT,\"PATH_LINE_POINT_LIST\" TEXT,\"CALORIE\" INTEGER NOT NULL ,\"SPEED\" REAL NOT NULL ,\"PACE\" REAL NOT NULL ,\"PACE_FASTEST\" REAL NOT NULL ,\"PACE_SLOWEST\" REAL NOT NULL ,\"AVERAGE_CADENCE\" INTEGER NOT NULL ,\"AVERAGE_STRIDE\" INTEGER NOT NULL ,\"FASTEST_SPEED\" REAL NOT NULL ,\"CADENCE_LIST\" TEXT,\"STRIDE_LIST\" TEXT,\"CLIMB_LIST\" TEXT,\"PACE_LIST\" TEXT,\"SPEED_LIST\" TEXT,\"SOUTHWEST_LAT\" REAL NOT NULL ,\"SOUTHWEST_LNG\" REAL NOT NULL ,\"NORTHEAST_LAT\" REAL NOT NULL ,\"NORTHEAST_LNG\" REAL NOT NULL ,\"DURATION5_KM\" INTEGER NOT NULL ,\"DURATION10_KM\" INTEGER NOT NULL ,\"DURATION21_KM\" INTEGER NOT NULL ,\"DURATION42_KM\" INTEGER NOT NULL );"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/greenrobot/greendao/database/Database;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public static dropTable(Lorg/greenrobot/greendao/database/Database;Z)V
    .locals 2

    .line 128
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DROP TABLE "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string p1, "IF EXISTS "

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"SPORT_DATA_BEAN\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 129
    invoke-interface {p0, p1}, Lorg/greenrobot/greendao/database/Database;->execSQL(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected final bindValues(Landroid/database/sqlite/SQLiteStatement;Lcom/lhzl/sportmodule/database/bean/SportDataBean;)V
    .locals 4

    .line 223
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteStatement;->clearBindings()V

    .line 225
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 227
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 230
    :cond_0
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getUserId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    .line 232
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 235
    :cond_1
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x3

    .line 237
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 240
    :cond_2
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getMac()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x4

    .line 242
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 244
    :cond_3
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getIsEnd()Z

    move-result v0

    if-eqz v0, :cond_4

    const-wide/16 v0, 0x1

    goto :goto_0

    :cond_4
    const-wide/16 v0, 0x0

    :goto_0
    const/4 v2, 0x5

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 245
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSportMode()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x6

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x7

    .line 246
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDistance()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 247
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStep()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x8

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x9

    .line 248
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimb()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0xa

    .line 249
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartTime()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xb

    .line 250
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getEndTime()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0xc

    .line 251
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 253
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartPoint()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    const/16 v1, 0xd

    .line 255
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 258
    :cond_5
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getEndPoint()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const/16 v1, 0xe

    .line 260
    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 263
    :cond_6
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 265
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->pathLinePointListConverter:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf

    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 267
    :cond_7
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCalorie()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x10

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x11

    .line 268
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeed()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x12

    .line 269
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPace()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x13

    .line 270
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceFastest()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x14

    .line 271
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceSlowest()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 272
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getAverageCadence()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x15

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 273
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getAverageStride()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x16

    invoke-virtual {p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x17

    .line 274
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getFastestSpeed()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    .line 276
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCadenceList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 278
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->cadenceListConverter:Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x18

    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 281
    :cond_8
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStrideList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 283
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->strideListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x19

    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 286
    :cond_9
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimbList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 288
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->climbListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1a

    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 291
    :cond_a
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 293
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->paceListConverter:Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1b

    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 296
    :cond_b
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeedList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 298
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->speedListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1c

    invoke-virtual {p1, v1, v0}, Landroid/database/sqlite/SQLiteStatement;->bindString(ILjava/lang/String;)V

    :cond_c
    const/16 v0, 0x1d

    .line 300
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSouthwestLat()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x1e

    .line 301
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSouthwestLng()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x1f

    .line 302
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getNortheastLat()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x20

    .line 303
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getNortheastLng()D

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindDouble(ID)V

    const/16 v0, 0x21

    .line 304
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration5Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x22

    .line 305
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration10Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x23

    .line 306
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration21Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    const/16 v0, 0x24

    .line 307
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration42Km()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method protected bridge synthetic bindValues(Landroid/database/sqlite/SQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 22
    check-cast p2, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->bindValues(Landroid/database/sqlite/SQLiteStatement;Lcom/lhzl/sportmodule/database/bean/SportDataBean;)V

    return-void
.end method

.method protected final bindValues(Lorg/greenrobot/greendao/database/DatabaseStatement;Lcom/lhzl/sportmodule/database/bean/SportDataBean;)V
    .locals 4

    .line 134
    invoke-interface {p1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->clearBindings()V

    .line 136
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getId()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 138
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {p1, v1, v2, v3}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 141
    :cond_0
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getUserId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    .line 143
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 146
    :cond_1
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x3

    .line 148
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 151
    :cond_2
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getMac()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v1, 0x4

    .line 153
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 155
    :cond_3
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getIsEnd()Z

    move-result v0

    if-eqz v0, :cond_4

    const-wide/16 v0, 0x1

    goto :goto_0

    :cond_4
    const-wide/16 v0, 0x0

    :goto_0
    const/4 v2, 0x5

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 156
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSportMode()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x6

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/4 v0, 0x7

    .line 157
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDistance()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 158
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStep()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x8

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0x9

    .line 159
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimb()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0xa

    .line 160
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartTime()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0xb

    .line 161
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getEndTime()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0xc

    .line 162
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 164
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStartPoint()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    const/16 v1, 0xd

    .line 166
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 169
    :cond_5
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getEndPoint()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    const/16 v1, 0xe

    .line 171
    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 174
    :cond_6
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPathLinePointList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 176
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->pathLinePointListConverter:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xf

    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 178
    :cond_7
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCalorie()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x10

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0x11

    .line 179
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeed()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x12

    .line 180
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPace()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x13

    .line 181
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceFastest()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x14

    .line 182
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceSlowest()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 183
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getAverageCadence()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x15

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    .line 184
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getAverageStride()I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x16

    invoke-interface {p1, v2, v0, v1}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0x17

    .line 185
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getFastestSpeed()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    .line 187
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getCadenceList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 189
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->cadenceListConverter:Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x18

    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 192
    :cond_8
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getStrideList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 194
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->strideListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x19

    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 197
    :cond_9
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getClimbList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 199
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->climbListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1a

    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 202
    :cond_a
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getPaceList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 204
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->paceListConverter:Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1b

    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    .line 207
    :cond_b
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSpeedList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 209
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->speedListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToDatabaseValue(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1c

    invoke-interface {p1, v1, v0}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindString(ILjava/lang/String;)V

    :cond_c
    const/16 v0, 0x1d

    .line 211
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSouthwestLat()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x1e

    .line 212
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getSouthwestLng()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x1f

    .line 213
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getNortheastLat()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x20

    .line 214
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getNortheastLng()D

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindDouble(ID)V

    const/16 v0, 0x21

    .line 215
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration5Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0x22

    .line 216
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration10Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0x23

    .line 217
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration21Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    const/16 v0, 0x24

    .line 218
    invoke-virtual {p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getDuration42Km()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Lorg/greenrobot/greendao/database/DatabaseStatement;->bindLong(IJ)V

    return-void
.end method

.method protected bridge synthetic bindValues(Lorg/greenrobot/greendao/database/DatabaseStatement;Ljava/lang/Object;)V
    .locals 0

    .line 22
    check-cast p2, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->bindValues(Lorg/greenrobot/greendao/database/DatabaseStatement;Lcom/lhzl/sportmodule/database/bean/SportDataBean;)V

    return-void
.end method

.method public getKey(Lcom/lhzl/sportmodule/database/bean/SportDataBean;)Ljava/lang/Long;
    .locals 0

    if-eqz p1, :cond_0

    .line 407
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getId()Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic getKey(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 22
    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->getKey(Lcom/lhzl/sportmodule/database/bean/SportDataBean;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hasKey(Lcom/lhzl/sportmodule/database/bean/SportDataBean;)Z
    .locals 0

    .line 415
    invoke-virtual {p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->getId()Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public bridge synthetic hasKey(Ljava/lang/Object;)Z
    .locals 0

    .line 22
    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p0, p1}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->hasKey(Lcom/lhzl/sportmodule/database/bean/SportDataBean;)Z

    move-result p1

    return p1
.end method

.method protected final isEntityUpdateable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public readEntity(Landroid/database/Cursor;I)Lcom/lhzl/sportmodule/database/bean/SportDataBean;
    .locals 60

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 317
    new-instance v57, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    .line 318
    invoke-interface/range {p1 .. p2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    invoke-interface/range {p1 .. p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-object v4, v2

    :goto_0
    add-int/lit8 v2, p2, 0x1

    .line 319
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    :goto_1
    add-int/lit8 v2, p2, 0x2

    .line 320
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v6, 0x0

    goto :goto_2

    :cond_2
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    :goto_2
    add-int/lit8 v2, p2, 0x3

    .line 321
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v7, 0x0

    goto :goto_3

    :cond_3
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object v7, v2

    :goto_3
    add-int/lit8 v2, p2, 0x4

    .line 322
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getShort(I)S

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    :goto_4
    move v8, v2

    add-int/lit8 v2, p2, 0x5

    .line 323
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    add-int/lit8 v2, p2, 0x6

    .line 324
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v10

    add-int/lit8 v2, p2, 0x7

    .line 325
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    add-int/lit8 v2, p2, 0x8

    .line 326
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v13

    add-int/lit8 v2, p2, 0x9

    .line 327
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    add-int/lit8 v2, p2, 0xa

    .line 328
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    add-int/lit8 v2, p2, 0xb

    .line 329
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    add-int/lit8 v2, p2, 0xc

    .line 330
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v21

    if-eqz v21, :cond_5

    const/16 v21, 0x0

    goto :goto_5

    :cond_5
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v21, v2

    :goto_5
    add-int/lit8 v2, p2, 0xd

    .line 331
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v22

    if-eqz v22, :cond_6

    const/16 v22, 0x0

    goto :goto_6

    :cond_6
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v22, v2

    :goto_6
    add-int/lit8 v2, p2, 0xe

    .line 332
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v23

    if-eqz v23, :cond_7

    const/16 v24, 0x0

    goto :goto_7

    :cond_7
    iget-object v3, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->pathLinePointListConverter:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v24, v2

    :goto_7
    add-int/lit8 v2, p2, 0xf

    .line 333
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    add-int/lit8 v2, p2, 0x10

    .line 334
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v26

    add-int/lit8 v2, p2, 0x11

    .line 335
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v28

    add-int/lit8 v2, p2, 0x12

    .line 336
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v30

    add-int/lit8 v2, p2, 0x13

    .line 337
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v32

    add-int/lit8 v2, p2, 0x14

    .line 338
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v34

    add-int/lit8 v2, p2, 0x15

    .line 339
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v35

    add-int/lit8 v2, p2, 0x16

    .line 340
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v36

    add-int/lit8 v2, p2, 0x17

    .line 341
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_8

    const/16 v38, 0x0

    goto :goto_8

    :cond_8
    iget-object v3, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->cadenceListConverter:Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v38, v2

    :goto_8
    add-int/lit8 v2, p2, 0x18

    .line 342
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_9

    const/16 v39, 0x0

    goto :goto_9

    :cond_9
    iget-object v3, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->strideListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v39, v2

    :goto_9
    add-int/lit8 v2, p2, 0x19

    .line 343
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_a

    const/16 v40, 0x0

    goto :goto_a

    :cond_a
    iget-object v3, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->climbListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v40, v2

    :goto_a
    add-int/lit8 v2, p2, 0x1a

    .line 344
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_b

    const/16 v58, 0x0

    goto :goto_b

    :cond_b
    iget-object v3, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->paceListConverter:Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v58, v2

    :goto_b
    add-int/lit8 v2, p2, 0x1b

    .line 345
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_c

    const/16 v59, 0x0

    goto :goto_c

    :cond_c
    iget-object v3, v0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->speedListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    move-object/from16 v59, v2

    :goto_c
    add-int/lit8 v2, p2, 0x1c

    .line 346
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v41

    add-int/lit8 v2, p2, 0x1d

    .line 347
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v43

    add-int/lit8 v2, p2, 0x1e

    .line 348
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v45

    add-int/lit8 v2, p2, 0x1f

    .line 349
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v47

    add-int/lit8 v2, p2, 0x20

    .line 350
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v49

    add-int/lit8 v2, p2, 0x21

    .line 351
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v51

    add-int/lit8 v2, p2, 0x22

    .line 352
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v53

    add-int/lit8 v2, p2, 0x23

    .line 353
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v55

    move-object/from16 v2, v57

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move v7, v8

    move v8, v9

    move-wide v9, v10

    move v11, v12

    move-wide v12, v13

    move-wide v14, v15

    move-wide/from16 v16, v17

    move-wide/from16 v18, v19

    move-object/from16 v20, v21

    move-object/from16 v21, v22

    move-object/from16 v22, v24

    move/from16 v23, v25

    move-wide/from16 v24, v26

    move-wide/from16 v26, v28

    move-wide/from16 v28, v30

    move-wide/from16 v30, v32

    move/from16 v32, v34

    move/from16 v33, v35

    move-wide/from16 v34, v36

    move-object/from16 v36, v38

    move-object/from16 v37, v39

    move-object/from16 v38, v40

    move-object/from16 v39, v58

    move-object/from16 v40, v59

    invoke-direct/range {v2 .. v56}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;-><init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIDIDJJJLjava/lang/String;Ljava/lang/String;Ljava/util/List;IDDDDIIDLjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;DDDDJJJJ)V

    return-object v57
.end method

.method public bridge synthetic readEntity(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->readEntity(Landroid/database/Cursor;I)Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    move-result-object p1

    return-object p1
.end method

.method public readEntity(Landroid/database/Cursor;Lcom/lhzl/sportmodule/database/bean/SportDataBean;I)V
    .locals 4

    .line 360
    invoke-interface {p1, p3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    :goto_0
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setId(Ljava/lang/Long;)V

    add-int/lit8 v0, p3, 0x1

    .line 361
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, v1

    goto :goto_1

    :cond_1
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setUserId(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x2

    .line 362
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v0, v1

    goto :goto_2

    :cond_2
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDate(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x3

    .line 363
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v0, v1

    goto :goto_3

    :cond_3
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setMac(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0x4

    .line 364
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getShort(I)S

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setIsEnd(Z)V

    add-int/lit8 v0, p3, 0x5

    .line 365
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSportMode(I)V

    add-int/lit8 v0, p3, 0x6

    .line 366
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDistance(D)V

    add-int/lit8 v0, p3, 0x7

    .line 367
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStep(I)V

    add-int/lit8 v0, p3, 0x8

    .line 368
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setClimb(D)V

    add-int/lit8 v0, p3, 0x9

    .line 369
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStartTime(J)V

    add-int/lit8 v0, p3, 0xa

    .line 370
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setEndTime(J)V

    add-int/lit8 v0, p3, 0xb

    .line 371
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration(J)V

    add-int/lit8 v0, p3, 0xc

    .line 372
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object v0, v1

    goto :goto_5

    :cond_5
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_5
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStartPoint(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0xd

    .line 373
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v0, v1

    goto :goto_6

    :cond_6
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setEndPoint(Ljava/lang/String;)V

    add-int/lit8 v0, p3, 0xe

    .line 374
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_7

    move-object v0, v1

    goto :goto_7

    :cond_7
    iget-object v2, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->pathLinePointListConverter:Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/lhzl/sportmodule/database/converter/SportDataLineListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :goto_7
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPathLinePointList(Ljava/util/List;)V

    add-int/lit8 v0, p3, 0xf

    .line 375
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setCalorie(I)V

    add-int/lit8 v0, p3, 0x10

    .line 376
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSpeed(D)V

    add-int/lit8 v0, p3, 0x11

    .line 377
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPace(D)V

    add-int/lit8 v0, p3, 0x12

    .line 378
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPaceFastest(D)V

    add-int/lit8 v0, p3, 0x13

    .line 379
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPaceSlowest(D)V

    add-int/lit8 v0, p3, 0x14

    .line 380
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setAverageCadence(I)V

    add-int/lit8 v0, p3, 0x15

    .line 381
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setAverageStride(I)V

    add-int/lit8 v0, p3, 0x16

    .line 382
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setFastestSpeed(D)V

    add-int/lit8 v0, p3, 0x17

    .line 383
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_8

    move-object v0, v1

    goto :goto_8

    :cond_8
    iget-object v2, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->cadenceListConverter:Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/lhzl/sportmodule/database/converter/SportChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :goto_8
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setCadenceList(Ljava/util/List;)V

    add-int/lit8 v0, p3, 0x18

    .line 384
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_9

    move-object v0, v1

    goto :goto_9

    :cond_9
    iget-object v2, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->strideListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :goto_9
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setStrideList(Ljava/util/List;)V

    add-int/lit8 v0, p3, 0x19

    .line 385
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_a

    move-object v0, v1

    goto :goto_a

    :cond_a
    iget-object v2, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->climbListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :goto_a
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setClimbList(Ljava/util/List;)V

    add-int/lit8 v0, p3, 0x1a

    .line 386
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_b

    move-object v0, v1

    goto :goto_b

    :cond_b
    iget-object v2, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->paceListConverter:Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/lhzl/sportmodule/database/converter/SportPaceListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :goto_b
    invoke-virtual {p2, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setPaceList(Ljava/util/List;)V

    add-int/lit8 v0, p3, 0x1b

    .line 387
    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_c

    :cond_c
    iget-object v1, p0, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->speedListConverter:Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/lhzl/sportmodule/database/converter/SportDoubleChartListConverter;->convertToEntityProperty(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    :goto_c
    invoke-virtual {p2, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSpeedList(Ljava/util/List;)V

    add-int/lit8 v0, p3, 0x1c

    .line 388
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSouthwestLat(D)V

    add-int/lit8 v0, p3, 0x1d

    .line 389
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setSouthwestLng(D)V

    add-int/lit8 v0, p3, 0x1e

    .line 390
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setNortheastLat(D)V

    add-int/lit8 v0, p3, 0x1f

    .line 391
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setNortheastLng(D)V

    add-int/lit8 v0, p3, 0x20

    .line 392
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration5Km(J)V

    add-int/lit8 v0, p3, 0x21

    .line 393
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration10Km(J)V

    add-int/lit8 v0, p3, 0x22

    .line 394
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration21Km(J)V

    add-int/lit8 p3, p3, 0x23

    .line 395
    invoke-interface {p1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setDuration42Km(J)V

    return-void
.end method

.method public bridge synthetic readEntity(Landroid/database/Cursor;Ljava/lang/Object;I)V
    .locals 0

    .line 22
    check-cast p2, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->readEntity(Landroid/database/Cursor;Lcom/lhzl/sportmodule/database/bean/SportDataBean;I)V

    return-void
.end method

.method public readKey(Landroid/database/Cursor;I)Ljava/lang/Long;
    .locals 1

    .line 312
    invoke-interface {p1, p2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public bridge synthetic readKey(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 0

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->readKey(Landroid/database/Cursor;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected final updateKeyAfterInsert(Lcom/lhzl/sportmodule/database/bean/SportDataBean;J)Ljava/lang/Long;
    .locals 1

    .line 400
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lhzl/sportmodule/database/bean/SportDataBean;->setId(Ljava/lang/Long;)V

    .line 401
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic updateKeyAfterInsert(Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 0

    .line 22
    check-cast p1, Lcom/lhzl/sportmodule/database/bean/SportDataBean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/lhzl/sportmodule/database/bean/SportDataBeanDao;->updateKeyAfterInsert(Lcom/lhzl/sportmodule/database/bean/SportDataBean;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
